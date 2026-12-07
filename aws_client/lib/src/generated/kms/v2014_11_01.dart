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

import 'v2014_11_01.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// Key Management Service (KMS) is an encryption and key management web
/// service. This guide describes the KMS operations that you can call
/// programmatically. For general information about KMS, see the <a
/// href="https://docs.aws.amazon.com/kms/latest/developerguide/"> <i>Key
/// Management Service Developer Guide</i> </a>.
/// <note>
/// KMS has replaced the term <i>customer master key (CMK)</i> with <i>Key
/// Management Service key</i> and <i>KMS key</i>. The concept has not changed.
/// To prevent breaking changes, KMS is keeping some variations of this term.
class Kms {
  final _s.JsonProtocol _protocol;
  factory Kms({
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
      endpointPrefix: 'kms',
    );
    return Kms._(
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
  Kms._({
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

  /// Cancels the deletion of a KMS key. When this operation succeeds, the key
  /// state of the KMS key is <code>Disabled</code>. To enable the KMS key, use
  /// <a>EnableKey</a>.
  ///
  /// For more information about scheduling and canceling deletion of a KMS key,
  /// see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/deleting-keys.html">Deleting
  /// KMS keys</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a KMS
  /// key in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:CancelKeyDeletion</a>
  /// (key policy)
  ///
  /// <b>Related operations</b>: <a>ScheduleKeyDeletion</a>
  ///
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [InvalidArnException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [keyId] :
  /// Identifies the KMS key whose deletion is being canceled.
  ///
  /// Specify the key ID or key ARN of the KMS key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  Future<CancelKeyDeletionResponse> cancelKeyDeletion({
    required String keyId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.CancelKeyDeletion'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
      },
    );

    return CancelKeyDeletionResponse.fromJson(jsonResponse.body);
  }

  /// Connects or reconnects a <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html">custom
  /// key store</a> to its backing key store. For an CloudHSM key store,
  /// <code>ConnectCustomKeyStore</code> connects the key store to its
  /// associated CloudHSM cluster. For an external key store,
  /// <code>ConnectCustomKeyStore</code> connects the key store to the external
  /// key store proxy that communicates with your external key manager.
  ///
  /// The custom key store must be connected before you can create KMS keys in
  /// the key store or use the KMS keys it contains. You can disconnect and
  /// reconnect a custom key store at any time.
  ///
  /// The connection process for a custom key store can take an extended amount
  /// of time to complete. This operation starts the connection process, but it
  /// does not wait for it to complete. When it succeeds, this operation quickly
  /// returns an HTTP 200 response and a JSON object with no properties.
  /// However, this response does not indicate that the custom key store is
  /// connected. To get the connection state of the custom key store, use the
  /// <a>DescribeCustomKeyStores</a> operation.
  ///
  /// This operation is part of the custom key stores feature in KMS, which
  /// combines the convenience and extensive integration of KMS with the
  /// isolation and control of a key store that you own and manage.
  ///
  /// The <code>ConnectCustomKeyStore</code> operation might fail for various
  /// reasons. To find the reason, use the <a>DescribeCustomKeyStores</a>
  /// operation and see the <code>ConnectionErrorCode</code> in the response.
  /// For help interpreting the <code>ConnectionErrorCode</code>, see
  /// <a>CustomKeyStoresListEntry</a>.
  ///
  /// To fix the failure, use the <a>DisconnectCustomKeyStore</a> operation to
  /// disconnect the custom key store, correct the error, use the
  /// <a>UpdateCustomKeyStore</a> operation if necessary, and then use
  /// <code>ConnectCustomKeyStore</code> again.
  ///
  /// <b>CloudHSM key store</b>
  ///
  /// During the connection process for an CloudHSM key store, KMS finds the
  /// CloudHSM cluster that is associated with the custom key store, creates the
  /// connection infrastructure, connects to the cluster, logs into the CloudHSM
  /// client as the <code>kmsuser</code> CU, and rotates its password.
  ///
  /// To connect an CloudHSM key store, its associated CloudHSM cluster must
  /// have at least one active HSM. To get the number of active HSMs in a
  /// cluster, use the <a
  /// href="https://docs.aws.amazon.com/cloudhsm/latest/APIReference/API_DescribeClusters.html">DescribeClusters</a>
  /// operation. To add HSMs to the cluster, use the <a
  /// href="https://docs.aws.amazon.com/cloudhsm/latest/APIReference/API_CreateHsm.html">CreateHsm</a>
  /// operation. Also, the <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/keystore-cloudhsm.html#concept-kmsuser">
  /// <code>kmsuser</code> crypto user</a> (CU) must not be logged into the
  /// cluster. This prevents KMS from using this account to log in.
  ///
  /// If you are having trouble connecting or disconnecting a CloudHSM key
  /// store, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/fix-keystore.html">Troubleshooting
  /// an CloudHSM key store</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>External key store</b>
  ///
  /// When you connect an external key store that uses public endpoint
  /// connectivity, KMS tests its ability to communicate with your external key
  /// manager by sending a request via the external key store proxy.
  ///
  /// When you connect to an external key store that uses VPC endpoint service
  /// connectivity, KMS establishes the networking elements that it needs to
  /// communicate with your external key manager via the external key store
  /// proxy. This includes creating an interface endpoint to the VPC endpoint
  /// service and a private hosted zone for traffic between KMS and the VPC
  /// endpoint service.
  ///
  /// To connect an external key store, KMS must be able to connect to the
  /// external key store proxy, the external key store proxy must be able to
  /// communicate with your external key manager, and the external key manager
  /// must be available for cryptographic operations.
  ///
  /// If you are having trouble connecting or disconnecting an external key
  /// store, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/xks-troubleshooting.html">Troubleshooting
  /// an external key store</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a
  /// custom key store in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:ConnectCustomKeyStore</a>
  /// (IAM policy)
  ///
  /// <b>Related operations</b>
  ///
  /// <ul>
  /// <li>
  /// <a>CreateCustomKeyStore</a>
  /// </li>
  /// <li>
  /// <a>DeleteCustomKeyStore</a>
  /// </li>
  /// <li>
  /// <a>DescribeCustomKeyStores</a>
  /// </li>
  /// <li>
  /// <a>DisconnectCustomKeyStore</a>
  /// </li>
  /// <li>
  /// <a>UpdateCustomKeyStore</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [CloudHsmClusterInvalidConfigurationException].
  /// May throw [CloudHsmClusterNotActiveException].
  /// May throw [CustomKeyStoreInvalidStateException].
  /// May throw [CustomKeyStoreNotFoundException].
  /// May throw [KMSInternalException].
  ///
  /// Parameter [customKeyStoreId] :
  /// Enter the key store ID of the custom key store that you want to connect.
  /// To find the ID of a custom key store, use the
  /// <a>DescribeCustomKeyStores</a> operation.
  Future<void> connectCustomKeyStore({
    required String customKeyStoreId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.ConnectCustomKeyStore'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'CustomKeyStoreId': customKeyStoreId,
      },
    );
  }

  /// Creates a friendly name for a KMS key.
  /// <note>
  /// Adding, deleting, or updating an alias can allow or deny permission to the
  /// KMS key. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/abac.html">ABAC
  /// for KMS</a> in the <i>Key Management Service Developer Guide</i>.
  /// </note>
  /// You can use an alias to identify a KMS key in the KMS console, in the
  /// <a>DescribeKey</a> operation and in <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-cryptography.html#cryptographic-operations">cryptographic
  /// operations</a>, such as <a>Encrypt</a> and <a>GenerateDataKey</a>. You can
  /// also change the KMS key that's associated with the alias
  /// (<a>UpdateAlias</a>) or delete the alias (<a>DeleteAlias</a>) at any time.
  /// These operations don't affect the underlying KMS key.
  ///
  /// You can associate the alias with any customer managed key in the same
  /// Amazon Web Services Region. Each alias is associated with only one KMS key
  /// at a time, but a KMS key can have multiple aliases. A valid KMS key is
  /// required. You can't create an alias without a KMS key.
  ///
  /// The alias must be unique in the account and Region, but you can have
  /// aliases with the same name in different Regions. For detailed information
  /// about aliases, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-alias.html">Aliases
  /// in KMS</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// This operation does not return a response. To get the alias that you
  /// created, use the <a>ListAliases</a> operation.
  ///
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on an
  /// alias in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:CreateAlias</a>
  /// on the alias (IAM policy).
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:CreateAlias</a>
  /// on the KMS key (key policy).
  /// </li>
  /// </ul>
  /// For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/alias-access.html">Controlling
  /// access to aliases</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>DeleteAlias</a>
  /// </li>
  /// <li>
  /// <a>ListAliases</a>
  /// </li>
  /// <li>
  /// <a>UpdateAlias</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [AlreadyExistsException].
  /// May throw [DependencyTimeoutException].
  /// May throw [InvalidAliasNameException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [LimitExceededException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [aliasName] :
  /// Specifies the alias name. This value must begin with <code>alias/</code>
  /// followed by a name, such as <code>alias/ExampleAlias</code>.
  /// <important>
  /// Do not include confidential or sensitive information in this field. This
  /// field may be displayed in plaintext in CloudTrail logs and other output.
  /// </important>
  /// The <code>AliasName</code> value must be string of 1-256 characters. It
  /// can contain only alphanumeric characters, forward slashes (/), underscores
  /// (_), and dashes (-). The alias name cannot begin with
  /// <code>alias/aws/</code>. The <code>alias/aws/</code> prefix is reserved
  /// for <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-key">Amazon
  /// Web Services managed keys</a>.
  ///
  /// Parameter [targetKeyId] :
  /// Associates the alias with the specified <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#customer-mgn-key">customer
  /// managed key</a>. The KMS key must be in the same Amazon Web Services
  /// Region.
  ///
  /// A valid key ID is required. If you supply a null or empty string value,
  /// this operation returns an error.
  ///
  /// For help finding the key ID and ARN, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/find-cmk-id-arn.html">Find
  /// the key ID and key ARN</a> in the <i> <i>Key Management Service Developer
  /// Guide</i> </i>.
  ///
  /// Specify the key ID or key ARN of the KMS key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  Future<void> createAlias({
    required String aliasName,
    required String targetKeyId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.CreateAlias'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AliasName': aliasName,
        'TargetKeyId': targetKeyId,
      },
    );
  }

  /// Creates a <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html">custom
  /// key store</a> backed by a key store that you own and manage. When you use
  /// a KMS key in a custom key store for a cryptographic operation, the
  /// cryptographic operation is actually performed in your key store using your
  /// keys. KMS supports <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/keystore-cloudhsm.html">CloudHSM
  /// key stores</a> backed by an <a
  /// href="https://docs.aws.amazon.com/cloudhsm/latest/userguide/clusters.html">CloudHSM
  /// cluster</a> and <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/keystore-external.html">external
  /// key stores</a> backed by an external key store proxy and external key
  /// manager outside of Amazon Web Services.
  ///
  /// This operation is part of the custom key stores feature in KMS, which
  /// combines the convenience and extensive integration of KMS with the
  /// isolation and control of a key store that you own and manage.
  ///
  /// Before you create the custom key store, the required elements must be in
  /// place and operational. We recommend that you use the test tools that KMS
  /// provides to verify the configuration your external key store proxy. For
  /// details about the required elements and verification tests, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/create-keystore.html#before-keystore">Assemble
  /// the prerequisites (for CloudHSM key stores)</a> or <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/create-xks-keystore.html#xks-requirements">Assemble
  /// the prerequisites (for external key stores)</a> in the <i>Key Management
  /// Service Developer Guide</i>.
  ///
  /// To create a custom key store, use the following parameters.
  ///
  /// <ul>
  /// <li>
  /// To create an CloudHSM key store, specify the
  /// <code>CustomKeyStoreName</code>, <code>CloudHsmClusterId</code>,
  /// <code>KeyStorePassword</code>, and <code>TrustAnchorCertificate</code>.
  /// The <code>CustomKeyStoreType</code> parameter is optional for CloudHSM key
  /// stores. If you include it, set it to the default value,
  /// <code>AWS_CLOUDHSM</code>. For help with failures, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/fix-keystore.html">Troubleshooting
  /// an CloudHSM key store</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  /// </li>
  /// <li>
  /// To create an external key store, specify the
  /// <code>CustomKeyStoreName</code> and a <code>CustomKeyStoreType</code> of
  /// <code>EXTERNAL_KEY_STORE</code>. Also, specify values for
  /// <code>XksProxyConnectivity</code>,
  /// <code>XksProxyAuthenticationCredential</code>,
  /// <code>XksProxyUriEndpoint</code>, and <code>XksProxyUriPath</code>. If
  /// your <code>XksProxyConnectivity</code> value is
  /// <code>VPC_ENDPOINT_SERVICE</code>, specify the
  /// <code>XksProxyVpcEndpointServiceName</code> parameter. For help with
  /// failures, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/xks-troubleshooting.html">Troubleshooting
  /// an external key store</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  /// </li>
  /// </ul> <note>
  /// For external key stores:
  ///
  /// Some external key managers provide a simpler method for creating an
  /// external key store. For details, see your external key manager
  /// documentation.
  ///
  /// When creating an external key store in the KMS console, you can upload a
  /// JSON-based proxy configuration file with the desired values. You cannot
  /// use a proxy configuration with the <code>CreateCustomKeyStore</code>
  /// operation. However, you can use the values in the file to help you
  /// determine the correct values for the <code>CreateCustomKeyStore</code>
  /// parameters.
  /// </note>
  /// When the operation completes successfully, it returns the ID of the new
  /// custom key store. Before you can use your new custom key store, you need
  /// to use the <a>ConnectCustomKeyStore</a> operation to connect a new
  /// CloudHSM key store to its CloudHSM cluster, or to connect a new external
  /// key store to the external key store proxy for your external key manager.
  /// Even if you are not going to use your custom key store immediately, you
  /// might want to connect it to verify that all settings are correct and then
  /// disconnect it until you are ready to use it.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a
  /// custom key store in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:CreateCustomKeyStore</a>
  /// (IAM policy).
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>ConnectCustomKeyStore</a>
  /// </li>
  /// <li>
  /// <a>DeleteCustomKeyStore</a>
  /// </li>
  /// <li>
  /// <a>DescribeCustomKeyStores</a>
  /// </li>
  /// <li>
  /// <a>DisconnectCustomKeyStore</a>
  /// </li>
  /// <li>
  /// <a>UpdateCustomKeyStore</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [CloudHsmClusterInUseException].
  /// May throw [CloudHsmClusterInvalidConfigurationException].
  /// May throw [CloudHsmClusterNotActiveException].
  /// May throw [CloudHsmClusterNotFoundException].
  /// May throw [CustomKeyStoreNameInUseException].
  /// May throw [IncorrectTrustAnchorException].
  /// May throw [KMSInternalException].
  /// May throw [LimitExceededException].
  /// May throw [XksProxyIncorrectAuthenticationCredentialException].
  /// May throw [XksProxyInvalidConfigurationException].
  /// May throw [XksProxyInvalidResponseException].
  /// May throw [XksProxyUriEndpointInUseException].
  /// May throw [XksProxyUriInUseException].
  /// May throw [XksProxyUriUnreachableException].
  /// May throw [XksProxyVpcEndpointServiceInUseException].
  /// May throw [XksProxyVpcEndpointServiceInvalidConfigurationException].
  /// May throw [XksProxyVpcEndpointServiceNotFoundException].
  ///
  /// Parameter [customKeyStoreName] :
  /// Specifies a friendly name for the custom key store. The name must be
  /// unique in your Amazon Web Services account and Region. This parameter is
  /// required for all custom key stores.
  /// <important>
  /// Do not include confidential or sensitive information in this field. This
  /// field may be displayed in plaintext in CloudTrail logs and other output.
  /// </important>
  ///
  /// Parameter [cloudHsmClusterId] :
  /// Identifies the CloudHSM cluster for an CloudHSM key store. This parameter
  /// is required for custom key stores with <code>CustomKeyStoreType</code> of
  /// <code>AWS_CLOUDHSM</code>.
  ///
  /// Enter the cluster ID of any active CloudHSM cluster that is not already
  /// associated with a custom key store. To find the cluster ID, use the <a
  /// href="https://docs.aws.amazon.com/cloudhsm/latest/APIReference/API_DescribeClusters.html">DescribeClusters</a>
  /// operation.
  ///
  /// Parameter [customKeyStoreType] :
  /// Specifies the type of custom key store. The default value is
  /// <code>AWS_CLOUDHSM</code>.
  ///
  /// For a custom key store backed by an CloudHSM cluster, omit the parameter
  /// or enter <code>AWS_CLOUDHSM</code>. For a custom key store backed by an
  /// external key manager outside of Amazon Web Services, enter
  /// <code>EXTERNAL_KEY_STORE</code>. You cannot change this property after the
  /// key store is created.
  ///
  /// Parameter [keyStorePassword] :
  /// Specifies the <code>kmsuser</code> password for an CloudHSM key store.
  /// This parameter is required for custom key stores with a
  /// <code>CustomKeyStoreType</code> of <code>AWS_CLOUDHSM</code>.
  ///
  /// Enter the password of the <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/keystore-cloudhsm.html#concept-kmsuser">
  /// <code>kmsuser</code> crypto user (CU) account</a> in the specified
  /// CloudHSM cluster. KMS logs into the cluster as this user to manage key
  /// material on your behalf.
  ///
  /// The password must be a string of 7 to 32 characters. Its value is case
  /// sensitive.
  ///
  /// This parameter tells KMS the <code>kmsuser</code> account password; it
  /// does not change the password in the CloudHSM cluster.
  ///
  /// Parameter [trustAnchorCertificate] :
  /// Specifies the certificate for an CloudHSM key store. This parameter is
  /// required for custom key stores with a <code>CustomKeyStoreType</code> of
  /// <code>AWS_CLOUDHSM</code>.
  ///
  /// Enter the content of the trust anchor certificate for the CloudHSM
  /// cluster. This is the content of the <code>customerCA.crt</code> file that
  /// you created when you <a
  /// href="https://docs.aws.amazon.com/cloudhsm/latest/userguide/initialize-cluster.html">initialized
  /// the cluster</a>.
  ///
  /// Parameter [xksProxyAuthenticationCredential] :
  /// Specifies an authentication credential for the external key store proxy
  /// (XKS proxy). This parameter is required for all custom key stores with a
  /// <code>CustomKeyStoreType</code> of <code>EXTERNAL_KEY_STORE</code>.
  ///
  /// The <code>XksProxyAuthenticationCredential</code> has two required
  /// elements: <code>RawSecretAccessKey</code>, a secret key, and
  /// <code>AccessKeyId</code>, a unique identifier for the
  /// <code>RawSecretAccessKey</code>. For character requirements, see <a
  /// href="API_XksProxyAuthenticationCredentialType.html">XksProxyAuthenticationCredentialType</a>.
  ///
  /// KMS uses this authentication credential to sign requests to the external
  /// key store proxy on your behalf. This credential is unrelated to Identity
  /// and Access Management (IAM) and Amazon Web Services credentials.
  ///
  /// This parameter doesn't set or change the authentication credentials on the
  /// XKS proxy. It just tells KMS the credential that you established on your
  /// external key store proxy. If you rotate your proxy authentication
  /// credential, use the <a>UpdateCustomKeyStore</a> operation to provide the
  /// new credential to KMS.
  ///
  /// Parameter [xksProxyConnectivity] :
  /// Indicates how KMS communicates with the external key store proxy. This
  /// parameter is required for custom key stores with a
  /// <code>CustomKeyStoreType</code> of <code>EXTERNAL_KEY_STORE</code>.
  ///
  /// If the external key store proxy uses a public endpoint, specify
  /// <code>PUBLIC_ENDPOINT</code>. If the external key store proxy uses a
  /// Amazon VPC endpoint service for communication with KMS, specify
  /// <code>VPC_ENDPOINT_SERVICE</code>. For help making this choice, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/choose-xks-connectivity.html">Choosing
  /// a connectivity option</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// An Amazon VPC endpoint service keeps your communication with KMS in a
  /// private address space entirely within Amazon Web Services, but it requires
  /// more configuration, including establishing a Amazon VPC with multiple
  /// subnets, a VPC endpoint service, a network load balancer, and a verified
  /// private DNS name. A public endpoint is simpler to set up, but it might be
  /// slower and might not fulfill your security requirements. You might
  /// consider testing with a public endpoint, and then establishing a VPC
  /// endpoint service for production tasks. Note that this choice does not
  /// determine the location of the external key store proxy. Even if you choose
  /// a VPC endpoint service, the proxy can be hosted within the VPC or outside
  /// of Amazon Web Services such as in your corporate data center.
  ///
  /// Parameter [xksProxyUriEndpoint] :
  /// Specifies the endpoint that KMS uses to send requests to the external key
  /// store proxy (XKS proxy). This parameter is required for custom key stores
  /// with a <code>CustomKeyStoreType</code> of <code>EXTERNAL_KEY_STORE</code>.
  ///
  /// The protocol must be HTTPS. KMS communicates on port 443. Do not specify
  /// the port in the <code>XksProxyUriEndpoint</code> value.
  ///
  /// For external key stores with <code>XksProxyConnectivity</code> value of
  /// <code>VPC_ENDPOINT_SERVICE</code>, specify <code>https://</code> followed
  /// by the private DNS name of the VPC endpoint service.
  ///
  /// For external key stores with <code>PUBLIC_ENDPOINT</code> connectivity,
  /// this endpoint must be reachable before you create the custom key store.
  /// KMS connects to the external key store proxy while creating the custom key
  /// store. For external key stores with <code>VPC_ENDPOINT_SERVICE</code>
  /// connectivity, KMS connects when you call the <a>ConnectCustomKeyStore</a>
  /// operation.
  ///
  /// The value of this parameter must begin with <code>https://</code>. The
  /// remainder can contain upper and lower case letters (A-Z and a-z), numbers
  /// (0-9), dots (<code>.</code>), and hyphens (<code>-</code>). Additional
  /// slashes (<code>/</code> and <code>\</code>) are not permitted.
  ///
  /// <b>Uniqueness requirements: </b>
  ///
  /// <ul>
  /// <li>
  /// The combined <code>XksProxyUriEndpoint</code> and
  /// <code>XksProxyUriPath</code> values must be unique in the Amazon Web
  /// Services account and Region.
  /// </li>
  /// <li>
  /// An external key store with <code>PUBLIC_ENDPOINT</code> connectivity
  /// cannot use the same <code>XksProxyUriEndpoint</code> value as an external
  /// key store with <code>VPC_ENDPOINT_SERVICE</code> connectivity in this
  /// Amazon Web Services Region.
  /// </li>
  /// <li>
  /// Each external key store with <code>VPC_ENDPOINT_SERVICE</code>
  /// connectivity must have its own private DNS name. The
  /// <code>XksProxyUriEndpoint</code> value for external key stores with
  /// <code>VPC_ENDPOINT_SERVICE</code> connectivity (private DNS name) must be
  /// unique in the Amazon Web Services account and Region.
  /// </li>
  /// </ul>
  ///
  /// Parameter [xksProxyUriPath] :
  /// Specifies the base path to the proxy APIs for this external key store. To
  /// find this value, see the documentation for your external key store proxy.
  /// This parameter is required for all custom key stores with a
  /// <code>CustomKeyStoreType</code> of <code>EXTERNAL_KEY_STORE</code>.
  ///
  /// The value must start with <code>/</code> and must end with
  /// <code>/kms/xks/v1</code> where <code>v1</code> represents the version of
  /// the KMS external key store proxy API. This path can include an optional
  /// prefix between the required elements such as
  /// <code>/<i>prefix</i>/kms/xks/v1</code>.
  ///
  /// <b>Uniqueness requirements: </b>
  ///
  /// <ul>
  /// <li>
  /// The combined <code>XksProxyUriEndpoint</code> and
  /// <code>XksProxyUriPath</code> values must be unique in the Amazon Web
  /// Services account and Region.
  /// </li>
  /// </ul>
  ///
  /// Parameter [xksProxyVpcEndpointServiceName] :
  /// Specifies the name of the Amazon VPC endpoint service for interface
  /// endpoints that is used to communicate with your external key store proxy
  /// (XKS proxy). This parameter is required when the value of
  /// <code>CustomKeyStoreType</code> is <code>EXTERNAL_KEY_STORE</code> and the
  /// value of <code>XksProxyConnectivity</code> is
  /// <code>VPC_ENDPOINT_SERVICE</code>.
  ///
  /// The Amazon VPC endpoint service must <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/create-xks-keystore.html#xks-requirements">fulfill
  /// all requirements</a> for use with an external key store.
  ///
  /// <b>Uniqueness requirements:</b>
  ///
  /// <ul>
  /// <li>
  /// External key stores with <code>VPC_ENDPOINT_SERVICE</code> connectivity
  /// can share an Amazon VPC, but each external key store must have its own VPC
  /// endpoint service and private DNS name.
  /// </li>
  /// </ul>
  ///
  /// Parameter [xksProxyVpcEndpointServiceOwner] :
  /// Specifies the Amazon Web Services account ID that owns the Amazon VPC
  /// service endpoint for the interface that is used to communicate with your
  /// external key store proxy (XKS proxy). This parameter is optional. If not
  /// provided, the Amazon Web Services account ID calling the action will be
  /// used.
  Future<CreateCustomKeyStoreResponse> createCustomKeyStore({
    required String customKeyStoreName,
    String? cloudHsmClusterId,
    CustomKeyStoreType? customKeyStoreType,
    String? keyStorePassword,
    String? trustAnchorCertificate,
    XksProxyAuthenticationCredentialType? xksProxyAuthenticationCredential,
    XksProxyConnectivityType? xksProxyConnectivity,
    String? xksProxyUriEndpoint,
    String? xksProxyUriPath,
    String? xksProxyVpcEndpointServiceName,
    String? xksProxyVpcEndpointServiceOwner,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.CreateCustomKeyStore'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'CustomKeyStoreName': customKeyStoreName,
        if (cloudHsmClusterId != null) 'CloudHsmClusterId': cloudHsmClusterId,
        if (customKeyStoreType != null)
          'CustomKeyStoreType': customKeyStoreType.value,
        if (keyStorePassword != null) 'KeyStorePassword': keyStorePassword,
        if (trustAnchorCertificate != null)
          'TrustAnchorCertificate': trustAnchorCertificate,
        if (xksProxyAuthenticationCredential != null)
          'XksProxyAuthenticationCredential': xksProxyAuthenticationCredential,
        if (xksProxyConnectivity != null)
          'XksProxyConnectivity': xksProxyConnectivity.value,
        if (xksProxyUriEndpoint != null)
          'XksProxyUriEndpoint': xksProxyUriEndpoint,
        if (xksProxyUriPath != null) 'XksProxyUriPath': xksProxyUriPath,
        if (xksProxyVpcEndpointServiceName != null)
          'XksProxyVpcEndpointServiceName': xksProxyVpcEndpointServiceName,
        if (xksProxyVpcEndpointServiceOwner != null)
          'XksProxyVpcEndpointServiceOwner': xksProxyVpcEndpointServiceOwner,
      },
    );

    return CreateCustomKeyStoreResponse.fromJson(jsonResponse.body);
  }

  /// Adds a grant to a KMS key.
  ///
  /// A <i>grant</i> is a policy instrument that allows Amazon Web Services
  /// principals to use KMS keys in cryptographic operations. It also can allow
  /// them to view a KMS key (<a>DescribeKey</a>) and create and manage grants.
  /// When authorizing access to a KMS key, grants are considered along with key
  /// policies and IAM policies. Grants are often used for temporary permissions
  /// because you can create one, use its permissions, and delete it without
  /// changing your key policies or IAM policies.
  ///
  /// You can create a grant for an Amazon Web Services principal (IAM user, IAM
  /// role, or Amazon Web Services account) by specifying the
  /// <code>GranteePrincipal</code> parameter. You can also create a grant for
  /// an Amazon Web Services service principal by specifying the
  /// <code>GranteeServicePrincipal</code> parameter.
  ///
  /// For detailed information about grants, including grant terminology, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html">Grants
  /// in KMS</a> in the <i> <i>Key Management Service Developer Guide</i> </i>.
  /// For examples of creating grants in several programming languages, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/example_kms_CreateGrant_section.html">Use
  /// CreateGrant with an Amazon Web Services SDK or CLI</a>.
  ///
  /// The <code>CreateGrant</code> operation returns a <code>GrantToken</code>
  /// and a <code>GrantId</code>.
  ///
  /// <ul>
  /// <li>
  /// When you create, retire, or revoke a grant, there might be a brief delay,
  /// usually less than five minutes, until the grant is available throughout
  /// KMS. This state is known as <i>eventual consistency</i>. Once the grant
  /// has achieved eventual consistency, the grantee principal can use the
  /// permissions in the grant without identifying the grant.
  ///
  /// However, to use the permissions in the grant immediately, use the
  /// <code>GrantToken</code> that <code>CreateGrant</code> returns. For
  /// details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/using-grant-token.html">Using
  /// a grant token</a> in the <i> <i>Key Management Service Developer Guide</i>
  /// </i>.
  /// </li>
  /// <li>
  /// The <code>CreateGrant</code> operation also returns a
  /// <code>GrantId</code>. You can use the <code>GrantId</code> and a key
  /// identifier to identify the grant in the <a>RetireGrant</a> and
  /// <a>RevokeGrant</a> operations. To find the grant ID, use the
  /// <a>ListGrants</a> or <a>ListRetirableGrants</a> operations.
  /// </li>
  /// </ul>
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: Yes. To perform this operation on a KMS key in a
  /// different Amazon Web Services account, specify the key ARN in the value of
  /// the <code>KeyId</code> parameter.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:CreateGrant</a>
  /// (key policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>ListGrants</a>
  /// </li>
  /// <li>
  /// <a>ListRetirableGrants</a>
  /// </li>
  /// <li>
  /// <a>RetireGrant</a>
  /// </li>
  /// <li>
  /// <a>RevokeGrant</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [DisabledException].
  /// May throw [DryRunOperationException].
  /// May throw [InvalidArnException].
  /// May throw [InvalidGrantTokenException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [LimitExceededException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [keyId] :
  /// Identifies the KMS key for the grant. The grant gives principals
  /// permission to use this KMS key.
  ///
  /// Specify the key ID or key ARN of the KMS key. To specify a KMS key in a
  /// different Amazon Web Services account, you must use the key ARN.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  ///
  /// Parameter [operations] :
  /// A list of operations that the grant permits.
  ///
  /// This list must include only operations that are permitted in a grant.
  /// Also, the operation must be supported on the KMS key. For example, you
  /// cannot create a grant for a symmetric encryption KMS key that allows the
  /// <a>Sign</a> operation, or a grant for an asymmetric KMS key that allows
  /// the <a>GenerateDataKey</a> operation. If you try, KMS returns a
  /// <code>ValidationError</code> exception. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#terms-grant-operations">Grant
  /// operations</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [constraints] :
  /// Specifies a grant constraint.
  /// <important>
  /// Do not include confidential or sensitive information in this field. This
  /// field may be displayed in plaintext in CloudTrail logs and other output.
  /// </important>
  /// KMS supports the following grant constraints.
  ///
  /// <ul>
  /// <li>
  /// <code>EncryptionContextEquals</code> and
  /// <code>EncryptionContextSubset</code> — These encryption context grant
  /// constraints allow the permissions in the grant only when the encryption
  /// context in the request matches (<code>EncryptionContextEquals</code>) or
  /// includes (<code>EncryptionContextSubset</code>) the encryption context
  /// specified in the constraint.
  ///
  /// Encryption context grant constraints are supported only on <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#terms-grant-operations">grant
  /// operations</a> that include an <code>EncryptionContext</code> parameter,
  /// such as cryptographic operations on symmetric encryption KMS keys. You
  /// cannot use an encryption context grant constraint for cryptographic
  /// operations with asymmetric KMS keys or HMAC KMS keys. Operations with
  /// these keys don't support an encryption context. Grants with encryption
  /// context grant constraints can include the <a>DescribeKey</a> and
  /// <a>RetireGrant</a> operations, but the constraint doesn't apply to these
  /// operations. If a grant with an encryption context grant constraint
  /// includes the <code>CreateGrant</code> operation, the constraint requires
  /// that any grants created with the <code>CreateGrant</code> permission have
  /// an equally strict or stricter encryption context constraint.
  ///
  /// Each constraint value can include up to 8 encryption context pairs. The
  /// encryption context value in each constraint cannot exceed 384 characters.
  /// For more information about encryption context, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#encrypt_context">Encryption
  /// context</a> in the <i> <i>Key Management Service Developer Guide</i> </i>.
  /// </li>
  /// <li>
  /// <code>SourceArn</code> — This grant constraint allows the permissions in
  /// the grant only when the request is made on behalf of a specific Amazon Web
  /// Services resource, identified by its <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">Amazon
  /// Resource Name (ARN)</a>. This is effectively the same as having the <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_condition-keys.html#condition-keys-sourcearn">aws:SourceArn</a>
  /// global condition key in the grant. The SourceArn constraint is supported
  /// on grants for all types of KMS keys and can also be applied to the
  /// <a>DescribeKey</a> operation when specified in the request. However, it
  /// does not apply to <a>RetireGrant</a> operation.
  /// </li>
  /// </ul>
  /// For information about grant constraints, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/create-grant-overview.html#grant-constraints">Using
  /// grant constraints</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// Parameter [dryRun] :
  /// Checks if your request will succeed. <code>DryRun</code> is an optional
  /// parameter.
  ///
  /// To learn more about how to use this parameter, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/testing-permissions.html">Testing
  /// your permissions</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [grantTokens] :
  /// A list of grant tokens.
  ///
  /// Use a grant token when your permission to call this operation comes from a
  /// new grant that has not yet achieved <i>eventual consistency</i>. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#grant_token">Grant
  /// token</a> and <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/using-grant-token.html">Using
  /// a grant token</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [granteePrincipal] :
  /// The identity that gets the permissions specified in the grant.
  ///
  /// To specify the grantee principal, use the Amazon Resource Name (ARN) of an
  /// Amazon Web Services principal. Valid principals include Amazon Web
  /// Services accounts, IAM users, IAM roles, federated users, and assumed role
  /// users. For help with the ARN syntax for a principal, see <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns">IAM
  /// ARNs</a> in the <i> <i>Identity and Access Management User Guide</i> </i>.
  ///
  /// You must specify either <code>GranteePrincipal</code> or
  /// <code>GranteeServicePrincipal</code>, but not both.
  ///
  /// Parameter [granteeServicePrincipal] :
  /// The Amazon Web Services <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_principal.html#principal-services">service
  /// principal</a> that gets the permissions specified in the grant.
  ///
  /// When you specify a <code>GranteeServicePrincipal</code>, you must also
  /// specify a <code>SourceArn</code> grant constraint. In addition, you must
  /// specify either a <code>RetiringPrincipal</code> or a
  /// <code>RetiringServicePrincipal</code>.
  ///
  /// You must specify either <code>GranteePrincipal</code> or
  /// <code>GranteeServicePrincipal</code>, but not both.
  ///
  /// Parameter [name] :
  /// A friendly name for the grant. Use this value to prevent the unintended
  /// creation of duplicate grants when retrying this request.
  /// <important>
  /// Do not include confidential or sensitive information in this field. This
  /// field may be displayed in plaintext in CloudTrail logs and other output.
  /// </important>
  /// When this value is absent, all <code>CreateGrant</code> requests result in
  /// a new grant with a unique <code>GrantId</code> even if all the supplied
  /// parameters are identical. This can result in unintended duplicates when
  /// you retry the <code>CreateGrant</code> request.
  ///
  /// When this value is present, you can retry a <code>CreateGrant</code>
  /// request with identical parameters; if the grant already exists, the
  /// original <code>GrantId</code> is returned without creating a new grant.
  /// Note that the returned grant token is unique with every
  /// <code>CreateGrant</code> request, even when a duplicate
  /// <code>GrantId</code> is returned. All grant tokens for the same grant ID
  /// can be used interchangeably.
  ///
  /// Parameter [retiringPrincipal] :
  /// The principal that has permission to use the <a>RetireGrant</a> operation
  /// to retire the grant.
  ///
  /// To specify the principal, use the <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">Amazon
  /// Resource Name (ARN)</a> of an Amazon Web Services principal. Valid
  /// principals include Amazon Web Services accounts, IAM users, IAM roles,
  /// federated users, and assumed role users. For help with the ARN syntax for
  /// a principal, see <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns">IAM
  /// ARNs</a> in the <i> <i>Identity and Access Management User Guide</i> </i>.
  ///
  /// The grant determines the retiring principal. Other principals might have
  /// permission to retire the grant or revoke the grant. For details, see
  /// <a>RevokeGrant</a> and <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grant-delete.html">Retiring
  /// and revoking grants</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// You can specify either <code>RetiringPrincipal</code> or
  /// <code>RetiringServicePrincipal</code>, but not both.
  ///
  /// Parameter [retiringServicePrincipal] :
  /// The Amazon Web Services <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_principal.html#principal-services">service
  /// principal</a> that has permission to use the <a>RetireGrant</a> operation
  /// to retire the grant.
  ///
  /// You can specify either <code>RetiringPrincipal</code> or
  /// <code>RetiringServicePrincipal</code>, but not both.
  Future<CreateGrantResponse> createGrant({
    required String keyId,
    required List<GrantOperation> operations,
    GrantConstraints? constraints,
    bool? dryRun,
    List<String>? grantTokens,
    String? granteePrincipal,
    String? granteeServicePrincipal,
    String? name,
    String? retiringPrincipal,
    String? retiringServicePrincipal,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.CreateGrant'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        'Operations': operations.map((e) => e.value).toList(),
        if (constraints != null) 'Constraints': constraints,
        if (dryRun != null) 'DryRun': dryRun,
        if (grantTokens != null) 'GrantTokens': grantTokens,
        if (granteePrincipal != null) 'GranteePrincipal': granteePrincipal,
        if (granteeServicePrincipal != null)
          'GranteeServicePrincipal': granteeServicePrincipal,
        if (name != null) 'Name': name,
        if (retiringPrincipal != null) 'RetiringPrincipal': retiringPrincipal,
        if (retiringServicePrincipal != null)
          'RetiringServicePrincipal': retiringServicePrincipal,
      },
    );

    return CreateGrantResponse.fromJson(jsonResponse.body);
  }

  /// Creates a unique customer managed <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#kms-keys">KMS
  /// key</a> in your Amazon Web Services account and Region. You can use a KMS
  /// key in cryptographic operations, such as encryption and signing. Some
  /// Amazon Web Services services let you use KMS keys that you create and
  /// manage to protect your service resources.
  ///
  /// A KMS key is a logical representation of a cryptographic key. In addition
  /// to the key material used in cryptographic operations, a KMS key includes
  /// metadata, such as the key ID, key policy, creation date, description, and
  /// key state.
  ///
  /// Use the parameters of <code>CreateKey</code> to specify the type of KMS
  /// key, the source of its key material, its key policy, description, tags,
  /// and other properties.
  /// <note>
  /// KMS has replaced the term <i>customer master key (CMK)</i> with <i>Key
  /// Management Service key</i> and <i>KMS key</i>. The concept has not
  /// changed. To prevent breaking changes, KMS is keeping some variations of
  /// this term.
  /// </note>
  /// To create different types of KMS keys, use the following guidance:
  /// <dl> <dt>Symmetric encryption KMS key</dt> <dd>
  /// By default, <code>CreateKey</code> creates a symmetric encryption KMS key
  /// with key material that KMS generates. This is the basic and most widely
  /// used type of KMS key, and provides the best performance.
  ///
  /// To create a symmetric encryption KMS key, you don't need to specify any
  /// parameters. The default value for <code>KeySpec</code>,
  /// <code>SYMMETRIC_DEFAULT</code>, the default value for
  /// <code>KeyUsage</code>, <code>ENCRYPT_DECRYPT</code>, and the default value
  /// for <code>Origin</code>, <code>AWS_KMS</code>, create a symmetric
  /// encryption KMS key with KMS key material.
  ///
  /// If you need a key for basic encryption and decryption or you are creating
  /// a KMS key to protect your resources in an Amazon Web Services service,
  /// create a symmetric encryption KMS key. The key material in a symmetric
  /// encryption key never leaves KMS unencrypted. You can use a symmetric
  /// encryption KMS key to encrypt and decrypt data up to 4,096 bytes, but they
  /// are typically used to generate data keys and data keys pairs. For details,
  /// see <a>GenerateDataKey</a> and <a>GenerateDataKeyPair</a>.
  ///
  ///
  /// </dd> <dt>Asymmetric KMS keys</dt> <dd>
  /// To create an asymmetric KMS key, use the <code>KeySpec</code> parameter to
  /// specify the type of key material in the KMS key. Then, use the
  /// <code>KeyUsage</code> parameter to determine whether the KMS key will be
  /// used to encrypt and decrypt or sign and verify. You can't change these
  /// properties after the KMS key is created.
  ///
  /// Asymmetric KMS keys contain an RSA key pair, Elliptic Curve (ECC) key
  /// pair, ML-DSA key pair or an SM2 key pair (China Regions only). The private
  /// key in an asymmetric KMS key never leaves KMS unencrypted. However, you
  /// can use the <a>GetPublicKey</a> operation to download the public key so it
  /// can be used outside of KMS. Each KMS key can have only one key usage. KMS
  /// keys with RSA key pairs can be used to encrypt and decrypt data or sign
  /// and verify messages (but not both). KMS keys with NIST-standard ECC key
  /// pairs can be used to sign and verify messages or derive shared secrets
  /// (but not both). KMS keys with <code>ECC_SECG_P256K1</code> can be used
  /// only to sign and verify messages. KMS keys with ML-DSA key pairs can be
  /// used to sign and verify messages. KMS keys with SM2 key pairs (China
  /// Regions only) can be used to either encrypt and decrypt data, sign and
  /// verify messages, or derive shared secrets (you must choose one key usage
  /// type). For information about asymmetric KMS keys, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html">Asymmetric
  /// KMS keys</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  ///
  /// </dd> <dt>HMAC KMS key</dt> <dd>
  /// To create an HMAC KMS key, set the <code>KeySpec</code> parameter to a key
  /// spec value for HMAC KMS keys. Then set the <code>KeyUsage</code> parameter
  /// to <code>GENERATE_VERIFY_MAC</code>. You must set the key usage even
  /// though <code>GENERATE_VERIFY_MAC</code> is the only valid key usage value
  /// for HMAC KMS keys. You can't change these properties after the KMS key is
  /// created.
  ///
  /// HMAC KMS keys are symmetric keys that never leave KMS unencrypted. You can
  /// use HMAC keys to generate (<a>GenerateMac</a>) and verify
  /// (<a>VerifyMac</a>) HMAC codes for messages up to 4096 bytes.
  ///
  ///
  /// </dd> <dt>Multi-Region primary keys</dt> <dd>
  /// To create a multi-Region <i>primary key</i> in the local Amazon Web
  /// Services Region, use the <code>MultiRegion</code> parameter with a value
  /// of <code>True</code>. To create a multi-Region <i>replica key</i>, that
  /// is, a KMS key with the same key ID and key material as a primary key, but
  /// in a different Amazon Web Services Region, use the <a>ReplicateKey</a>
  /// operation. To change a replica key to a primary key, and its primary key
  /// to a replica key, use the <a>UpdatePrimaryRegion</a> operation.
  ///
  /// You can create multi-Region KMS keys for all supported KMS key types:
  /// symmetric encryption KMS keys, HMAC KMS keys, asymmetric encryption KMS
  /// keys, and asymmetric signing KMS keys. You can also create multi-Region
  /// keys with imported key material. However, you can't create multi-Region
  /// keys in a custom key store.
  ///
  /// This operation supports <i>multi-Region keys</i>, an KMS feature that lets
  /// you create multiple interoperable KMS keys in different Amazon Web
  /// Services Regions. Because these KMS keys have the same key ID, key
  /// material, and other metadata, you can use them interchangeably to encrypt
  /// data in one Amazon Web Services Region and decrypt it in a different
  /// Amazon Web Services Region without re-encrypting the data or making a
  /// cross-Region call. For more information about multi-Region keys, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-overview.html">Multi-Region
  /// keys in KMS</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  ///
  /// </dd> <dt>Imported key material</dt> <dd>
  /// To import your own key material into a KMS key, begin by creating a KMS
  /// key with no key material. To do this, use the <code>Origin</code>
  /// parameter of <code>CreateKey</code> with a value of <code>EXTERNAL</code>.
  /// Next, use <a>GetParametersForImport</a> operation to get a public key and
  /// import token. Use the wrapping public key to encrypt your key material.
  /// Then, use <a>ImportKeyMaterial</a> with your import token to import the
  /// key material. For step-by-step instructions, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys.html">Importing
  /// Key Material</a> in the <i> <i>Key Management Service Developer Guide</i>
  /// </i>.
  ///
  /// You can import key material into KMS keys of all supported KMS key types:
  /// symmetric encryption KMS keys, HMAC KMS keys, asymmetric encryption KMS
  /// keys, and asymmetric signing KMS keys. You can also create multi-Region
  /// keys with imported key material. However, you can't import key material
  /// into a KMS key in a custom key store.
  ///
  /// To create a multi-Region primary key with imported key material, use the
  /// <code>Origin</code> parameter of <code>CreateKey</code> with a value of
  /// <code>EXTERNAL</code> and the <code>MultiRegion</code> parameter with a
  /// value of <code>True</code>. To create replicas of the multi-Region primary
  /// key, use the <a>ReplicateKey</a> operation. For instructions, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys-create-cmk.html
  /// ">Importing key material step 1</a>. For more information about
  /// multi-Region keys, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-overview.html">Multi-Region
  /// keys in KMS</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  ///
  /// </dd> <dt>Custom key store</dt> <dd>
  /// A <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html">custom
  /// key store</a> lets you protect your Amazon Web Services resources using
  /// keys in a backing key store that you own and manage. When you request a
  /// cryptographic operation with a KMS key in a custom key store, the
  /// operation is performed in the backing key store using its cryptographic
  /// keys.
  ///
  /// KMS supports <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/keystore-cloudhsm.html">CloudHSM
  /// key stores</a> backed by an CloudHSM cluster and <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/keystore-external.html">external
  /// key stores</a> backed by an external key manager outside of Amazon Web
  /// Services. When you create a KMS key in an CloudHSM key store, KMS
  /// generates an encryption key in the CloudHSM cluster and associates it with
  /// the KMS key. When you create a KMS key in an external key store, you
  /// specify an existing encryption key in the external key manager.
  /// <note>
  /// Some external key managers provide a simpler method for creating a KMS key
  /// in an external key store. For details, see your external key manager
  /// documentation.
  /// </note>
  /// Before you create a KMS key in a custom key store, the
  /// <code>ConnectionState</code> of the key store must be
  /// <code>CONNECTED</code>. To connect the custom key store, use the
  /// <a>ConnectCustomKeyStore</a> operation. To find the
  /// <code>ConnectionState</code>, use the <a>DescribeCustomKeyStores</a>
  /// operation.
  ///
  /// To create a KMS key in a custom key store, use the
  /// <code>CustomKeyStoreId</code>. Use the default <code>KeySpec</code> value,
  /// <code>SYMMETRIC_DEFAULT</code>, and the default <code>KeyUsage</code>
  /// value, <code>ENCRYPT_DECRYPT</code> to create a symmetric encryption key.
  /// No other key type is supported in a custom key store.
  ///
  /// To create a KMS key in an <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/create-cmk-keystore.html">CloudHSM
  /// key store</a>, use the <code>Origin</code> parameter with a value of
  /// <code>AWS_CLOUDHSM</code>. The CloudHSM cluster that is associated with
  /// the custom key store must have at least two active HSMs in different
  /// Availability Zones in the Amazon Web Services Region.
  ///
  /// To create a KMS key in an <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/create-xks-keys.html">external
  /// key store</a>, use the <code>Origin</code> parameter with a value of
  /// <code>EXTERNAL_KEY_STORE</code> and an <code>XksKeyId</code> parameter
  /// that identifies an existing external key.
  /// <note>
  /// Some external key managers provide a simpler method for creating a KMS key
  /// in an external key store. For details, see your external key manager
  /// documentation.
  /// </note> </dd> </dl>
  /// <b>Cross-account use</b>: No. You cannot use this operation to create a
  /// KMS key in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:CreateKey</a>
  /// (IAM policy). To use the <code>Tags</code> parameter, <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:TagResource</a>
  /// (IAM policy). For examples and information about related permissions, see
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/customer-managed-policies.html#iam-policy-example-create-key">Allow
  /// a user to create KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>DescribeKey</a>
  /// </li>
  /// <li>
  /// <a>ListKeys</a>
  /// </li>
  /// <li>
  /// <a>ScheduleKeyDeletion</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [CloudHsmClusterInvalidConfigurationException].
  /// May throw [CustomKeyStoreInvalidStateException].
  /// May throw [CustomKeyStoreNotFoundException].
  /// May throw [DependencyTimeoutException].
  /// May throw [InvalidArnException].
  /// May throw [KMSInternalException].
  /// May throw [LimitExceededException].
  /// May throw [MalformedPolicyDocumentException].
  /// May throw [TagException].
  /// May throw [UnsupportedOperationException].
  /// May throw [XksKeyAlreadyInUseException].
  /// May throw [XksKeyInvalidConfigurationException].
  /// May throw [XksKeyNotFoundException].
  ///
  /// Parameter [bypassPolicyLockoutSafetyCheck] :
  /// Skips ("bypasses") the key policy lockout safety check. The default value
  /// is false.
  /// <important>
  /// Setting this value to true increases the risk that the KMS key becomes
  /// unmanageable. Do not set this value to true indiscriminately.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-policy-default.html#prevent-unmanageable-key">Default
  /// key policy</a> in the <i>Key Management Service Developer Guide</i>.
  /// </important>
  /// Use this parameter only when you intend to prevent the principal that is
  /// making the request from making a subsequent <a
  /// href="https://docs.aws.amazon.com/kms/latest/APIReference/API_PutKeyPolicy.html">PutKeyPolicy</a>
  /// request on the KMS key.
  ///
  /// Parameter [customKeyStoreId] :
  /// Creates the KMS key in the specified <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html">custom
  /// key store</a>. The <code>ConnectionState</code> of the custom key store
  /// must be <code>CONNECTED</code>. To find the CustomKeyStoreID and
  /// ConnectionState use the <a>DescribeCustomKeyStores</a> operation.
  ///
  /// This parameter is valid only for symmetric encryption KMS keys in a single
  /// Region. You cannot create any other type of KMS key in a custom key store.
  ///
  /// When you create a KMS key in an CloudHSM key store, KMS generates a
  /// non-exportable 256-bit symmetric key in its associated CloudHSM cluster
  /// and associates it with the KMS key. When you create a KMS key in an
  /// external key store, you must use the <code>XksKeyId</code> parameter to
  /// specify an external key that serves as key material for the KMS key.
  ///
  /// Parameter [customerMasterKeySpec] :
  /// Instead, use the <code>KeySpec</code> parameter.
  ///
  /// The <code>KeySpec</code> and <code>CustomerMasterKeySpec</code> parameters
  /// work the same way. Only the names differ. We recommend that you use
  /// <code>KeySpec</code> parameter in your code. However, to avoid breaking
  /// changes, KMS supports both parameters.
  ///
  /// Parameter [description] :
  /// A description of the KMS key. Use a description that helps you decide
  /// whether the KMS key is appropriate for a task. The default value is an
  /// empty string (no description).
  /// <important>
  /// Do not include confidential or sensitive information in this field. This
  /// field may be displayed in plaintext in CloudTrail logs and other output.
  /// </important>
  /// To set or change the description after the key is created, use
  /// <a>UpdateKeyDescription</a>.
  ///
  /// Parameter [keySpec] :
  /// Specifies the type of KMS key to create. The default value,
  /// <code>SYMMETRIC_DEFAULT</code>, creates a KMS key with a 256-bit AES-GCM
  /// key that is used for encryption and decryption, except in China Regions,
  /// where it creates a 128-bit symmetric key that uses SM4 encryption. For a
  /// detailed description of all supported key specs, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/symm-asymm-choose-key-spec.html">Key
  /// spec reference</a> in the <i> <i>Key Management Service Developer
  /// Guide</i> </i>.
  ///
  /// The <code>KeySpec</code> determines whether the KMS key contains a
  /// symmetric key or an asymmetric key pair. It also determines the algorithms
  /// that the KMS key supports. You can't change the <code>KeySpec</code> after
  /// the KMS key is created. To further restrict the algorithms that can be
  /// used with the KMS key, use a condition key in its key policy or IAM
  /// policy. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/conditions-kms.html#conditions-kms-encryption-algorithm">kms:EncryptionAlgorithm</a>,
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/conditions-kms.html#conditions-kms-mac-algorithm">kms:MacAlgorithm</a>,
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/conditions-kms.html#conditions-kms-key-agreement-algorithm">kms:KeyAgreementAlgorithm</a>,
  /// or <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/conditions-kms.html#conditions-kms-signing-algorithm">kms:SigningAlgorithm</a>
  /// in the <i> <i>Key Management Service Developer Guide</i> </i>.
  /// <important>
  /// <a
  /// href="http://aws.amazon.com/kms/features/#AWS_Service_Integration">Amazon
  /// Web Services services that are integrated with KMS</a> use symmetric
  /// encryption KMS keys to protect your data. These services do not support
  /// asymmetric KMS keys or HMAC KMS keys.
  /// </important>
  /// KMS supports the following key specs for KMS keys:
  ///
  /// <ul>
  /// <li>
  /// Symmetric encryption key (default)
  ///
  /// <ul>
  /// <li>
  /// <code>SYMMETRIC_DEFAULT</code>
  /// </li>
  /// </ul> </li>
  /// <li>
  /// HMAC keys (symmetric)
  ///
  /// <ul>
  /// <li>
  /// <code>HMAC_224</code>
  /// </li>
  /// <li>
  /// <code>HMAC_256</code>
  /// </li>
  /// <li>
  /// <code>HMAC_384</code>
  /// </li>
  /// <li>
  /// <code>HMAC_512</code>
  /// </li>
  /// </ul> </li>
  /// <li>
  /// Asymmetric RSA key pairs (encryption and decryption -or- signing and
  /// verification)
  ///
  /// <ul>
  /// <li>
  /// <code>RSA_2048</code>
  /// </li>
  /// <li>
  /// <code>RSA_3072</code>
  /// </li>
  /// <li>
  /// <code>RSA_4096</code>
  /// </li>
  /// </ul> </li>
  /// <li>
  /// Asymmetric NIST-standard elliptic curve key pairs (signing and
  /// verification -or- deriving shared secrets)
  ///
  /// <ul>
  /// <li>
  /// <code>ECC_NIST_P256</code> (secp256r1)
  /// </li>
  /// <li>
  /// <code>ECC_NIST_P384</code> (secp384r1)
  /// </li>
  /// <li>
  /// <code>ECC_NIST_P521</code> (secp521r1)
  /// </li>
  /// <li>
  /// <code>ECC_NIST_EDWARDS25519</code> (ed25519) - signing and verification
  /// only
  ///
  /// <ul>
  /// <li>
  /// <b>Note:</b> For ECC_NIST_EDWARDS25519 KMS keys, the ED25519_SHA_512
  /// signing algorithm requires <a
  /// href="kms/latest/APIReference/API_Sign.html#KMS-Sign-request-MessageType">
  /// <code>MessageType:RAW</code> </a>, while ED25519_PH_SHA_512 requires <a
  /// href="kms/latest/APIReference/API_Sign.html#KMS-Sign-request-MessageType">
  /// <code>MessageType:DIGEST</code> </a>. These message types cannot be used
  /// interchangeably.
  /// </li>
  /// </ul> </li>
  /// </ul> </li>
  /// <li>
  /// Other asymmetric elliptic curve key pairs (signing and verification)
  ///
  /// <ul>
  /// <li>
  /// <code>ECC_SECG_P256K1</code> (secp256k1), commonly used for
  /// cryptocurrencies.
  /// </li>
  /// </ul> </li>
  /// <li>
  /// Asymmetric ML-DSA key pairs (signing and verification)
  ///
  /// <ul>
  /// <li>
  /// <code>ML_DSA_44</code>
  /// </li>
  /// <li>
  /// <code>ML_DSA_65</code>
  /// </li>
  /// <li>
  /// <code>ML_DSA_87</code>
  /// </li>
  /// </ul> </li>
  /// <li>
  /// SM2 key pairs (encryption and decryption -or- signing and verification
  /// -or- deriving shared secrets)
  ///
  /// <ul>
  /// <li>
  /// <code>SM2</code> (China Regions only)
  /// </li>
  /// </ul> </li>
  /// </ul>
  ///
  /// Parameter [keyUsage] :
  /// Determines the <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-cryptography.html#cryptographic-operations">cryptographic
  /// operations</a> for which you can use the KMS key. The default value is
  /// <code>ENCRYPT_DECRYPT</code>. This parameter is optional when you are
  /// creating a symmetric encryption KMS key; otherwise, it is required. You
  /// can't change the <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/create-keys.html#key-usage">
  /// <code>KeyUsage</code> </a> value after the KMS key is created. Each KMS
  /// key can have only one key usage. This follows key usage best practices
  /// according to <a
  /// href="https://csrc.nist.gov/pubs/sp/800/57/pt1/r5/final">NIST SP 800-57
  /// Recommendations for Key Management</a>, section 5.2, Key usage.
  ///
  /// Select only one valid value.
  ///
  /// <ul>
  /// <li>
  /// For symmetric encryption KMS keys, omit the parameter or specify
  /// <code>ENCRYPT_DECRYPT</code>.
  /// </li>
  /// <li>
  /// For HMAC KMS keys (symmetric), specify <code>GENERATE_VERIFY_MAC</code>.
  /// </li>
  /// <li>
  /// For asymmetric KMS keys with RSA key pairs, specify
  /// <code>ENCRYPT_DECRYPT</code> or <code>SIGN_VERIFY</code>.
  /// </li>
  /// <li>
  /// For asymmetric KMS keys with NIST-standard elliptic curve key pairs,
  /// specify <code>SIGN_VERIFY</code> or <code>KEY_AGREEMENT</code>.
  /// </li>
  /// <li>
  /// For asymmetric KMS keys with <code>ECC_SECG_P256K1</code> key pairs,
  /// specify <code>SIGN_VERIFY</code>.
  /// </li>
  /// <li>
  /// For asymmetric KMS keys with ML-DSA key pairs, specify
  /// <code>SIGN_VERIFY</code>.
  /// </li>
  /// <li>
  /// For asymmetric KMS keys with SM2 key pairs (China Regions only), specify
  /// <code>ENCRYPT_DECRYPT</code>, <code>SIGN_VERIFY</code>, or
  /// <code>KEY_AGREEMENT</code>.
  /// </li>
  /// </ul>
  ///
  /// Parameter [multiRegion] :
  /// Creates a multi-Region primary key that you can replicate into other
  /// Amazon Web Services Regions. You cannot change this value after you create
  /// the KMS key.
  ///
  /// For a multi-Region key, set this parameter to <code>True</code>. For a
  /// single-Region KMS key, omit this parameter or set it to
  /// <code>False</code>. The default value is <code>False</code>.
  ///
  /// This operation supports <i>multi-Region keys</i>, an KMS feature that lets
  /// you create multiple interoperable KMS keys in different Amazon Web
  /// Services Regions. Because these KMS keys have the same key ID, key
  /// material, and other metadata, you can use them interchangeably to encrypt
  /// data in one Amazon Web Services Region and decrypt it in a different
  /// Amazon Web Services Region without re-encrypting the data or making a
  /// cross-Region call. For more information about multi-Region keys, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-overview.html">Multi-Region
  /// keys in KMS</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// This value creates a <i>primary key</i>, not a replica. To create a
  /// <i>replica key</i>, use the <a>ReplicateKey</a> operation.
  ///
  /// You can create a symmetric or asymmetric multi-Region key, and you can
  /// create a multi-Region key with imported key material. However, you cannot
  /// create a multi-Region key in a custom key store.
  ///
  /// Parameter [origin] :
  /// The source of the key material for the KMS key. You cannot change the
  /// origin after you create the KMS key. The default is <code>AWS_KMS</code>,
  /// which means that KMS creates the key material.
  ///
  /// To <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys-create-cmk.html">create
  /// a KMS key with no key material</a> (for imported key material), set this
  /// value to <code>EXTERNAL</code>. For more information about importing key
  /// material into KMS, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys.html">Importing
  /// Key Material</a> in the <i>Key Management Service Developer Guide</i>. The
  /// <code>EXTERNAL</code> origin value is valid only for symmetric KMS keys.
  ///
  /// To <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/create-cmk-keystore.html">create
  /// a KMS key in an CloudHSM key store</a> and create its key material in the
  /// associated CloudHSM cluster, set this value to <code>AWS_CLOUDHSM</code>.
  /// You must also use the <code>CustomKeyStoreId</code> parameter to identify
  /// the CloudHSM key store. The <code>KeySpec</code> value must be
  /// <code>SYMMETRIC_DEFAULT</code>.
  ///
  /// To <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/create-xks-keys.html">create
  /// a KMS key in an external key store</a>, set this value to
  /// <code>EXTERNAL_KEY_STORE</code>. You must also use the
  /// <code>CustomKeyStoreId</code> parameter to identify the external key store
  /// and the <code>XksKeyId</code> parameter to identify the associated
  /// external key. The <code>KeySpec</code> value must be
  /// <code>SYMMETRIC_DEFAULT</code>.
  ///
  /// Parameter [policy] :
  /// The key policy to attach to the KMS key.
  ///
  /// If you provide a key policy, it must meet the following criteria:
  ///
  /// <ul>
  /// <li>
  /// The key policy must allow the calling principal to make a subsequent
  /// <code>PutKeyPolicy</code> request on the KMS key. This reduces the risk
  /// that the KMS key becomes unmanageable. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-policy-default.html#prevent-unmanageable-key">Default
  /// key policy</a> in the <i>Key Management Service Developer Guide</i>. (To
  /// omit this condition, set <code>BypassPolicyLockoutSafetyCheck</code> to
  /// true.)
  /// </li>
  /// <li>
  /// Each statement in the key policy must contain one or more principals. The
  /// principals in the key policy must exist and be visible to KMS. When you
  /// create a new Amazon Web Services principal, you might need to enforce a
  /// delay before including the new principal in a key policy because the new
  /// principal might not be immediately visible to KMS. For more information,
  /// see <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/troubleshoot_general.html#troubleshoot_general_eventual-consistency">Changes
  /// that I make are not always immediately visible</a> in the <i>Amazon Web
  /// Services Identity and Access Management User Guide</i>.
  /// </li>
  /// </ul> <note>
  /// If either of the required <code>Resource</code> or <code>Action</code>
  /// elements are missing from a key policy statement, the policy statement has
  /// no effect. When a key policy statement is missing one of these elements,
  /// the KMS console correctly reports an error, but the <code>CreateKey</code>
  /// and <code>PutKeyPolicy</code> API requests succeed, even though the policy
  /// statement is ineffective.
  ///
  /// For more information on required key policy elements, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-policy-overview.html#key-policy-elements">Elements
  /// in a key policy</a> in the <i>Key Management Service Developer Guide</i>.
  /// </note>
  /// If you do not provide a key policy, KMS attaches a default key policy to
  /// the KMS key. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-policy-default.html">Default
  /// key policy</a> in the <i>Key Management Service Developer Guide</i>.
  /// <note>
  /// If the key policy exceeds the length constraint, KMS returns a
  /// <code>LimitExceededException</code>.
  /// </note>
  /// For help writing and formatting a JSON policy document, see the <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies.html">IAM
  /// JSON Policy Reference</a> in the <i> <i>Identity and Access Management
  /// User Guide</i> </i>.
  ///
  /// Parameter [tags] :
  /// Assigns one or more tags to the KMS key. Use this parameter to tag the KMS
  /// key when it is created. To tag an existing KMS key, use the
  /// <a>TagResource</a> operation.
  /// <important>
  /// Do not include confidential or sensitive information in this field. This
  /// field may be displayed in plaintext in CloudTrail logs and other output.
  /// </important> <note>
  /// Tagging or untagging a KMS key can allow or deny permission to the KMS
  /// key. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/abac.html">ABAC
  /// for KMS</a> in the <i>Key Management Service Developer Guide</i>.
  /// </note>
  /// To use this parameter, you must have <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:TagResource</a>
  /// permission in an IAM policy.
  ///
  /// Each tag consists of a tag key and a tag value. Both the tag key and the
  /// tag value are required, but the tag value can be an empty (null) string.
  /// You cannot have more than one tag on a KMS key with the same tag key. If
  /// you specify an existing tag key with a different tag value, KMS replaces
  /// the current tag value with the specified one.
  ///
  /// When you add tags to an Amazon Web Services resource, Amazon Web Services
  /// generates a cost allocation report with usage and costs aggregated by
  /// tags. Tags can also be used to control access to a KMS key. For details,
  /// see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/tagging-keys.html">Tags
  /// in KMS</a>.
  ///
  /// Parameter [xksKeyId] :
  /// Identifies the <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/keystore-external.html#concept-external-key">external
  /// key</a> that serves as key material for the KMS key in an <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/keystore-external.html">external
  /// key store</a>. Specify the ID that the <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/keystore-external.html#concept-xks-proxy">external
  /// key store proxy</a> uses to refer to the external key. For help, see the
  /// documentation for your external key store proxy.
  ///
  /// This parameter is required for a KMS key with an <code>Origin</code> value
  /// of <code>EXTERNAL_KEY_STORE</code>. It is not valid for KMS keys with any
  /// other <code>Origin</code> value.
  ///
  /// The external key must be an existing 256-bit AES symmetric encryption key
  /// hosted outside of Amazon Web Services in an external key manager
  /// associated with the external key store specified by the
  /// <code>CustomKeyStoreId</code> parameter. This key must be enabled and
  /// configured to perform encryption and decryption. Each KMS key in an
  /// external key store must use a different external key. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/create-xks-keys.html#xks-key-requirements">Requirements
  /// for a KMS key in an external key store</a> in the <i>Key Management
  /// Service Developer Guide</i>.
  ///
  /// Each KMS key in an external key store is associated two backing keys. One
  /// is key material that KMS generates. The other is the external key
  /// specified by this parameter. When you use the KMS key in an external key
  /// store to encrypt data, the encryption operation is performed first by KMS
  /// using the KMS key material, and then by the external key manager using the
  /// specified external key, a process known as <i>double encryption</i>. For
  /// details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/keystore-external.html#concept-double-encryption">Double
  /// encryption</a> in the <i>Key Management Service Developer Guide</i>.
  Future<CreateKeyResponse> createKey({
    bool? bypassPolicyLockoutSafetyCheck,
    String? customKeyStoreId,
    CustomerMasterKeySpec? customerMasterKeySpec,
    String? description,
    KeySpec? keySpec,
    KeyUsageType? keyUsage,
    bool? multiRegion,
    OriginType? origin,
    String? policy,
    List<Tag>? tags,
    String? xksKeyId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.CreateKey'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (bypassPolicyLockoutSafetyCheck != null)
          'BypassPolicyLockoutSafetyCheck': bypassPolicyLockoutSafetyCheck,
        if (customKeyStoreId != null) 'CustomKeyStoreId': customKeyStoreId,
        if (customerMasterKeySpec != null)
          'CustomerMasterKeySpec': customerMasterKeySpec.value,
        if (description != null) 'Description': description,
        if (keySpec != null) 'KeySpec': keySpec.value,
        if (keyUsage != null) 'KeyUsage': keyUsage.value,
        if (multiRegion != null) 'MultiRegion': multiRegion,
        if (origin != null) 'Origin': origin.value,
        if (policy != null) 'Policy': policy,
        if (tags != null) 'Tags': tags,
        if (xksKeyId != null) 'XksKeyId': xksKeyId,
      },
    );

    return CreateKeyResponse.fromJson(jsonResponse.body);
  }

  /// Decrypts ciphertext that was encrypted by a KMS key using any of the
  /// following operations:
  ///
  /// <ul>
  /// <li>
  /// <a>Encrypt</a>
  /// </li>
  /// <li>
  /// <a>GenerateDataKey</a>
  /// </li>
  /// <li>
  /// <a>GenerateDataKeyPair</a>
  /// </li>
  /// <li>
  /// <a>GenerateDataKeyWithoutPlaintext</a>
  /// </li>
  /// <li>
  /// <a>GenerateDataKeyPairWithoutPlaintext</a>
  /// </li>
  /// </ul>
  /// You can use this operation to decrypt ciphertext that was encrypted under
  /// a symmetric encryption KMS key or an asymmetric encryption KMS key. When
  /// the KMS key is asymmetric, you must specify the KMS key and the encryption
  /// algorithm that was used to encrypt the ciphertext. For information about
  /// asymmetric KMS keys, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html">Asymmetric
  /// KMS keys</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// The <code>Decrypt</code> operation also decrypts ciphertext that was
  /// encrypted outside of KMS by the public key in an KMS asymmetric KMS key.
  /// However, it cannot decrypt symmetric ciphertext produced by other
  /// libraries, such as the <a
  /// href="https://docs.aws.amazon.com/encryption-sdk/latest/developer-guide/">Amazon
  /// Web Services Encryption SDK</a> or <a
  /// href="https://docs.aws.amazon.com/AmazonS3/latest/dev/UsingClientSideEncryption.html">Amazon
  /// S3 client-side encryption</a>. These libraries return a ciphertext format
  /// that is incompatible with KMS.
  ///
  /// If the ciphertext was encrypted under a symmetric encryption KMS key, the
  /// <code>KeyId</code> parameter is optional. KMS can get this information
  /// from metadata that it adds to the symmetric ciphertext blob. This feature
  /// adds durability to your implementation by ensuring that authorized users
  /// can decrypt ciphertext decades after it was encrypted, even if they've
  /// lost track of the key ID. However, specifying the KMS key is always
  /// recommended as a best practice. When you use the <code>KeyId</code>
  /// parameter to specify a KMS key, KMS only uses the KMS key you specify. If
  /// the ciphertext was encrypted under a different KMS key, the
  /// <code>Decrypt</code> operation fails. This practice ensures that you use
  /// the KMS key that you intend.
  ///
  /// Whenever possible, use key policies to give users permission to call the
  /// <code>Decrypt</code> operation on a particular KMS key, instead of using
  /// IAM policies. Otherwise, you might create an IAM policy that gives the
  /// user <code>Decrypt</code> permission on all KMS keys. This user could
  /// decrypt ciphertext that was encrypted by KMS keys in other accounts if the
  /// key policy for the cross-account KMS key permits it. If you must use an
  /// IAM policy for <code>Decrypt</code> permissions, limit the user to
  /// particular KMS keys or particular trusted accounts. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/iam-policies.html#iam-policies-best-practices">Best
  /// practices for IAM policies</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <code>Decrypt</code> also supports <a
  /// href="https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/nitro-enclave.html">Amazon
  /// Web Services Nitro Enclaves</a> and NitroTPM, which provide attested
  /// environments in Amazon EC2. To call <code>Decrypt</code> for a Nitro
  /// enclave or NitroTPM, use the <a
  /// href="https://docs.aws.amazon.com/enclaves/latest/user/developing-applications.html#sdk">Amazon
  /// Web Services Nitro Enclaves SDK</a> or any Amazon Web Services SDK. Use
  /// the <code>Recipient</code> parameter to provide the attestation document
  /// for the attested environment. Instead of the plaintext data, the response
  /// includes the plaintext data encrypted with the public key from the
  /// attestation document (<code>CiphertextForRecipient</code>). For
  /// information about the interaction between KMS and Amazon Web Services
  /// Nitro Enclaves or Amazon Web Services NitroTPM, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/cryptographic-attestation.html">Cryptographic
  /// attestation support in KMS</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: Yes. To specify a KMS key in a different Amazon
  /// Web Services account, use the <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN">key
  /// ARN</a> or <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-alias-ARN">alias
  /// ARN</a>. A short <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-id">key
  /// ID</a> is also acceptable when decrypting symmetric ciphertexts, though
  /// using a full key ARN is recommended to be more explicit about the intended
  /// KMS key.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:Decrypt</a>
  /// (key policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>Encrypt</a>
  /// </li>
  /// <li>
  /// <a>GenerateDataKey</a>
  /// </li>
  /// <li>
  /// <a>GenerateDataKeyPair</a>
  /// </li>
  /// <li>
  /// <a>ReEncrypt</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [DisabledException].
  /// May throw [DryRunOperationException].
  /// May throw [IncorrectKeyException].
  /// May throw [InvalidCiphertextException].
  /// May throw [InvalidGrantTokenException].
  /// May throw [InvalidKeyUsageException].
  /// May throw [KeyUnavailableException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [ciphertextBlob] :
  /// Ciphertext to be decrypted. The blob includes metadata.
  ///
  /// This parameter is required in all cases except when <code>DryRun</code> is
  /// <code>true</code> and <code>DryRunModifiers</code> is set to
  /// <code>IGNORE_CIPHERTEXT</code>.
  ///
  /// Parameter [dryRun] :
  /// Checks if your request will succeed. <code>DryRun</code> is an optional
  /// parameter.
  ///
  /// To learn more about how to use this parameter, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/testing-permissions.html">Testing
  /// your permissions</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [dryRunModifiers] :
  /// Specifies the modifiers to apply to the dry run operation.
  /// <code>DryRunModifiers</code> is an optional parameter that only applies
  /// when <code>DryRun</code> is set to <code>true</code>.
  ///
  /// When set to <code>IGNORE_CIPHERTEXT</code>, KMS performs only
  /// authorization validation without ciphertext validation. This allows you to
  /// test permissions without requiring a valid ciphertext blob.
  ///
  /// To learn more about how to use this parameter, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/testing-permissions.html">Testing
  /// your permissions</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [encryptionAlgorithm] :
  /// Specifies the encryption algorithm that will be used to decrypt the
  /// ciphertext. Specify the same algorithm that was used to encrypt the data.
  /// If you specify a different algorithm, the <code>Decrypt</code> operation
  /// fails.
  ///
  /// This parameter is required only when the ciphertext was encrypted under an
  /// asymmetric KMS key. The default value, <code>SYMMETRIC_DEFAULT</code>,
  /// represents the only supported algorithm that is valid for symmetric
  /// encryption KMS keys.
  ///
  /// Parameter [encryptionContext] :
  /// Specifies the encryption context to use when decrypting the data. An
  /// encryption context is valid only for <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-cryptography.html#cryptographic-operations">cryptographic
  /// operations</a> with a symmetric encryption KMS key. The standard
  /// asymmetric encryption algorithms and HMAC algorithms that KMS uses do not
  /// support an encryption context.
  ///
  /// An <i>encryption context</i> is a collection of non-secret key-value pairs
  /// that represent additional authenticated data. When you use an encryption
  /// context to encrypt data, you must specify the same (an exact
  /// case-sensitive match) encryption context to decrypt the data. An
  /// encryption context is supported only on operations with symmetric
  /// encryption KMS keys. On operations with symmetric encryption KMS keys, an
  /// encryption context is optional, but it is strongly recommended.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/encrypt_context.html">Encryption
  /// context</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [grantTokens] :
  /// A list of grant tokens.
  ///
  /// Use a grant token when your permission to call this operation comes from a
  /// new grant that has not yet achieved <i>eventual consistency</i>. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#grant_token">Grant
  /// token</a> and <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/using-grant-token.html">Using
  /// a grant token</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [keyId] :
  /// Specifies the KMS key that KMS uses to decrypt the ciphertext.
  ///
  /// Enter a key ID of the KMS key that was used to encrypt the ciphertext. If
  /// you identify a different KMS key, the <code>Decrypt</code> operation
  /// throws an <code>IncorrectKeyException</code>.
  ///
  /// This parameter is required only when the ciphertext was encrypted under an
  /// asymmetric KMS key or when <code>DryRun</code> is <code>true</code> and
  /// <code>DryRunModifiers</code> is set to <code>IGNORE_CIPHERTEXT</code>. If
  /// you used a symmetric encryption KMS key, KMS can get the KMS key from
  /// metadata that it adds to the symmetric ciphertext blob. However, it is
  /// always recommended as a best practice. This practice ensures that you use
  /// the KMS key that you intend.
  ///
  /// To specify a KMS key, use its key ID, key ARN, alias name, or alias ARN.
  /// When using an alias name, prefix it with <code>"alias/"</code>. To specify
  /// a KMS key in a different Amazon Web Services account, you should use the
  /// key ARN or alias ARN.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Alias name: <code>alias/ExampleAlias</code>
  /// </li>
  /// <li>
  /// Alias ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:alias/ExampleAlias</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>. To get the alias name and alias ARN, use
  /// <a>ListAliases</a>.
  ///
  /// Parameter [recipient] :
  /// A signed <a
  /// href="https://docs.aws.amazon.com/enclaves/latest/user/nitro-enclave-concepts.html#term-attestdoc">attestation
  /// document</a> from an Amazon Web Services Nitro enclave or NitroTPM, and
  /// the encryption algorithm to use with the public key in the attestation
  /// document. The only valid encryption algorithm is
  /// <code>RSAES_OAEP_SHA_256</code>.
  ///
  /// This parameter supports the <a
  /// href="https://docs.aws.amazon.com/enclaves/latest/user/developing-applications.html#sdk">Amazon
  /// Web Services Nitro Enclaves SDK</a> or any Amazon Web Services SDK for
  /// Amazon Web Services Nitro Enclaves. It supports any Amazon Web Services
  /// SDK for Amazon Web Services NitroTPM.
  ///
  /// When you use this parameter, instead of returning the plaintext data, KMS
  /// encrypts the plaintext data with the public key in the attestation
  /// document, and returns the resulting ciphertext in the
  /// <code>CiphertextForRecipient</code> field in the response. This ciphertext
  /// can be decrypted only with the private key in the attested environment.
  /// The <code>Plaintext</code> field in the response is null or empty.
  ///
  /// For information about the interaction between KMS and Amazon Web Services
  /// Nitro Enclaves or Amazon Web Services NitroTPM, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/cryptographic-attestation.html">Cryptographic
  /// attestation support in KMS</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  Future<DecryptResponse> decrypt({
    Uint8List? ciphertextBlob,
    bool? dryRun,
    List<DryRunModifierType>? dryRunModifiers,
    EncryptionAlgorithmSpec? encryptionAlgorithm,
    Map<String, String>? encryptionContext,
    List<String>? grantTokens,
    String? keyId,
    RecipientInfo? recipient,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.Decrypt'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (ciphertextBlob != null)
          'CiphertextBlob': base64Encode(ciphertextBlob),
        if (dryRun != null) 'DryRun': dryRun,
        if (dryRunModifiers != null)
          'DryRunModifiers': dryRunModifiers.map((e) => e.value).toList(),
        if (encryptionAlgorithm != null)
          'EncryptionAlgorithm': encryptionAlgorithm.value,
        if (encryptionContext != null) 'EncryptionContext': encryptionContext,
        if (grantTokens != null) 'GrantTokens': grantTokens,
        if (keyId != null) 'KeyId': keyId,
        if (recipient != null) 'Recipient': recipient,
      },
    );

    return DecryptResponse.fromJson(jsonResponse.body);
  }

  /// Deletes the specified alias.
  /// <note>
  /// Adding, deleting, or updating an alias can allow or deny permission to the
  /// KMS key. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/abac.html">ABAC
  /// for KMS</a> in the <i>Key Management Service Developer Guide</i>.
  /// </note>
  /// Because an alias is not a property of a KMS key, you can delete and change
  /// the aliases of a KMS key without affecting the KMS key. Also, aliases do
  /// not appear in the response from the <a>DescribeKey</a> operation. To get
  /// the aliases of all KMS keys, use the <a>ListAliases</a> operation.
  ///
  /// Each KMS key can have multiple aliases. To change the alias of a KMS key,
  /// use <a>DeleteAlias</a> to delete the current alias and <a>CreateAlias</a>
  /// to create a new alias. To associate an existing alias with a different KMS
  /// key, call <a>UpdateAlias</a>.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on an
  /// alias in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:DeleteAlias</a>
  /// on the alias (IAM policy).
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:DeleteAlias</a>
  /// on the KMS key (key policy).
  /// </li>
  /// </ul>
  /// For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-alias.html#alias-access">Controlling
  /// access to aliases</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>CreateAlias</a>
  /// </li>
  /// <li>
  /// <a>ListAliases</a>
  /// </li>
  /// <li>
  /// <a>UpdateAlias</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [aliasName] :
  /// The alias to be deleted. The alias name must begin with
  /// <code>alias/</code> followed by the alias name, such as
  /// <code>alias/ExampleAlias</code>.
  Future<void> deleteAlias({
    required String aliasName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.DeleteAlias'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AliasName': aliasName,
      },
    );
  }

  /// Deletes a <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html">custom
  /// key store</a>. This operation does not affect any backing elements of the
  /// custom key store. It does not delete the CloudHSM cluster that is
  /// associated with an CloudHSM key store, or affect any users or keys in the
  /// cluster. For an external key store, it does not affect the external key
  /// store proxy, external key manager, or any external keys.
  ///
  /// This operation is part of the custom key stores feature in KMS, which
  /// combines the convenience and extensive integration of KMS with the
  /// isolation and control of a key store that you own and manage.
  ///
  /// The custom key store that you delete cannot contain any <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#kms_keys">KMS
  /// keys</a>. Before deleting the key store, verify that you will never need
  /// to use any of the KMS keys in the key store for any <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-cryptography.html#cryptographic-operations">cryptographic
  /// operations</a>. Then, use <a>ScheduleKeyDeletion</a> to delete the KMS
  /// keys from the key store. After the required waiting period expires and all
  /// KMS keys are deleted from the custom key store, use
  /// <a>DisconnectCustomKeyStore</a> to disconnect the key store from KMS.
  /// Then, you can delete the custom key store.
  ///
  /// For keys in an CloudHSM key store, the <code>ScheduleKeyDeletion</code>
  /// operation makes a best effort to delete the key material from the
  /// associated cluster. However, you might need to manually <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/fix-keystore.html#fix-keystore-orphaned-key">delete
  /// the orphaned key material</a> from the cluster and its backups. KMS never
  /// creates, manages, or deletes cryptographic keys in the external key
  /// manager associated with an external key store. You must manage them using
  /// your external key manager tools.
  ///
  /// Instead of deleting the custom key store, consider using the
  /// <a>DisconnectCustomKeyStore</a> operation to disconnect the custom key
  /// store from its backing key store. While the key store is disconnected, you
  /// cannot create or use the KMS keys in the key store. But, you do not need
  /// to delete KMS keys and you can reconnect a disconnected custom key store
  /// at any time.
  ///
  /// If the operation succeeds, it returns a JSON object with no properties.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a
  /// custom key store in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:DeleteCustomKeyStore</a>
  /// (IAM policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>ConnectCustomKeyStore</a>
  /// </li>
  /// <li>
  /// <a>CreateCustomKeyStore</a>
  /// </li>
  /// <li>
  /// <a>DescribeCustomKeyStores</a>
  /// </li>
  /// <li>
  /// <a>DisconnectCustomKeyStore</a>
  /// </li>
  /// <li>
  /// <a>UpdateCustomKeyStore</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [CustomKeyStoreHasCMKsException].
  /// May throw [CustomKeyStoreInvalidStateException].
  /// May throw [CustomKeyStoreNotFoundException].
  /// May throw [KMSInternalException].
  ///
  /// Parameter [customKeyStoreId] :
  /// Enter the ID of the custom key store you want to delete. To find the ID of
  /// a custom key store, use the <a>DescribeCustomKeyStores</a> operation.
  Future<void> deleteCustomKeyStore({
    required String customKeyStoreId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.DeleteCustomKeyStore'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'CustomKeyStoreId': customKeyStoreId,
      },
    );
  }

  /// Deletes key material that was previously imported. This operation makes
  /// the specified KMS key temporarily unusable. To restore the usability of
  /// the KMS key, reimport the same key material. For more information about
  /// importing key material into KMS, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys.html">Importing
  /// Key Material</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// When the specified KMS key is in the <code>PendingDeletion</code> state,
  /// this operation does not change the KMS key's state. Otherwise, it changes
  /// the KMS key's state to <code>PendingImport</code>.
  /// <p class="title"> <b>Considerations for multi-Region symmetric encryption
  /// keys</b>
  ///
  /// <ul>
  /// <li>
  /// When you delete the key material of a primary Region key that is in
  /// <code>PENDING_ROTATION</code> or
  /// <code>PENDING_MULTI_REGION_IMPORT_AND_ROTATION</code>state, you'll also be
  /// deleting the key materials for the replica Region keys.
  /// </li>
  /// <li>
  /// If you delete any key material of a replica Region key, the primary Region
  /// key and other replica Region keys remain unchanged.
  /// </li>
  /// </ul>
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a KMS
  /// key in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:DeleteImportedKeyMaterial</a>
  /// (key policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>GetParametersForImport</a>
  /// </li>
  /// <li>
  /// <a>ListKeyRotations</a>
  /// </li>
  /// <li>
  /// <a>ImportKeyMaterial</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [InvalidArnException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  /// May throw [UnsupportedOperationException].
  ///
  /// Parameter [keyId] :
  /// Identifies the KMS key from which you are deleting imported key material.
  /// The <code>Origin</code> of the KMS key must be <code>EXTERNAL</code>.
  ///
  /// Specify the key ID or key ARN of the KMS key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  ///
  /// Parameter [keyMaterialId] :
  /// Identifies the imported key material you are deleting.
  /// <important>
  /// If no KeyMaterialId is specified, KMS deletes the current key material.
  /// </important>
  /// To get the list of key material IDs associated with a KMS key, use
  /// <a>ListKeyRotations</a>.
  Future<DeleteImportedKeyMaterialResponse> deleteImportedKeyMaterial({
    required String keyId,
    String? keyMaterialId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.DeleteImportedKeyMaterial'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        if (keyMaterialId != null) 'KeyMaterialId': keyMaterialId,
      },
    );

    return DeleteImportedKeyMaterialResponse.fromJson(jsonResponse.body);
  }

  /// Derives a shared secret using a key agreement algorithm.
  /// <note>
  /// You must use an asymmetric NIST-standard elliptic curve (ECC) or SM2
  /// (China Regions only) KMS key pair with a <code>KeyUsage</code> value of
  /// <code>KEY_AGREEMENT</code> to call DeriveSharedSecret.
  /// </note>
  /// DeriveSharedSecret uses the <a
  /// href="https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-56Ar3.pdf#page=60">Elliptic
  /// Curve Cryptography Cofactor Diffie-Hellman Primitive</a> (ECDH) to
  /// establish a key agreement between two peers by deriving a shared secret
  /// from their elliptic curve public-private key pairs. You can use the raw
  /// shared secret that DeriveSharedSecret returns to derive a symmetric key
  /// that can encrypt and decrypt data that is sent between the two peers, or
  /// that can generate and verify HMACs. KMS recommends that you follow <a
  /// href="https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-56Cr2.pdf">NIST
  /// recommendations for key derivation</a> when using the raw shared secret to
  /// derive a symmetric key.
  ///
  /// The following workflow demonstrates how to establish key agreement over an
  /// insecure communication channel using DeriveSharedSecret.
  /// <ol>
  /// <li>
  /// <b>Alice</b> calls <a>CreateKey</a> to create an asymmetric KMS key pair
  /// with a <code>KeyUsage</code> value of <code>KEY_AGREEMENT</code>.
  ///
  /// The asymmetric KMS key must use a NIST-standard elliptic curve (ECC) or
  /// SM2 (China Regions only) key spec.
  /// </li>
  /// <li>
  /// <b>Bob</b> creates an elliptic curve key pair.
  ///
  /// Bob can call <a>CreateKey</a> to create an asymmetric KMS key pair or
  /// generate a key pair outside of KMS. Bob's key pair must use the same
  /// NIST-standard elliptic curve (ECC) or SM2 (China Regions ony) curve as
  /// Alice.
  /// </li>
  /// <li>
  /// Alice and Bob <b>exchange their public keys</b> through an insecure
  /// communication channel (like the internet).
  ///
  /// Use <a>GetPublicKey</a> to download the public key of your asymmetric KMS
  /// key pair.
  /// <note>
  /// KMS strongly recommends verifying that the public key you receive came
  /// from the expected party before using it to derive a shared secret.
  /// </note> </li>
  /// <li>
  /// <b>Alice</b> calls DeriveSharedSecret.
  ///
  /// KMS uses the private key from the KMS key pair generated in <b>Step 1</b>,
  /// Bob's public key, and the Elliptic Curve Cryptography Cofactor
  /// Diffie-Hellman Primitive to derive the shared secret. The private key in
  /// your KMS key pair never leaves KMS unencrypted. DeriveSharedSecret returns
  /// the raw shared secret.
  /// </li>
  /// <li>
  /// <b>Bob</b> uses the Elliptic Curve Cryptography Cofactor Diffie-Hellman
  /// Primitive to calculate the same raw secret using his private key and
  /// Alice's public key.
  /// </li> </ol>
  /// To derive a shared secret you must provide a key agreement algorithm, the
  /// private key of the caller's asymmetric NIST-standard elliptic curve or SM2
  /// (China Regions only) KMS key pair, and the public key from your peer's
  /// NIST-standard elliptic curve or SM2 (China Regions only) key pair. The
  /// public key can be from another asymmetric KMS key pair or from a key pair
  /// generated outside of KMS, but both key pairs must be on the same elliptic
  /// curve.
  ///
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: Yes. To perform this operation with a KMS key in
  /// a different Amazon Web Services account, specify the key ARN or alias ARN
  /// in the value of the <code>KeyId</code> parameter.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:DeriveSharedSecret</a>
  /// (key policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>CreateKey</a>
  /// </li>
  /// <li>
  /// <a>GetPublicKey</a>
  /// </li>
  /// <li>
  /// <a>DescribeKey</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [DisabledException].
  /// May throw [DryRunOperationException].
  /// May throw [InvalidGrantTokenException].
  /// May throw [InvalidKeyUsageException].
  /// May throw [KeyUnavailableException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [keyAgreementAlgorithm] :
  /// Specifies the key agreement algorithm used to derive the shared secret.
  /// The only valid value is <code>ECDH</code>.
  ///
  /// Parameter [keyId] :
  /// Identifies an asymmetric NIST-standard ECC or SM2 (China Regions only) KMS
  /// key. KMS uses the private key in the specified key pair to derive the
  /// shared secret. The key usage of the KMS key must be
  /// <code>KEY_AGREEMENT</code>. To find the <code>KeyUsage</code> of a KMS
  /// key, use the <a>DescribeKey</a> operation.
  ///
  /// To specify a KMS key, use its key ID, key ARN, alias name, or alias ARN.
  /// When using an alias name, prefix it with <code>"alias/"</code>. To specify
  /// a KMS key in a different Amazon Web Services account, you must use the key
  /// ARN or alias ARN.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Alias name: <code>alias/ExampleAlias</code>
  /// </li>
  /// <li>
  /// Alias ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:alias/ExampleAlias</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>. To get the alias name and alias ARN, use
  /// <a>ListAliases</a>.
  ///
  /// Parameter [publicKey] :
  /// Specifies the public key in your peer's NIST-standard elliptic curve (ECC)
  /// or SM2 (China Regions only) key pair.
  ///
  /// The public key must be a DER-encoded X.509 public key, also known as
  /// <code>SubjectPublicKeyInfo</code> (SPKI), as defined in <a
  /// href="https://tools.ietf.org/html/rfc5280">RFC 5280</a>.
  ///
  /// <a>GetPublicKey</a> returns the public key of an asymmetric KMS key pair
  /// in the required DER-encoded format.
  /// <note>
  /// If you use <a
  /// href="https://docs.aws.amazon.com/cli/v1/userguide/cli-chap-welcome.html">Amazon
  /// Web Services CLI version 1</a>, you must provide the DER-encoded X.509
  /// public key in a file. Otherwise, the Amazon Web Services CLI
  /// Base64-encodes the public key a second time, resulting in a
  /// <code>ValidationException</code>.
  /// </note>
  /// You can specify the public key as binary data in a file using fileb
  /// (<code>fileb://<path-to-file></code>) or in-line using a Base64 encoded
  /// string.
  ///
  /// Parameter [dryRun] :
  /// Checks if your request will succeed. <code>DryRun</code> is an optional
  /// parameter.
  ///
  /// To learn more about how to use this parameter, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/testing-permissions.html">Testing
  /// your permissions</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [grantTokens] :
  /// A list of grant tokens.
  ///
  /// Use a grant token when your permission to call this operation comes from a
  /// new grant that has not yet achieved <i>eventual consistency</i>. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#grant_token">Grant
  /// token</a> and <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/using-grant-token.html">Using
  /// a grant token</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [recipient] :
  /// A signed <a
  /// href="https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/nitro-enclave-how.html#term-attestdoc">attestation
  /// document</a> from an Amazon Web Services Nitro enclave or NitroTPM, and
  /// the encryption algorithm to use with the public key in the attestation
  /// document. The only valid encryption algorithm is
  /// <code>RSAES_OAEP_SHA_256</code>.
  ///
  /// This parameter only supports attestation documents for Amazon Web Services
  /// Nitro Enclaves or Amazon Web Services NitroTPM. To call DeriveSharedSecret
  /// generate an attestation document use either <a
  /// href="https://docs.aws.amazon.com/enclaves/latest/user/developing-applications.html#sdk">Amazon
  /// Web Services Nitro Enclaves SDK</a> for an Amazon Web Services Nitro
  /// Enclaves or <a
  /// href="https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/attestation-get-doc.html">Amazon
  /// Web Services NitroTPM tools</a> for Amazon Web Services NitroTPM. Then use
  /// the Recipient parameter from any Amazon Web Services SDK to provide the
  /// attestation document for the attested environment.
  ///
  /// When you use this parameter, instead of returning a plaintext copy of the
  /// shared secret, KMS encrypts the plaintext shared secret under the public
  /// key in the attestation document, and returns the resulting ciphertext in
  /// the <code>CiphertextForRecipient</code> field in the response. This
  /// ciphertext can be decrypted only with the private key in the attested
  /// environment. The <code>CiphertextBlob</code> field in the response
  /// contains the encrypted shared secret derived from the KMS key specified by
  /// the <code>KeyId</code> parameter and public key specified by the
  /// <code>PublicKey</code> parameter. The <code>SharedSecret</code> field in
  /// the response is null or empty.
  ///
  /// For information about the interaction between KMS and Amazon Web Services
  /// Nitro Enclaves or Amazon Web Services NitroTPM, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/cryptographic-attestation.html">Cryptographic
  /// attestation support in KMS</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  Future<DeriveSharedSecretResponse> deriveSharedSecret({
    required KeyAgreementAlgorithmSpec keyAgreementAlgorithm,
    required String keyId,
    required Uint8List publicKey,
    bool? dryRun,
    List<String>? grantTokens,
    RecipientInfo? recipient,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.DeriveSharedSecret'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyAgreementAlgorithm': keyAgreementAlgorithm.value,
        'KeyId': keyId,
        'PublicKey': base64Encode(publicKey),
        if (dryRun != null) 'DryRun': dryRun,
        if (grantTokens != null) 'GrantTokens': grantTokens,
        if (recipient != null) 'Recipient': recipient,
      },
    );

    return DeriveSharedSecretResponse.fromJson(jsonResponse.body);
  }

  /// Gets information about <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html">custom
  /// key stores</a> in the account and Region.
  ///
  /// This operation is part of the custom key stores feature in KMS, which
  /// combines the convenience and extensive integration of KMS with the
  /// isolation and control of a key store that you own and manage.
  ///
  /// By default, this operation returns information about all custom key stores
  /// in the account and Region. To get only information about a particular
  /// custom key store, use either the <code>CustomKeyStoreName</code> or
  /// <code>CustomKeyStoreId</code> parameter (but not both).
  ///
  /// To determine whether the custom key store is connected to its CloudHSM
  /// cluster or external key store proxy, use the <code>ConnectionState</code>
  /// element in the response. If an attempt to connect the custom key store
  /// failed, the <code>ConnectionState</code> value is <code>FAILED</code> and
  /// the <code>ConnectionErrorCode</code> element in the response indicates the
  /// cause of the failure. For help interpreting the
  /// <code>ConnectionErrorCode</code>, see <a>CustomKeyStoresListEntry</a>.
  ///
  /// Custom key stores have a <code>DISCONNECTED</code> connection state if the
  /// key store has never been connected or you used the
  /// <a>DisconnectCustomKeyStore</a> operation to disconnect it. Otherwise, the
  /// connection state is CONNECTED. If your custom key store connection state
  /// is <code>CONNECTED</code> but you are having trouble using it, verify that
  /// the backing store is active and available. For an CloudHSM key store,
  /// verify that the associated CloudHSM cluster is active and contains the
  /// minimum number of HSMs required for the operation, if any. For an external
  /// key store, verify that the external key store proxy and its associated
  /// external key manager are reachable and enabled.
  ///
  /// For help repairing your CloudHSM key store, see the <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/fix-keystore.html">Troubleshooting
  /// CloudHSM key stores</a>. For help repairing your external key store, see
  /// the <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/xks-troubleshooting.html">Troubleshooting
  /// external key stores</a>. Both topics are in the <i>Key Management Service
  /// Developer Guide</i>.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a
  /// custom key store in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:DescribeCustomKeyStores</a>
  /// (IAM policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>ConnectCustomKeyStore</a>
  /// </li>
  /// <li>
  /// <a>CreateCustomKeyStore</a>
  /// </li>
  /// <li>
  /// <a>DeleteCustomKeyStore</a>
  /// </li>
  /// <li>
  /// <a>DisconnectCustomKeyStore</a>
  /// </li>
  /// <li>
  /// <a>UpdateCustomKeyStore</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [CustomKeyStoreNotFoundException].
  /// May throw [InvalidMarkerException].
  /// May throw [KMSInternalException].
  ///
  /// Parameter [customKeyStoreId] :
  /// Gets only information about the specified custom key store. Enter the key
  /// store ID.
  ///
  /// By default, this operation gets information about all custom key stores in
  /// the account and Region. To limit the output to a particular custom key
  /// store, provide either the <code>CustomKeyStoreId</code> or
  /// <code>CustomKeyStoreName</code> parameter, but not both.
  ///
  /// Parameter [customKeyStoreName] :
  /// Gets only information about the specified custom key store. Enter the
  /// friendly name of the custom key store.
  ///
  /// By default, this operation gets information about all custom key stores in
  /// the account and Region. To limit the output to a particular custom key
  /// store, provide either the <code>CustomKeyStoreId</code> or
  /// <code>CustomKeyStoreName</code> parameter, but not both.
  ///
  /// Parameter [limit] :
  /// Use this parameter to specify the maximum number of items to return. When
  /// this value is present, KMS does not return more than the specified number
  /// of items, but it might return fewer.
  ///
  /// Parameter [marker] :
  /// Use this parameter in a subsequent request after you receive a response
  /// with truncated results. Set it to the value of <code>NextMarker</code>
  /// from the truncated response you just received.
  Future<DescribeCustomKeyStoresResponse> describeCustomKeyStores({
    String? customKeyStoreId,
    String? customKeyStoreName,
    int? limit,
    String? marker,
  }) async {
    _s.validateNumRange(
      'limit',
      limit,
      1,
      1000,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.DescribeCustomKeyStores'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (customKeyStoreId != null) 'CustomKeyStoreId': customKeyStoreId,
        if (customKeyStoreName != null)
          'CustomKeyStoreName': customKeyStoreName,
        if (limit != null) 'Limit': limit,
        if (marker != null) 'Marker': marker,
      },
    );

    return DescribeCustomKeyStoresResponse.fromJson(jsonResponse.body);
  }

  /// Provides detailed information about a KMS key. You can run
  /// <code>DescribeKey</code> on a <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#customer-mgn-key">customer
  /// managed key</a> or an <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-key">Amazon
  /// Web Services managed key</a>.
  ///
  /// This detailed information includes the key ARN, creation date (and
  /// deletion date, if applicable), the key state, and the origin and
  /// expiration date (if any) of the key material. It includes fields, like
  /// <code>KeySpec</code>, that help you distinguish different types of KMS
  /// keys. It also displays the key usage (encryption, signing, or generating
  /// and verifying MACs) and the algorithms that the KMS key supports.
  ///
  /// For <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-overview.html">multi-Region
  /// keys</a>, <code>DescribeKey</code> displays the primary key and all
  /// related replica keys. For KMS keys in <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/keystore-cloudhsm.html">CloudHSM
  /// key stores</a>, it includes information about the key store, such as the
  /// key store ID and the CloudHSM cluster ID. For KMS keys in <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/keystore-external.html">external
  /// key stores</a>, it includes the custom key store ID and the ID of the
  /// external key.
  ///
  /// <code>DescribeKey</code> does not return the following information:
  ///
  /// <ul>
  /// <li>
  /// Aliases associated with the KMS key. To get this information, use
  /// <a>ListAliases</a>.
  /// </li>
  /// <li>
  /// Whether automatic key rotation is enabled on the KMS key. To get this
  /// information, use <a>GetKeyRotationStatus</a>. Also, some key states
  /// prevent a KMS key from being automatically rotated. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/rotate-keys.html#rotate-keys-how-it-works">How
  /// key rotation works</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  /// </li>
  /// <li>
  /// Tags on the KMS key. To get this information, use <a>ListResourceTags</a>.
  /// </li>
  /// <li>
  /// Key policies and grants on the KMS key. To get this information, use
  /// <a>GetKeyPolicy</a> and <a>ListGrants</a>.
  /// </li>
  /// </ul>
  /// In general, <code>DescribeKey</code> is a non-mutating operation. It
  /// returns data about KMS keys, but doesn't change them. However, Amazon Web
  /// Services services use <code>DescribeKey</code> to create <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-key">Amazon
  /// Web Services managed keys</a> from a <i>predefined Amazon Web Services
  /// alias</i> with no key ID.
  ///
  /// <b>Cross-account use</b>: Yes. To perform this operation with a KMS key in
  /// a different Amazon Web Services account, specify the key ARN or alias ARN
  /// in the value of the <code>KeyId</code> parameter.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:DescribeKey</a>
  /// (key policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>GetKeyPolicy</a>
  /// </li>
  /// <li>
  /// <a>GetKeyRotationStatus</a>
  /// </li>
  /// <li>
  /// <a>ListAliases</a>
  /// </li>
  /// <li>
  /// <a>ListGrants</a>
  /// </li>
  /// <li>
  /// <a>ListKeys</a>
  /// </li>
  /// <li>
  /// <a>ListResourceTags</a>
  /// </li>
  /// <li>
  /// <a>ListRetirableGrants</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [InvalidArnException].
  /// May throw [KMSInternalException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [keyId] :
  /// Describes the specified KMS key.
  ///
  /// If you specify a predefined Amazon Web Services alias (an Amazon Web
  /// Services alias with no key ID), KMS associates the alias with an <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-key">Amazon
  /// Web Services managed key</a> and returns its <code>KeyId</code> and
  /// <code>Arn</code> in the response.
  ///
  /// To specify a KMS key, use its key ID, key ARN, alias name, or alias ARN.
  /// When using an alias name, prefix it with <code>"alias/"</code>. To specify
  /// a KMS key in a different Amazon Web Services account, you must use the key
  /// ARN or alias ARN.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Alias name: <code>alias/ExampleAlias</code>
  /// </li>
  /// <li>
  /// Alias ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:alias/ExampleAlias</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>. To get the alias name and alias ARN, use
  /// <a>ListAliases</a>.
  ///
  /// Parameter [grantTokens] :
  /// A list of grant tokens.
  ///
  /// Use a grant token when your permission to call this operation comes from a
  /// new grant that has not yet achieved <i>eventual consistency</i>. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#grant_token">Grant
  /// token</a> and <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/using-grant-token.html">Using
  /// a grant token</a> in the <i>Key Management Service Developer Guide</i>.
  Future<DescribeKeyResponse> describeKey({
    required String keyId,
    List<String>? grantTokens,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.DescribeKey'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        if (grantTokens != null) 'GrantTokens': grantTokens,
      },
    );

    return DescribeKeyResponse.fromJson(jsonResponse.body);
  }

  /// Sets the state of a KMS key to disabled. This change temporarily prevents
  /// use of the KMS key for <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-cryptography.html#cryptographic-operations">cryptographic
  /// operations</a>.
  ///
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For more information about how key state affects the use of a KMS
  /// key, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i> <i>Key Management Service Developer
  /// Guide</i> </i>.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a KMS
  /// key in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:DisableKey</a>
  /// (key policy)
  ///
  /// <b>Related operations</b>: <a>EnableKey</a>
  ///
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [InvalidArnException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [keyId] :
  /// Identifies the KMS key to disable.
  ///
  /// Specify the key ID or key ARN of the KMS key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  Future<void> disableKey({
    required String keyId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.DisableKey'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
      },
    );
  }

  /// Disables <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/rotating-keys-enable-disable.html">automatic
  /// rotation of the key material</a> of the specified symmetric encryption KMS
  /// key.
  ///
  /// Automatic key rotation is supported only on symmetric encryption KMS keys.
  /// You cannot enable automatic rotation of <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html">asymmetric
  /// KMS keys</a>, <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/hmac.html">HMAC
  /// KMS keys</a>, KMS keys with <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys.html">imported
  /// key material</a>, or KMS keys in a <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html">custom
  /// key store</a>. To enable or disable automatic rotation of a set of related
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/rotate-keys.html#multi-region-rotate">multi-Region
  /// keys</a>, set the property on the primary key.
  ///
  /// You can enable (<a>EnableKeyRotation</a>) and disable automatic rotation
  /// of the key material in <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#customer-mgn-key">customer
  /// managed KMS keys</a>. Key material rotation of <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-key">Amazon
  /// Web Services managed KMS keys</a> is not configurable. KMS always rotates
  /// the key material for every year. Rotation of <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-owned-key">Amazon
  /// Web Services owned KMS keys</a> varies.
  /// <note>
  /// In May 2022, KMS changed the rotation schedule for Amazon Web Services
  /// managed keys from every three years to every year. For details, see
  /// <a>EnableKeyRotation</a>.
  /// </note>
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a KMS
  /// key in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:DisableKeyRotation</a>
  /// (key policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>EnableKeyRotation</a>
  /// </li>
  /// <li>
  /// <a>GetKeyRotationStatus</a>
  /// </li>
  /// <li>
  /// <a>ListKeyRotations</a>
  /// </li>
  /// <li>
  /// <a>RotateKeyOnDemand</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [DisabledException].
  /// May throw [InvalidArnException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  /// May throw [UnsupportedOperationException].
  ///
  /// Parameter [keyId] :
  /// Identifies a symmetric encryption KMS key. You cannot enable or disable
  /// automatic rotation of <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html#asymmetric-cmks">asymmetric
  /// KMS keys</a>, <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/hmac.html">HMAC
  /// KMS keys</a>, KMS keys with <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys.html">imported
  /// key material</a>, or KMS keys in a <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html">custom
  /// key store</a>.
  ///
  /// Specify the key ID or key ARN of the KMS key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  Future<void> disableKeyRotation({
    required String keyId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.DisableKeyRotation'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
      },
    );
  }

  /// Disconnects the <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html">custom
  /// key store</a> from its backing key store. This operation disconnects an
  /// CloudHSM key store from its associated CloudHSM cluster or disconnects an
  /// external key store from the external key store proxy that communicates
  /// with your external key manager.
  ///
  /// This operation is part of the custom key stores feature in KMS, which
  /// combines the convenience and extensive integration of KMS with the
  /// isolation and control of a key store that you own and manage.
  ///
  /// While a custom key store is disconnected, you can manage the custom key
  /// store and its KMS keys, but you cannot create or use its KMS keys. You can
  /// reconnect the custom key store at any time.
  /// <note>
  /// While a custom key store is disconnected, all attempts to create KMS keys
  /// in the custom key store or to use existing KMS keys in <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-cryptography.html#cryptographic-operations">cryptographic
  /// operations</a> will fail. This action can prevent users from storing and
  /// accessing sensitive data.
  /// </note>
  /// When you disconnect a custom key store, its <code>ConnectionState</code>
  /// changes to <code>Disconnected</code>. To find the connection state of a
  /// custom key store, use the <a>DescribeCustomKeyStores</a> operation. To
  /// reconnect a custom key store, use the <a>ConnectCustomKeyStore</a>
  /// operation.
  ///
  /// If the operation succeeds, it returns a JSON object with no properties.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a
  /// custom key store in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:DisconnectCustomKeyStore</a>
  /// (IAM policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>ConnectCustomKeyStore</a>
  /// </li>
  /// <li>
  /// <a>CreateCustomKeyStore</a>
  /// </li>
  /// <li>
  /// <a>DeleteCustomKeyStore</a>
  /// </li>
  /// <li>
  /// <a>DescribeCustomKeyStores</a>
  /// </li>
  /// <li>
  /// <a>UpdateCustomKeyStore</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [CustomKeyStoreInvalidStateException].
  /// May throw [CustomKeyStoreNotFoundException].
  /// May throw [KMSInternalException].
  ///
  /// Parameter [customKeyStoreId] :
  /// Enter the ID of the custom key store you want to disconnect. To find the
  /// ID of a custom key store, use the <a>DescribeCustomKeyStores</a>
  /// operation.
  Future<void> disconnectCustomKeyStore({
    required String customKeyStoreId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.DisconnectCustomKeyStore'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'CustomKeyStoreId': customKeyStoreId,
      },
    );
  }

  /// Sets the key state of a KMS key to enabled. This allows you to use the KMS
  /// key for <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-cryptography.html#cryptographic-operations">cryptographic
  /// operations</a>.
  ///
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a KMS
  /// key in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:EnableKey</a>
  /// (key policy)
  ///
  /// <b>Related operations</b>: <a>DisableKey</a>
  ///
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [InvalidArnException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [LimitExceededException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [keyId] :
  /// Identifies the KMS key to enable.
  ///
  /// Specify the key ID or key ARN of the KMS key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  Future<void> enableKey({
    required String keyId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.EnableKey'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
      },
    );
  }

  /// Enables <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/rotating-keys-enable-disable.html">automatic
  /// rotation of the key material</a> of the specified symmetric encryption KMS
  /// key.
  ///
  /// By default, when you enable automatic rotation of a <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#customer-mgn-key">customer
  /// managed KMS key</a>, KMS rotates the key material of the KMS key one year
  /// (approximately 365 days) from the enable date and every year thereafter.
  /// You can use the optional <code>RotationPeriodInDays</code> parameter to
  /// specify a custom rotation period when you enable key rotation, or you can
  /// use <code>RotationPeriodInDays</code> to modify the rotation period of a
  /// key that you previously enabled automatic key rotation on.
  ///
  /// You can monitor rotation of the key material for your KMS keys in
  /// CloudTrail and Amazon CloudWatch. To disable rotation of the key material
  /// in a customer managed KMS key, use the <a>DisableKeyRotation</a>
  /// operation. You can use the <a>GetKeyRotationStatus</a> operation to
  /// identify any in progress rotations. You can use the
  /// <a>ListKeyRotations</a> operation to view the details of completed
  /// rotations.
  ///
  /// Automatic key rotation is supported only on symmetric encryption KMS keys.
  /// You cannot enable automatic rotation of <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html">asymmetric
  /// KMS keys</a>, <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/hmac.html">HMAC
  /// KMS keys</a>, KMS keys with <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys.html">imported
  /// key material</a>, or KMS keys in a <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html">custom
  /// key store</a>. To enable or disable automatic rotation of a set of related
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/rotate-keys.html#multi-region-rotate">multi-Region
  /// keys</a>, set the property on the primary key.
  ///
  /// You cannot enable or disable automatic rotation of <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-key">Amazon
  /// Web Services managed KMS keys</a>. KMS always rotates the key material of
  /// Amazon Web Services managed keys every year. Rotation of <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-owned-key">Amazon
  /// Web Services owned KMS keys</a> is managed by the Amazon Web Services
  /// service that owns the key.
  /// <note>
  /// In May 2022, KMS changed the rotation schedule for Amazon Web Services
  /// managed keys from every three years (approximately 1,095 days) to every
  /// year (approximately 365 days).
  ///
  /// New Amazon Web Services managed keys are automatically rotated one year
  /// after they are created, and approximately every year thereafter.
  ///
  /// Existing Amazon Web Services managed keys are automatically rotated one
  /// year after their most recent rotation, and every year thereafter.
  /// </note>
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a KMS
  /// key in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:EnableKeyRotation</a>
  /// (key policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>DisableKeyRotation</a>
  /// </li>
  /// <li>
  /// <a>GetKeyRotationStatus</a>
  /// </li>
  /// <li>
  /// <a>ListKeyRotations</a>
  /// </li>
  /// <li>
  /// <a>RotateKeyOnDemand</a>
  /// <note>
  /// You can perform on-demand (<a>RotateKeyOnDemand</a>) rotation of the key
  /// material in customer managed KMS keys, regardless of whether or not
  /// automatic key rotation is enabled.
  /// </note> </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [DisabledException].
  /// May throw [InvalidArnException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  /// May throw [UnsupportedOperationException].
  ///
  /// Parameter [keyId] :
  /// Identifies a symmetric encryption KMS key. You cannot enable automatic
  /// rotation of <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html">asymmetric
  /// KMS keys</a>, <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/hmac.html">HMAC
  /// KMS keys</a>, KMS keys with <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys.html">imported
  /// key material</a>, or KMS keys in a <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html">custom
  /// key store</a>. To enable or disable automatic rotation of a set of related
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/rotate-keys.html#multi-region-rotate">multi-Region
  /// keys</a>, set the property on the primary key.
  ///
  /// Specify the key ID or key ARN of the KMS key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  ///
  /// Parameter [rotationPeriodInDays] :
  /// Use this parameter to specify a custom period of time between each
  /// rotation date. If no value is specified, the default value is 365 days.
  ///
  /// The rotation period defines the number of days after you enable automatic
  /// key rotation that KMS will rotate your key material, and the number of
  /// days between each automatic rotation thereafter.
  ///
  /// You can use the <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/conditions-kms.html#conditions-kms-rotation-period-in-days">
  /// <code>kms:RotationPeriodInDays</code> </a> condition key to further
  /// constrain the values that principals can specify in the
  /// <code>RotationPeriodInDays</code> parameter.
  ///
  ///
  Future<void> enableKeyRotation({
    required String keyId,
    int? rotationPeriodInDays,
  }) async {
    _s.validateNumRange(
      'rotationPeriodInDays',
      rotationPeriodInDays,
      90,
      2560,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.EnableKeyRotation'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        if (rotationPeriodInDays != null)
          'RotationPeriodInDays': rotationPeriodInDays,
      },
    );
  }

  /// Encrypts plaintext of up to 4,096 bytes using a KMS key. You can use a
  /// symmetric or asymmetric KMS key with a <code>KeyUsage</code> of
  /// <code>ENCRYPT_DECRYPT</code>.
  ///
  /// You can use this operation to encrypt small amounts of arbitrary data,
  /// such as a personal identifier or database password, or other sensitive
  /// information. You don't need to use the <code>Encrypt</code> operation to
  /// encrypt a data key. The <a>GenerateDataKey</a> and
  /// <a>GenerateDataKeyPair</a> operations return a plaintext data key and an
  /// encrypted copy of that data key.
  ///
  /// If you use a symmetric encryption KMS key, you can use an encryption
  /// context to add additional security to your encryption operation. If you
  /// specify an <code>EncryptionContext</code> when encrypting data, you must
  /// specify the same encryption context (a case-sensitive exact match) when
  /// decrypting the data. Otherwise, the request to decrypt fails with an
  /// <code>InvalidCiphertextException</code>. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/encrypt_context.html">Encryption
  /// Context</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// If you specify an asymmetric KMS key, you must also specify the encryption
  /// algorithm. The algorithm must be compatible with the KMS key spec.
  /// <important>
  /// When you use an asymmetric KMS key to encrypt or reencrypt data, be sure
  /// to record the KMS key and encryption algorithm that you choose. You will
  /// be required to provide the same KMS key and encryption algorithm when you
  /// decrypt the data. If the KMS key and algorithm do not match the values
  /// used to encrypt the data, the decrypt operation fails.
  ///
  /// You are not required to supply the key ID and encryption algorithm when
  /// you decrypt with symmetric encryption KMS keys because KMS stores this
  /// information in the ciphertext blob. KMS cannot store metadata in
  /// ciphertext generated with asymmetric keys. The standard format for
  /// asymmetric key ciphertext does not include configurable fields.
  /// </important>
  /// The maximum size of the data that you can encrypt varies with the type of
  /// KMS key and the encryption algorithm that you choose.
  ///
  /// <ul>
  /// <li>
  /// Symmetric encryption KMS keys
  ///
  /// <ul>
  /// <li>
  /// <code>SYMMETRIC_DEFAULT</code>: 4096 bytes
  /// </li>
  /// </ul> </li>
  /// <li>
  /// <code>RSA_2048</code>
  ///
  /// <ul>
  /// <li>
  /// <code>RSAES_OAEP_SHA_1</code>: 214 bytes
  /// </li>
  /// <li>
  /// <code>RSAES_OAEP_SHA_256</code>: 190 bytes
  /// </li>
  /// </ul> </li>
  /// <li>
  /// <code>RSA_3072</code>
  ///
  /// <ul>
  /// <li>
  /// <code>RSAES_OAEP_SHA_1</code>: 342 bytes
  /// </li>
  /// <li>
  /// <code>RSAES_OAEP_SHA_256</code>: 318 bytes
  /// </li>
  /// </ul> </li>
  /// <li>
  /// <code>RSA_4096</code>
  ///
  /// <ul>
  /// <li>
  /// <code>RSAES_OAEP_SHA_1</code>: 470 bytes
  /// </li>
  /// <li>
  /// <code>RSAES_OAEP_SHA_256</code>: 446 bytes
  /// </li>
  /// </ul> </li>
  /// <li>
  /// <code>SM2PKE</code>: 1024 bytes (China Regions only)
  /// </li>
  /// </ul>
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: Yes. To perform this operation with a KMS key in
  /// a different Amazon Web Services account, specify the key ARN or alias ARN
  /// in the value of the <code>KeyId</code> parameter.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:Encrypt</a>
  /// (key policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>Decrypt</a>
  /// </li>
  /// <li>
  /// <a>GenerateDataKey</a>
  /// </li>
  /// <li>
  /// <a>GenerateDataKeyPair</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [DisabledException].
  /// May throw [DryRunOperationException].
  /// May throw [InvalidGrantTokenException].
  /// May throw [InvalidKeyUsageException].
  /// May throw [KeyUnavailableException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [keyId] :
  /// Identifies the KMS key to use in the encryption operation. The KMS key
  /// must have a <code>KeyUsage</code> of <code>ENCRYPT_DECRYPT</code>. To find
  /// the <code>KeyUsage</code> of a KMS key, use the <a>DescribeKey</a>
  /// operation.
  ///
  /// To specify a KMS key, use its key ID, key ARN, alias name, or alias ARN.
  /// When using an alias name, prefix it with <code>"alias/"</code>. To specify
  /// a KMS key in a different Amazon Web Services account, you must use the key
  /// ARN or alias ARN.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Alias name: <code>alias/ExampleAlias</code>
  /// </li>
  /// <li>
  /// Alias ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:alias/ExampleAlias</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>. To get the alias name and alias ARN, use
  /// <a>ListAliases</a>.
  ///
  /// Parameter [plaintext] :
  /// Data to be encrypted.
  ///
  /// Parameter [dryRun] :
  /// Checks if your request will succeed. <code>DryRun</code> is an optional
  /// parameter.
  ///
  /// To learn more about how to use this parameter, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/testing-permissions.html">Testing
  /// your permissions</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [encryptionAlgorithm] :
  /// Specifies the encryption algorithm that KMS will use to encrypt the
  /// plaintext message. The algorithm must be compatible with the KMS key that
  /// you specify.
  ///
  /// This parameter is required only for asymmetric KMS keys. The default
  /// value, <code>SYMMETRIC_DEFAULT</code>, is the algorithm used for symmetric
  /// encryption KMS keys. If you are using an asymmetric KMS key, we recommend
  /// RSAES_OAEP_SHA_256.
  ///
  /// The SM2PKE algorithm is only available in China Regions.
  ///
  /// Parameter [encryptionContext] :
  /// Specifies the encryption context that will be used to encrypt the data. An
  /// encryption context is valid only for <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-cryptography.html#cryptographic-operations">cryptographic
  /// operations</a> with a symmetric encryption KMS key. The standard
  /// asymmetric encryption algorithms and HMAC algorithms that KMS uses do not
  /// support an encryption context.
  /// <important>
  /// Do not include confidential or sensitive information in this field. This
  /// field may be displayed in plaintext in CloudTrail logs and other output.
  /// </important>
  /// An <i>encryption context</i> is a collection of non-secret key-value pairs
  /// that represent additional authenticated data. When you use an encryption
  /// context to encrypt data, you must specify the same (an exact
  /// case-sensitive match) encryption context to decrypt the data. An
  /// encryption context is supported only on operations with symmetric
  /// encryption KMS keys. On operations with symmetric encryption KMS keys, an
  /// encryption context is optional, but it is strongly recommended.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/encrypt_context.html">Encryption
  /// context</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [grantTokens] :
  /// A list of grant tokens.
  ///
  /// Use a grant token when your permission to call this operation comes from a
  /// new grant that has not yet achieved <i>eventual consistency</i>. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#grant_token">Grant
  /// token</a> and <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/using-grant-token.html">Using
  /// a grant token</a> in the <i>Key Management Service Developer Guide</i>.
  Future<EncryptResponse> encrypt({
    required String keyId,
    required Uint8List plaintext,
    bool? dryRun,
    EncryptionAlgorithmSpec? encryptionAlgorithm,
    Map<String, String>? encryptionContext,
    List<String>? grantTokens,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.Encrypt'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        'Plaintext': base64Encode(plaintext),
        if (dryRun != null) 'DryRun': dryRun,
        if (encryptionAlgorithm != null)
          'EncryptionAlgorithm': encryptionAlgorithm.value,
        if (encryptionContext != null) 'EncryptionContext': encryptionContext,
        if (grantTokens != null) 'GrantTokens': grantTokens,
      },
    );

    return EncryptResponse.fromJson(jsonResponse.body);
  }

  /// Returns a unique symmetric data key for use outside of KMS. This operation
  /// returns a plaintext copy of the data key and a copy that is encrypted
  /// under a symmetric encryption KMS key that you specify. The bytes in the
  /// plaintext key are random; they are not related to the caller or the KMS
  /// key. You can use the plaintext key to encrypt your data outside of KMS and
  /// store the encrypted data key with the encrypted data.
  ///
  /// To generate a data key, specify the symmetric encryption KMS key that will
  /// be used to encrypt the data key. You cannot use an asymmetric KMS key to
  /// encrypt data keys. To get the type of your KMS key, use the
  /// <a>DescribeKey</a> operation.
  ///
  /// You must also specify the length of the data key. Use either the
  /// <code>KeySpec</code> or <code>NumberOfBytes</code> parameters (but not
  /// both). For 128-bit and 256-bit data keys, use the <code>KeySpec</code>
  /// parameter.
  ///
  /// To generate a 128-bit SM4 data key (China Regions only), specify a
  /// <code>KeySpec</code> value of <code>AES_128</code> or a
  /// <code>NumberOfBytes</code> value of <code>16</code>. The symmetric
  /// encryption key used in China Regions to encrypt your data key is an SM4
  /// encryption key.
  ///
  /// To get only an encrypted copy of the data key, use
  /// <a>GenerateDataKeyWithoutPlaintext</a>. To generate an asymmetric data key
  /// pair, use the <a>GenerateDataKeyPair</a> or
  /// <a>GenerateDataKeyPairWithoutPlaintext</a> operation. To get a
  /// cryptographically secure random byte string, use <a>GenerateRandom</a>.
  ///
  /// You can use an optional encryption context to add additional security to
  /// the encryption operation. If you specify an
  /// <code>EncryptionContext</code>, you must specify the same encryption
  /// context (a case-sensitive exact match) when decrypting the encrypted data
  /// key. Otherwise, the request to decrypt fails with an
  /// <code>InvalidCiphertextException</code>. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/encrypt_context.html">Encryption
  /// Context</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// <code>GenerateDataKey</code> also supports <a
  /// href="https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/nitro-enclave.html">Amazon
  /// Web Services Nitro Enclaves</a>, which provide an isolated compute
  /// environment in Amazon EC2. To call <code>GenerateDataKey</code> for an
  /// Amazon Web Services Nitro enclave or NitroTPM, use the <a
  /// href="https://docs.aws.amazon.com/enclaves/latest/user/developing-applications.html#sdk">Amazon
  /// Web Services Nitro Enclaves SDK</a> or any Amazon Web Services SDK. Use
  /// the <code>Recipient</code> parameter to provide the attestation document
  /// for the attested environment. <code>GenerateDataKey</code> returns a copy
  /// of the data key encrypted under the specified KMS key, as usual. But
  /// instead of a plaintext copy of the data key, the response includes a copy
  /// of the data key encrypted under the public key from the attestation
  /// document (<code>CiphertextForRecipient</code>). For information about the
  /// interaction between KMS and Amazon Web Services Nitro Enclaves or Amazon
  /// Web Services NitroTPM, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/cryptographic-attestation.html">Cryptographic
  /// attestation support in KMS</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>How to use your data key</b>
  ///
  /// We recommend that you use the following pattern to encrypt data locally in
  /// your application. You can write your own code or use a client-side
  /// encryption library, such as the <a
  /// href="https://docs.aws.amazon.com/encryption-sdk/latest/developer-guide/">Amazon
  /// Web Services Encryption SDK</a>, the <a
  /// href="https://docs.aws.amazon.com/dynamodb-encryption-client/latest/devguide/">Amazon
  /// DynamoDB Encryption Client</a>, or <a
  /// href="https://docs.aws.amazon.com/AmazonS3/latest/dev/UsingClientSideEncryption.html">Amazon
  /// S3 client-side encryption</a> to do these tasks for you.
  ///
  /// To encrypt data outside of KMS:
  /// <ol>
  /// <li>
  /// Use the <code>GenerateDataKey</code> operation to get a data key.
  /// </li>
  /// <li>
  /// Use the plaintext data key (in the <code>Plaintext</code> field of the
  /// response) to encrypt your data outside of KMS. Then erase the plaintext
  /// data key from memory.
  /// </li>
  /// <li>
  /// Store the encrypted data key (in the <code>CiphertextBlob</code> field of
  /// the response) with the encrypted data.
  /// </li> </ol>
  /// To decrypt data outside of KMS:
  /// <ol>
  /// <li>
  /// Use the <a>Decrypt</a> operation to decrypt the encrypted data key. The
  /// operation returns a plaintext copy of the data key.
  /// </li>
  /// <li>
  /// Use the plaintext data key to decrypt data outside of KMS, then erase the
  /// plaintext data key from memory.
  /// </li> </ol>
  /// <b>Cross-account use</b>: Yes. To perform this operation with a KMS key in
  /// a different Amazon Web Services account, specify the key ARN or alias ARN
  /// in the value of the <code>KeyId</code> parameter.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:GenerateDataKey</a>
  /// (key policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>Decrypt</a>
  /// </li>
  /// <li>
  /// <a>Encrypt</a>
  /// </li>
  /// <li>
  /// <a>GenerateDataKeyPair</a>
  /// </li>
  /// <li>
  /// <a>GenerateDataKeyPairWithoutPlaintext</a>
  /// </li>
  /// <li>
  /// <a>GenerateDataKeyWithoutPlaintext</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [DisabledException].
  /// May throw [DryRunOperationException].
  /// May throw [InvalidGrantTokenException].
  /// May throw [InvalidKeyUsageException].
  /// May throw [KeyUnavailableException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [keyId] :
  /// Specifies the symmetric encryption KMS key that encrypts the data key. You
  /// cannot specify an asymmetric KMS key or a KMS key in a custom key store.
  /// To get the type and origin of your KMS key, use the <a>DescribeKey</a>
  /// operation.
  ///
  /// To specify a KMS key, use its key ID, key ARN, alias name, or alias ARN.
  /// When using an alias name, prefix it with <code>"alias/"</code>. To specify
  /// a KMS key in a different Amazon Web Services account, you must use the key
  /// ARN or alias ARN.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Alias name: <code>alias/ExampleAlias</code>
  /// </li>
  /// <li>
  /// Alias ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:alias/ExampleAlias</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>. To get the alias name and alias ARN, use
  /// <a>ListAliases</a>.
  ///
  /// Parameter [dryRun] :
  /// Checks if your request will succeed. <code>DryRun</code> is an optional
  /// parameter.
  ///
  /// To learn more about how to use this parameter, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/testing-permissions.html">Testing
  /// your permissions</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [encryptionContext] :
  /// Specifies the encryption context that will be used when encrypting the
  /// data key.
  /// <important>
  /// Do not include confidential or sensitive information in this field. This
  /// field may be displayed in plaintext in CloudTrail logs and other output.
  /// </important>
  /// An <i>encryption context</i> is a collection of non-secret key-value pairs
  /// that represent additional authenticated data. When you use an encryption
  /// context to encrypt data, you must specify the same (an exact
  /// case-sensitive match) encryption context to decrypt the data. An
  /// encryption context is supported only on operations with symmetric
  /// encryption KMS keys. On operations with symmetric encryption KMS keys, an
  /// encryption context is optional, but it is strongly recommended.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/encrypt_context.html">Encryption
  /// context</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [grantTokens] :
  /// A list of grant tokens.
  ///
  /// Use a grant token when your permission to call this operation comes from a
  /// new grant that has not yet achieved <i>eventual consistency</i>. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#grant_token">Grant
  /// token</a> and <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/using-grant-token.html">Using
  /// a grant token</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [keySpec] :
  /// Specifies the length of the data key. Use <code>AES_128</code> to generate
  /// a 128-bit symmetric key, or <code>AES_256</code> to generate a 256-bit
  /// symmetric key.
  ///
  /// You must specify either the <code>KeySpec</code> or the
  /// <code>NumberOfBytes</code> parameter (but not both) in every
  /// <code>GenerateDataKey</code> request.
  ///
  /// Parameter [numberOfBytes] :
  /// Specifies the length of the data key in bytes. For example, use the value
  /// 64 to generate a 512-bit data key (64 bytes is 512 bits). For 128-bit
  /// (16-byte) and 256-bit (32-byte) data keys, use the <code>KeySpec</code>
  /// parameter.
  ///
  /// You must specify either the <code>KeySpec</code> or the
  /// <code>NumberOfBytes</code> parameter (but not both) in every
  /// <code>GenerateDataKey</code> request.
  ///
  /// Parameter [recipient] :
  /// A signed <a
  /// href="https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/nitro-enclave-how.html#term-attestdoc">attestation
  /// document</a> from an Amazon Web Services Nitro enclave or NitroTPM, and
  /// the encryption algorithm to use with the public key in the attestation
  /// document. The only valid encryption algorithm is
  /// <code>RSAES_OAEP_SHA_256</code>.
  ///
  /// This parameter supports the <a
  /// href="https://docs.aws.amazon.com/enclaves/latest/user/developing-applications.html#sdk">Amazon
  /// Web Services Nitro Enclaves SDK</a> or any Amazon Web Services SDK for
  /// Amazon Web Services Nitro Enclaves. It supports any Amazon Web Services
  /// SDK for Amazon Web Services NitroTPM.
  ///
  /// When you use this parameter, instead of returning the plaintext data key,
  /// KMS encrypts the plaintext data key under the public key in the
  /// attestation document, and returns the resulting ciphertext in the
  /// <code>CiphertextForRecipient</code> field in the response. This ciphertext
  /// can be decrypted only with the private key in the enclave. The
  /// <code>CiphertextBlob</code> field in the response contains a copy of the
  /// data key encrypted under the KMS key specified by the <code>KeyId</code>
  /// parameter. The <code>Plaintext</code> field in the response is null or
  /// empty.
  ///
  /// For information about the interaction between KMS and Amazon Web Services
  /// Nitro Enclaves or Amazon Web Services NitroTPM, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/cryptographic-attestation.html">Cryptographic
  /// attestation support in KMS</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  Future<GenerateDataKeyResponse> generateDataKey({
    required String keyId,
    bool? dryRun,
    Map<String, String>? encryptionContext,
    List<String>? grantTokens,
    DataKeySpec? keySpec,
    int? numberOfBytes,
    RecipientInfo? recipient,
  }) async {
    _s.validateNumRange(
      'numberOfBytes',
      numberOfBytes,
      1,
      1024,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.GenerateDataKey'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        if (dryRun != null) 'DryRun': dryRun,
        if (encryptionContext != null) 'EncryptionContext': encryptionContext,
        if (grantTokens != null) 'GrantTokens': grantTokens,
        if (keySpec != null) 'KeySpec': keySpec.value,
        if (numberOfBytes != null) 'NumberOfBytes': numberOfBytes,
        if (recipient != null) 'Recipient': recipient,
      },
    );

    return GenerateDataKeyResponse.fromJson(jsonResponse.body);
  }

  /// Returns a unique asymmetric data key pair for use outside of KMS. This
  /// operation returns a plaintext public key, a plaintext private key, and a
  /// copy of the private key that is encrypted under the symmetric encryption
  /// KMS key you specify. You can use the data key pair to perform asymmetric
  /// cryptography and implement digital signatures outside of KMS. The bytes in
  /// the keys are random; they are not related to the caller or to the KMS key
  /// that is used to encrypt the private key.
  ///
  /// You can use the public key that <code>GenerateDataKeyPair</code> returns
  /// to encrypt data or verify a signature outside of KMS. Then, store the
  /// encrypted private key with the data. When you are ready to decrypt data or
  /// sign a message, you can use the <a>Decrypt</a> operation to decrypt the
  /// encrypted private key.
  ///
  /// To generate a data key pair, you must specify a symmetric encryption KMS
  /// key to encrypt the private key in a data key pair. You cannot use an
  /// asymmetric KMS key or a KMS key in a custom key store. To get the type and
  /// origin of your KMS key, use the <a>DescribeKey</a> operation.
  ///
  /// Use the <code>KeyPairSpec</code> parameter to choose an RSA or Elliptic
  /// Curve (ECC) data key pair. In China Regions, you can also choose an SM2
  /// data key pair. KMS recommends that you use ECC key pairs for signing, and
  /// use RSA and SM2 key pairs for either encryption or signing, but not both.
  /// However, KMS cannot enforce any restrictions on the use of data key pairs
  /// outside of KMS.
  ///
  /// If you are using the data key pair to encrypt data, or for any operation
  /// where you don't immediately need a private key, consider using the
  /// <a>GenerateDataKeyPairWithoutPlaintext</a> operation.
  /// <code>GenerateDataKeyPairWithoutPlaintext</code> returns a plaintext
  /// public key and an encrypted private key, but omits the plaintext private
  /// key that you need only to decrypt ciphertext or sign a message. Later,
  /// when you need to decrypt the data or sign a message, use the
  /// <a>Decrypt</a> operation to decrypt the encrypted private key in the data
  /// key pair.
  ///
  /// <code>GenerateDataKeyPair</code> returns a unique data key pair for each
  /// request. The bytes in the keys are random; they are not related to the
  /// caller or the KMS key that is used to encrypt the private key. The public
  /// key is a DER-encoded X.509 SubjectPublicKeyInfo, as specified in <a
  /// href="https://tools.ietf.org/html/rfc5280">RFC 5280</a>. The private key
  /// is a DER-encoded PKCS8 PrivateKeyInfo, as specified in <a
  /// href="https://tools.ietf.org/html/rfc5958">RFC 5958</a>.
  ///
  /// <code>GenerateDataKeyPair</code> also supports <a
  /// href="https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/nitro-enclave.html">Amazon
  /// Web Services Nitro Enclaves</a>, which provide an isolated compute
  /// environment in Amazon EC2. To call <code>GenerateDataKeyPair</code> for an
  /// Amazon Web Services Nitro enclave or NitroTPM, use the <a
  /// href="https://docs.aws.amazon.com/enclaves/latest/user/developing-applications.html#sdk">Amazon
  /// Web Services Nitro Enclaves SDK</a> or any Amazon Web Services SDK. Use
  /// the <code>Recipient</code> parameter to provide the attestation document
  /// for the attested environment. <code>GenerateDataKeyPair</code> returns the
  /// public data key and a copy of the private data key encrypted under the
  /// specified KMS key, as usual. But instead of a plaintext copy of the
  /// private data key (<code>PrivateKeyPlaintext</code>), the response includes
  /// a copy of the private data key encrypted under the public key from the
  /// attestation document (<code>CiphertextForRecipient</code>). For
  /// information about the interaction between KMS and Amazon Web Services
  /// Nitro Enclaves or Amazon Web Services NitroTPM, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/cryptographic-attestation.html">Cryptographic
  /// attestation support in KMS</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// You can use an optional encryption context to add additional security to
  /// the encryption operation. If you specify an
  /// <code>EncryptionContext</code>, you must specify the same encryption
  /// context (a case-sensitive exact match) when decrypting the encrypted data
  /// key. Otherwise, the request to decrypt fails with an
  /// <code>InvalidCiphertextException</code>. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/encrypt_context.html">Encryption
  /// Context</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: Yes. To perform this operation with a KMS key in
  /// a different Amazon Web Services account, specify the key ARN or alias ARN
  /// in the value of the <code>KeyId</code> parameter.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:GenerateDataKeyPair</a>
  /// (key policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>Decrypt</a>
  /// </li>
  /// <li>
  /// <a>Encrypt</a>
  /// </li>
  /// <li>
  /// <a>GenerateDataKey</a>
  /// </li>
  /// <li>
  /// <a>GenerateDataKeyPairWithoutPlaintext</a>
  /// </li>
  /// <li>
  /// <a>GenerateDataKeyWithoutPlaintext</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [DisabledException].
  /// May throw [DryRunOperationException].
  /// May throw [InvalidGrantTokenException].
  /// May throw [InvalidKeyUsageException].
  /// May throw [KeyUnavailableException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  /// May throw [UnsupportedOperationException].
  ///
  /// Parameter [keyId] :
  /// Specifies the symmetric encryption KMS key that encrypts the private key
  /// in the data key pair. You cannot specify an asymmetric KMS key or a KMS
  /// key in a custom key store. To get the type and origin of your KMS key, use
  /// the <a>DescribeKey</a> operation.
  ///
  /// To specify a KMS key, use its key ID, key ARN, alias name, or alias ARN.
  /// When using an alias name, prefix it with <code>"alias/"</code>. To specify
  /// a KMS key in a different Amazon Web Services account, you must use the key
  /// ARN or alias ARN.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Alias name: <code>alias/ExampleAlias</code>
  /// </li>
  /// <li>
  /// Alias ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:alias/ExampleAlias</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>. To get the alias name and alias ARN, use
  /// <a>ListAliases</a>.
  ///
  /// Parameter [keyPairSpec] :
  /// Determines the type of data key pair that is generated.
  ///
  /// The KMS rule that restricts the use of asymmetric RSA and SM2 KMS keys to
  /// encrypt and decrypt or to sign and verify (but not both), the rule that
  /// permits you to use ECC KMS keys only to sign and verify, and the rule that
  /// permits you to use ML-DSA key pairs to sign and verify only are not
  /// effective on data key pairs, which are used outside of KMS. The SM2 key
  /// spec is only available in China Regions.
  ///
  /// Parameter [dryRun] :
  /// Checks if your request will succeed. <code>DryRun</code> is an optional
  /// parameter.
  ///
  /// To learn more about how to use this parameter, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/testing-permissions.html">Testing
  /// your permissions</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [encryptionContext] :
  /// Specifies the encryption context that will be used when encrypting the
  /// private key in the data key pair.
  /// <important>
  /// Do not include confidential or sensitive information in this field. This
  /// field may be displayed in plaintext in CloudTrail logs and other output.
  /// </important>
  /// An <i>encryption context</i> is a collection of non-secret key-value pairs
  /// that represent additional authenticated data. When you use an encryption
  /// context to encrypt data, you must specify the same (an exact
  /// case-sensitive match) encryption context to decrypt the data. An
  /// encryption context is supported only on operations with symmetric
  /// encryption KMS keys. On operations with symmetric encryption KMS keys, an
  /// encryption context is optional, but it is strongly recommended.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/encrypt_context.html">Encryption
  /// context</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [grantTokens] :
  /// A list of grant tokens.
  ///
  /// Use a grant token when your permission to call this operation comes from a
  /// new grant that has not yet achieved <i>eventual consistency</i>. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#grant_token">Grant
  /// token</a> and <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/using-grant-token.html">Using
  /// a grant token</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [recipient] :
  /// A signed <a
  /// href="https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/nitro-enclave-how.html#term-attestdoc">attestation
  /// document</a> from an Amazon Web Services Nitro enclave or NitroTPM, and
  /// the encryption algorithm to use with the public key in the attestation
  /// document. The only valid encryption algorithm is
  /// <code>RSAES_OAEP_SHA_256</code>.
  ///
  /// This parameter only supports attestation documents for Amazon Web Services
  /// Nitro Enclaves or Amazon Web Services NitroTPM. To call
  /// GenerateDataKeyPair generate an attestation document use either <a
  /// href="https://docs.aws.amazon.com/enclaves/latest/user/developing-applications.html#sdk">Amazon
  /// Web Services Nitro Enclaves SDK</a> for an Amazon Web Services Nitro
  /// Enclaves or <a
  /// href="https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/attestation-get-doc.html">Amazon
  /// Web Services NitroTPM tools</a> for Amazon Web Services NitroTPM. Then use
  /// the Recipient parameter from any Amazon Web Services SDK to provide the
  /// attestation document for the attested environment.
  ///
  /// When you use this parameter, instead of returning a plaintext copy of the
  /// private data key, KMS encrypts the plaintext private data key under the
  /// public key in the attestation document, and returns the resulting
  /// ciphertext in the <code>CiphertextForRecipient</code> field in the
  /// response. This ciphertext can be decrypted only with the private key in
  /// the attested environment. The <code>CiphertextBlob</code> field in the
  /// response contains a copy of the private data key encrypted under the KMS
  /// key specified by the <code>KeyId</code> parameter. The
  /// <code>PrivateKeyPlaintext</code> field in the response is null or empty.
  ///
  /// For information about the interaction between KMS and Amazon Web Services
  /// Nitro Enclaves or Amazon Web Services NitroTPM, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/cryptographic-attestation.html">Cryptographic
  /// attestation support in KMS</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  Future<GenerateDataKeyPairResponse> generateDataKeyPair({
    required String keyId,
    required DataKeyPairSpec keyPairSpec,
    bool? dryRun,
    Map<String, String>? encryptionContext,
    List<String>? grantTokens,
    RecipientInfo? recipient,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.GenerateDataKeyPair'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        'KeyPairSpec': keyPairSpec.value,
        if (dryRun != null) 'DryRun': dryRun,
        if (encryptionContext != null) 'EncryptionContext': encryptionContext,
        if (grantTokens != null) 'GrantTokens': grantTokens,
        if (recipient != null) 'Recipient': recipient,
      },
    );

    return GenerateDataKeyPairResponse.fromJson(jsonResponse.body);
  }

  /// Returns a unique asymmetric data key pair for use outside of KMS. This
  /// operation returns a plaintext public key and a copy of the private key
  /// that is encrypted under the symmetric encryption KMS key you specify.
  /// Unlike <a>GenerateDataKeyPair</a>, this operation does not return a
  /// plaintext private key. The bytes in the keys are random; they are not
  /// related to the caller or to the KMS key that is used to encrypt the
  /// private key.
  ///
  /// You can use the public key that
  /// <code>GenerateDataKeyPairWithoutPlaintext</code> returns to encrypt data
  /// or verify a signature outside of KMS. Then, store the encrypted private
  /// key with the data. When you are ready to decrypt data or sign a message,
  /// you can use the <a>Decrypt</a> operation to decrypt the encrypted private
  /// key.
  ///
  /// To generate a data key pair, you must specify a symmetric encryption KMS
  /// key to encrypt the private key in a data key pair. You cannot use an
  /// asymmetric KMS key or a KMS key in a custom key store. To get the type and
  /// origin of your KMS key, use the <a>DescribeKey</a> operation.
  ///
  /// Use the <code>KeyPairSpec</code> parameter to choose an RSA or Elliptic
  /// Curve (ECC) data key pair. In China Regions, you can also choose an SM2
  /// data key pair. KMS recommends that you use ECC key pairs for signing, and
  /// use RSA and SM2 key pairs for either encryption or signing, but not both.
  /// However, KMS cannot enforce any restrictions on the use of data key pairs
  /// outside of KMS.
  ///
  /// <code>GenerateDataKeyPairWithoutPlaintext</code> returns a unique data key
  /// pair for each request. The bytes in the key are not related to the caller
  /// or KMS key that is used to encrypt the private key. The public key is a
  /// DER-encoded X.509 SubjectPublicKeyInfo, as specified in <a
  /// href="https://tools.ietf.org/html/rfc5280">RFC 5280</a>.
  ///
  /// You can use an optional encryption context to add additional security to
  /// the encryption operation. If you specify an
  /// <code>EncryptionContext</code>, you must specify the same encryption
  /// context (a case-sensitive exact match) when decrypting the encrypted data
  /// key. Otherwise, the request to decrypt fails with an
  /// <code>InvalidCiphertextException</code>. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/encrypt_context.html">Encryption
  /// Context</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: Yes. To perform this operation with a KMS key in
  /// a different Amazon Web Services account, specify the key ARN or alias ARN
  /// in the value of the <code>KeyId</code> parameter.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:GenerateDataKeyPairWithoutPlaintext</a>
  /// (key policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>Decrypt</a>
  /// </li>
  /// <li>
  /// <a>Encrypt</a>
  /// </li>
  /// <li>
  /// <a>GenerateDataKey</a>
  /// </li>
  /// <li>
  /// <a>GenerateDataKeyPair</a>
  /// </li>
  /// <li>
  /// <a>GenerateDataKeyWithoutPlaintext</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [DisabledException].
  /// May throw [DryRunOperationException].
  /// May throw [InvalidGrantTokenException].
  /// May throw [InvalidKeyUsageException].
  /// May throw [KeyUnavailableException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  /// May throw [UnsupportedOperationException].
  ///
  /// Parameter [keyId] :
  /// Specifies the symmetric encryption KMS key that encrypts the private key
  /// in the data key pair. You cannot specify an asymmetric KMS key or a KMS
  /// key in a custom key store. To get the type and origin of your KMS key, use
  /// the <a>DescribeKey</a> operation.
  ///
  /// To specify a KMS key, use its key ID, key ARN, alias name, or alias ARN.
  /// When using an alias name, prefix it with <code>"alias/"</code>. To specify
  /// a KMS key in a different Amazon Web Services account, you must use the key
  /// ARN or alias ARN.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Alias name: <code>alias/ExampleAlias</code>
  /// </li>
  /// <li>
  /// Alias ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:alias/ExampleAlias</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>. To get the alias name and alias ARN, use
  /// <a>ListAliases</a>.
  ///
  /// Parameter [keyPairSpec] :
  /// Determines the type of data key pair that is generated.
  ///
  /// The KMS rule that restricts the use of asymmetric RSA and SM2 KMS keys to
  /// encrypt and decrypt or to sign and verify (but not both), the rule that
  /// permits you to use ECC KMS keys only to sign and verify, and the rule that
  /// permits you to use ML-DSA key pairs to sign and verify only are not
  /// effective on data key pairs, which are used outside of KMS. The SM2 key
  /// spec is only available in China Regions.
  ///
  /// Parameter [dryRun] :
  /// Checks if your request will succeed. <code>DryRun</code> is an optional
  /// parameter.
  ///
  /// To learn more about how to use this parameter, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/testing-permissions.html">Testing
  /// your permissions</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [encryptionContext] :
  /// Specifies the encryption context that will be used when encrypting the
  /// private key in the data key pair.
  /// <important>
  /// Do not include confidential or sensitive information in this field. This
  /// field may be displayed in plaintext in CloudTrail logs and other output.
  /// </important>
  /// An <i>encryption context</i> is a collection of non-secret key-value pairs
  /// that represent additional authenticated data. When you use an encryption
  /// context to encrypt data, you must specify the same (an exact
  /// case-sensitive match) encryption context to decrypt the data. An
  /// encryption context is supported only on operations with symmetric
  /// encryption KMS keys. On operations with symmetric encryption KMS keys, an
  /// encryption context is optional, but it is strongly recommended.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/encrypt_context.html">Encryption
  /// context</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [grantTokens] :
  /// A list of grant tokens.
  ///
  /// Use a grant token when your permission to call this operation comes from a
  /// new grant that has not yet achieved <i>eventual consistency</i>. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#grant_token">Grant
  /// token</a> and <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/using-grant-token.html">Using
  /// a grant token</a> in the <i>Key Management Service Developer Guide</i>.
  Future<GenerateDataKeyPairWithoutPlaintextResponse>
      generateDataKeyPairWithoutPlaintext({
    required String keyId,
    required DataKeyPairSpec keyPairSpec,
    bool? dryRun,
    Map<String, String>? encryptionContext,
    List<String>? grantTokens,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.GenerateDataKeyPairWithoutPlaintext'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        'KeyPairSpec': keyPairSpec.value,
        if (dryRun != null) 'DryRun': dryRun,
        if (encryptionContext != null) 'EncryptionContext': encryptionContext,
        if (grantTokens != null) 'GrantTokens': grantTokens,
      },
    );

    return GenerateDataKeyPairWithoutPlaintextResponse.fromJson(
        jsonResponse.body);
  }

  /// Returns a unique symmetric data key for use outside of KMS. This operation
  /// returns a data key that is encrypted under a symmetric encryption KMS key
  /// that you specify. The bytes in the key are random; they are not related to
  /// the caller or to the KMS key.
  ///
  /// <code>GenerateDataKeyWithoutPlaintext</code> is identical to the
  /// <a>GenerateDataKey</a> operation except that it does not return a
  /// plaintext copy of the data key.
  ///
  /// This operation is useful for systems that need to encrypt data at some
  /// point, but not immediately. When you need to encrypt the data, you call
  /// the <a>Decrypt</a> operation on the encrypted copy of the key.
  ///
  /// It's also useful in distributed systems with different levels of trust.
  /// For example, you might store encrypted data in containers. One component
  /// of your system creates new containers and stores an encrypted data key
  /// with each container. Then, a different component puts the data into the
  /// containers. That component first decrypts the data key, uses the plaintext
  /// data key to encrypt data, puts the encrypted data into the container, and
  /// then destroys the plaintext data key. In this system, the component that
  /// creates the containers never sees the plaintext data key.
  ///
  /// To request an asymmetric data key pair, use the <a>GenerateDataKeyPair</a>
  /// or <a>GenerateDataKeyPairWithoutPlaintext</a> operations.
  ///
  /// To generate a data key, you must specify the symmetric encryption KMS key
  /// that is used to encrypt the data key. You cannot use an asymmetric KMS key
  /// or a key in a custom key store to generate a data key. To get the type of
  /// your KMS key, use the <a>DescribeKey</a> operation.
  ///
  /// You must also specify the length of the data key. Use either the
  /// <code>KeySpec</code> or <code>NumberOfBytes</code> parameters (but not
  /// both). For 128-bit and 256-bit data keys, use the <code>KeySpec</code>
  /// parameter.
  ///
  /// To generate an SM4 data key (China Regions only), specify a
  /// <code>KeySpec</code> value of <code>AES_128</code> or
  /// <code>NumberOfBytes</code> value of <code>16</code>. The symmetric
  /// encryption key used in China Regions to encrypt your data key is an SM4
  /// encryption key.
  ///
  /// If the operation succeeds, you will find the encrypted copy of the data
  /// key in the <code>CiphertextBlob</code> field.
  ///
  /// You can use an optional encryption context to add additional security to
  /// the encryption operation. If you specify an
  /// <code>EncryptionContext</code>, you must specify the same encryption
  /// context (a case-sensitive exact match) when decrypting the encrypted data
  /// key. Otherwise, the request to decrypt fails with an
  /// <code>InvalidCiphertextException</code>. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/encrypt_context.html">Encryption
  /// Context</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: Yes. To perform this operation with a KMS key in
  /// a different Amazon Web Services account, specify the key ARN or alias ARN
  /// in the value of the <code>KeyId</code> parameter.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:GenerateDataKeyWithoutPlaintext</a>
  /// (key policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>Decrypt</a>
  /// </li>
  /// <li>
  /// <a>Encrypt</a>
  /// </li>
  /// <li>
  /// <a>GenerateDataKey</a>
  /// </li>
  /// <li>
  /// <a>GenerateDataKeyPair</a>
  /// </li>
  /// <li>
  /// <a>GenerateDataKeyPairWithoutPlaintext</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [DisabledException].
  /// May throw [DryRunOperationException].
  /// May throw [InvalidGrantTokenException].
  /// May throw [InvalidKeyUsageException].
  /// May throw [KeyUnavailableException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [keyId] :
  /// Specifies the symmetric encryption KMS key that encrypts the data key. You
  /// cannot specify an asymmetric KMS key or a KMS key in a custom key store.
  /// To get the type and origin of your KMS key, use the <a>DescribeKey</a>
  /// operation.
  ///
  /// To specify a KMS key, use its key ID, key ARN, alias name, or alias ARN.
  /// When using an alias name, prefix it with <code>"alias/"</code>. To specify
  /// a KMS key in a different Amazon Web Services account, you must use the key
  /// ARN or alias ARN.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Alias name: <code>alias/ExampleAlias</code>
  /// </li>
  /// <li>
  /// Alias ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:alias/ExampleAlias</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>. To get the alias name and alias ARN, use
  /// <a>ListAliases</a>.
  ///
  /// Parameter [dryRun] :
  /// Checks if your request will succeed. <code>DryRun</code> is an optional
  /// parameter.
  ///
  /// To learn more about how to use this parameter, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/testing-permissions.html">Testing
  /// your permissions</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [encryptionContext] :
  /// Specifies the encryption context that will be used when encrypting the
  /// data key.
  /// <important>
  /// Do not include confidential or sensitive information in this field. This
  /// field may be displayed in plaintext in CloudTrail logs and other output.
  /// </important>
  /// An <i>encryption context</i> is a collection of non-secret key-value pairs
  /// that represent additional authenticated data. When you use an encryption
  /// context to encrypt data, you must specify the same (an exact
  /// case-sensitive match) encryption context to decrypt the data. An
  /// encryption context is supported only on operations with symmetric
  /// encryption KMS keys. On operations with symmetric encryption KMS keys, an
  /// encryption context is optional, but it is strongly recommended.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/encrypt_context.html">Encryption
  /// context</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [grantTokens] :
  /// A list of grant tokens.
  ///
  /// Use a grant token when your permission to call this operation comes from a
  /// new grant that has not yet achieved <i>eventual consistency</i>. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#grant_token">Grant
  /// token</a> and <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/using-grant-token.html">Using
  /// a grant token</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [keySpec] :
  /// The length of the data key. Use <code>AES_128</code> to generate a 128-bit
  /// symmetric key, or <code>AES_256</code> to generate a 256-bit symmetric
  /// key.
  ///
  /// Parameter [numberOfBytes] :
  /// The length of the data key in bytes. For example, use the value 64 to
  /// generate a 512-bit data key (64 bytes is 512 bits). For common key lengths
  /// (128-bit and 256-bit symmetric keys), we recommend that you use the
  /// <code>KeySpec</code> field instead of this one.
  Future<GenerateDataKeyWithoutPlaintextResponse>
      generateDataKeyWithoutPlaintext({
    required String keyId,
    bool? dryRun,
    Map<String, String>? encryptionContext,
    List<String>? grantTokens,
    DataKeySpec? keySpec,
    int? numberOfBytes,
  }) async {
    _s.validateNumRange(
      'numberOfBytes',
      numberOfBytes,
      1,
      1024,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.GenerateDataKeyWithoutPlaintext'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        if (dryRun != null) 'DryRun': dryRun,
        if (encryptionContext != null) 'EncryptionContext': encryptionContext,
        if (grantTokens != null) 'GrantTokens': grantTokens,
        if (keySpec != null) 'KeySpec': keySpec.value,
        if (numberOfBytes != null) 'NumberOfBytes': numberOfBytes,
      },
    );

    return GenerateDataKeyWithoutPlaintextResponse.fromJson(jsonResponse.body);
  }

  /// Generates a hash-based message authentication code (HMAC) for a message
  /// using an HMAC KMS key and a MAC algorithm that the key supports. HMAC KMS
  /// keys and the HMAC algorithms that KMS uses conform to industry standards
  /// defined in <a href="https://datatracker.ietf.org/doc/html/rfc2104">RFC
  /// 2104</a>.
  ///
  /// You can use value that GenerateMac returns in the <a>VerifyMac</a>
  /// operation to demonstrate that the original message has not changed. Also,
  /// because a secret key is used to create the hash, you can verify that the
  /// party that generated the hash has the required secret key. You can also
  /// use the raw result to implement HMAC-based algorithms such as key
  /// derivation functions. This operation is part of KMS support for HMAC KMS
  /// keys. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/hmac.html">HMAC
  /// keys in KMS</a> in the <i> <i>Key Management Service Developer Guide</i>
  /// </i>.
  /// <note>
  /// Best practices recommend that you limit the time during which any signing
  /// mechanism, including an HMAC, is effective. This deters an attack where
  /// the actor uses a signed message to establish validity repeatedly or long
  /// after the message is superseded. HMAC tags do not include a timestamp, but
  /// you can include a timestamp in the token or message to help you detect
  /// when its time to refresh the HMAC.
  /// </note>
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: Yes. To perform this operation with a KMS key in
  /// a different Amazon Web Services account, specify the key ARN or alias ARN
  /// in the value of the <code>KeyId</code> parameter.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:GenerateMac</a>
  /// (key policy)
  ///
  /// <b>Related operations</b>: <a>VerifyMac</a>
  ///
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DisabledException].
  /// May throw [DryRunOperationException].
  /// May throw [InvalidGrantTokenException].
  /// May throw [InvalidKeyUsageException].
  /// May throw [KeyUnavailableException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [keyId] :
  /// The HMAC KMS key to use in the operation. The MAC algorithm computes the
  /// HMAC for the message and the key as described in <a
  /// href="https://datatracker.ietf.org/doc/html/rfc2104">RFC 2104</a>.
  ///
  /// To identify an HMAC KMS key, use the <a>DescribeKey</a> operation and see
  /// the <code>KeySpec</code> field in the response.
  ///
  /// Parameter [macAlgorithm] :
  /// The MAC algorithm used in the operation.
  ///
  /// The algorithm must be compatible with the HMAC KMS key that you specify.
  /// To find the MAC algorithms that your HMAC KMS key supports, use the
  /// <a>DescribeKey</a> operation and see the <code>MacAlgorithms</code> field
  /// in the <code>DescribeKey</code> response.
  ///
  /// Parameter [message] :
  /// The message to be hashed. Specify a message of up to 4,096 bytes.
  ///
  /// <code>GenerateMac</code> and <a>VerifyMac</a> do not provide special
  /// handling for message digests. If you generate an HMAC for a hash digest of
  /// a message, you must verify the HMAC of the same hash digest.
  ///
  /// Parameter [dryRun] :
  /// Checks if your request will succeed. <code>DryRun</code> is an optional
  /// parameter.
  ///
  /// To learn more about how to use this parameter, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/testing-permissions.html">Testing
  /// your permissions</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [grantTokens] :
  /// A list of grant tokens.
  ///
  /// Use a grant token when your permission to call this operation comes from a
  /// new grant that has not yet achieved <i>eventual consistency</i>. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#grant_token">Grant
  /// token</a> and <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/using-grant-token.html">Using
  /// a grant token</a> in the <i>Key Management Service Developer Guide</i>.
  Future<GenerateMacResponse> generateMac({
    required String keyId,
    required MacAlgorithmSpec macAlgorithm,
    required Uint8List message,
    bool? dryRun,
    List<String>? grantTokens,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.GenerateMac'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        'MacAlgorithm': macAlgorithm.value,
        'Message': base64Encode(message),
        if (dryRun != null) 'DryRun': dryRun,
        if (grantTokens != null) 'GrantTokens': grantTokens,
      },
    );

    return GenerateMacResponse.fromJson(jsonResponse.body);
  }

  /// Returns a random byte string that is cryptographically secure.
  ///
  /// You must use the <code>NumberOfBytes</code> parameter to specify the
  /// length of the random byte string. There is no default value for string
  /// length.
  ///
  /// By default, the random byte string is generated in KMS. To generate the
  /// byte string in the CloudHSM cluster associated with an CloudHSM key store,
  /// use the <code>CustomKeyStoreId</code> parameter.
  ///
  /// <code>GenerateRandom</code> also supports <a
  /// href="https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/nitro-enclave.html">Amazon
  /// Web Services Nitro Enclaves</a>, which provide an isolated compute
  /// environment in Amazon EC2. To call <code>GenerateRandom</code> for a Nitro
  /// enclave or NitroTPM, use the <a
  /// href="https://docs.aws.amazon.com/enclaves/latest/user/developing-applications.html#sdk">Amazon
  /// Web Services Nitro Enclaves SDK</a> or any Amazon Web Services SDK. Use
  /// the <code>Recipient</code> parameter to provide the attestation document
  /// for the attested environment. Instead of plaintext bytes, the response
  /// includes the plaintext bytes encrypted under the public key from the
  /// attestation document (<code>CiphertextForRecipient</code>). For
  /// information about the interaction between KMS and Amazon Web Services
  /// Nitro Enclaves or Amazon Web Services NitroTPM, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/cryptographic-attestation.html">Cryptographic
  /// attestation support in KMS</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// For more information about entropy and random number generation, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-cryptography.html#entropy-and-random-numbers">Entropy
  /// and random number generation</a> in the <i>Key Management Service
  /// Developer Guide</i>.
  ///
  /// <b>Cross-account use</b>: Not applicable. <code>GenerateRandom</code> does
  /// not use any account-specific resources, such as KMS keys.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:GenerateRandom</a>
  /// (IAM policy)
  ///
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [CustomKeyStoreInvalidStateException].
  /// May throw [CustomKeyStoreNotFoundException].
  /// May throw [DependencyTimeoutException].
  /// May throw [KMSInternalException].
  /// May throw [UnsupportedOperationException].
  ///
  /// Parameter [customKeyStoreId] :
  /// Generates the random byte string in the CloudHSM cluster that is
  /// associated with the specified CloudHSM key store. To find the ID of a
  /// custom key store, use the <a>DescribeCustomKeyStores</a> operation.
  ///
  /// External key store IDs are not valid for this parameter. If you specify
  /// the ID of an external key store, <code>GenerateRandom</code> throws an
  /// <code>UnsupportedOperationException</code>.
  ///
  /// Parameter [numberOfBytes] :
  /// The length of the random byte string. This parameter is required.
  ///
  /// Parameter [recipient] :
  /// A signed <a
  /// href="https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/nitro-enclave-how.html#term-attestdoc">attestation
  /// document</a> from an Amazon Web Services Nitro enclave or NitroTPM, and
  /// the encryption algorithm to use with the public key in the attestation
  /// document. The only valid encryption algorithm is
  /// <code>RSAES_OAEP_SHA_256</code>.
  ///
  /// This parameter supports the <a
  /// href="https://docs.aws.amazon.com/enclaves/latest/user/developing-applications.html#sdk">Amazon
  /// Web Services Nitro Enclaves SDK</a> or any Amazon Web Services SDK for
  /// Amazon Web Services Nitro Enclaves. It supports any Amazon Web Services
  /// SDK for Amazon Web Services NitroTPM.
  ///
  /// When you use this parameter, instead of returning plaintext bytes, KMS
  /// encrypts the plaintext bytes under the public key in the attestation
  /// document, and returns the resulting ciphertext in the
  /// <code>CiphertextForRecipient</code> field in the response. This ciphertext
  /// can be decrypted only with the private key in the attested environment.
  /// The <code>Plaintext</code> field in the response is null or empty.
  ///
  /// For information about the interaction between KMS and Amazon Web Services
  /// Nitro Enclaves or Amazon Web Services NitroTPM, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/cryptographic-attestation.html">Cryptographic
  /// attestation support in KMS</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  Future<GenerateRandomResponse> generateRandom({
    String? customKeyStoreId,
    int? numberOfBytes,
    RecipientInfo? recipient,
  }) async {
    _s.validateNumRange(
      'numberOfBytes',
      numberOfBytes,
      1,
      1024,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.GenerateRandom'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (customKeyStoreId != null) 'CustomKeyStoreId': customKeyStoreId,
        if (numberOfBytes != null) 'NumberOfBytes': numberOfBytes,
        if (recipient != null) 'Recipient': recipient,
      },
    );

    return GenerateRandomResponse.fromJson(jsonResponse.body);
  }

  /// Returns usage information about the last successful cryptographic
  /// operation performed with a specified KMS key, including the operation
  /// type, timestamp, and associated CloudTrail event ID.
  ///
  /// The <code>TrackingStartDate</code> in the <code>GetKeyLastUsage</code>
  /// response indicates the date from which KMS began recording cryptographic
  /// activity for a given key. Use this value together with
  /// <code>KeyCreationDate</code> to understand the key's usage history:
  ///
  /// <ul>
  /// <li>
  /// If the <code>KeyLastUsage</code> response element is <i>present</i>, the
  /// key has been used for a successful cryptographic operation since the
  /// <code>TrackingStartDate</code>. The response includes the operation type,
  /// timestamp, and associated CloudTrail event ID.
  /// </li>
  /// <li>
  /// If the <code>KeyLastUsage</code> response element is <i>empty</i> and
  /// <code>KeyCreationDate</code> is on or after
  /// <code>TrackingStartDate</code>, the key has not been used for a successful
  /// cryptographic operation since it was created.
  /// </li>
  /// <li>
  /// If the <code>KeyLastUsage</code> response element is <i>empty</i> and
  /// <code>KeyCreationDate</code> is before <code>TrackingStartDate</code>,
  /// there is no record of the key being used for a successful cryptographic
  /// operation since the <code>TrackingStartDate</code>. However, the key may
  /// have been used before tracking began. To determine whether the key was
  /// used before the <code>TrackingStartDate</code>, examine your past
  /// CloudTrail logs.
  /// </li>
  /// </ul>
  /// For multi-Region KMS keys, primary and replica keys track last usage
  /// independently. Each key in a multi-Region key set maintains its own usage
  /// information.
  ///
  /// The <code>ReEncrypt</code> operation uses two keys: a source key for
  /// decryption and a destination key for encryption. Usage information is
  /// recorded for both keys independently, each with the CloudTrail event ID
  /// from the respective key owner's account.
  /// <note>
  /// Do not use <code>GetKeyLastUsage</code> as the sole indicator when
  /// scheduling a key for deletion. Instead, first <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/enabling-keys.html">disable
  /// the key</a> and monitor CloudTrail for <code>DisabledException</code>
  /// entries, as there could be infrequent workflows that are dependent on the
  /// key. By looking for this exception, you can identify potential
  /// dependencies and workload failures before they occur.
  /// </note>
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a KMS
  /// key in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:GetKeyLastUsage</a>
  /// (key policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>DescribeKey</a>
  /// </li>
  /// <li>
  /// <a>DisableKey</a>
  /// </li>
  /// <li>
  /// <a>ScheduleKeyDeletion</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [InvalidArnException].
  /// May throw [KMSInternalException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [keyId] :
  /// Identifies the KMS key to get usage information for. To specify a KMS key,
  /// use its key ID or key ARN. Alias names are not supported.
  ///
  /// Specify the key ID or key ARN of the KMS key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  Future<GetKeyLastUsageResponse> getKeyLastUsage({
    required String keyId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.GetKeyLastUsage'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
      },
    );

    return GetKeyLastUsageResponse.fromJson(jsonResponse.body);
  }

  /// Gets a key policy attached to the specified KMS key.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a KMS
  /// key in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:GetKeyPolicy</a>
  /// (key policy)
  ///
  /// <b>Related operations</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/APIReference/API_PutKeyPolicy.html">PutKeyPolicy</a>
  ///
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [InvalidArnException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [keyId] :
  /// Gets the key policy for the specified KMS key.
  ///
  /// Specify the key ID or key ARN of the KMS key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  ///
  /// Parameter [policyName] :
  /// Specifies the name of the key policy. If no policy name is specified, the
  /// default value is <code>default</code>. The only valid name is
  /// <code>default</code>. To get the names of key policies, use
  /// <a>ListKeyPolicies</a>.
  Future<GetKeyPolicyResponse> getKeyPolicy({
    required String keyId,
    String? policyName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.GetKeyPolicy'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        if (policyName != null) 'PolicyName': policyName,
      },
    );

    return GetKeyPolicyResponse.fromJson(jsonResponse.body);
  }

  /// Provides detailed information about the rotation status for a KMS key,
  /// including whether <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/rotating-keys-enable-disable.html">automatic
  /// rotation of the key material</a> is enabled for the specified KMS key, the
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/rotate-keys.html#rotation-period">rotation
  /// period</a>, and the next scheduled rotation date.
  ///
  /// Automatic key rotation is supported only on symmetric encryption KMS keys.
  /// You cannot enable automatic rotation of <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html">asymmetric
  /// KMS keys</a>, <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/hmac.html">HMAC
  /// KMS keys</a>, KMS keys with <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys.html">imported
  /// key material</a>, or KMS keys in a <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html">custom
  /// key store</a>. To enable or disable automatic rotation of a set of related
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/rotate-keys.html#multi-region-rotate">multi-Region
  /// keys</a>, set the property on the primary key.
  ///
  /// You can enable (<a>EnableKeyRotation</a>) and disable automatic rotation
  /// (<a>DisableKeyRotation</a>) of the key material in customer managed KMS
  /// keys. Key material rotation of <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-key">Amazon
  /// Web Services managed KMS keys</a> is not configurable. KMS always rotates
  /// the key material in Amazon Web Services managed KMS keys every year. The
  /// key rotation status for Amazon Web Services managed KMS keys is always
  /// <code>true</code>.
  ///
  /// You can perform on-demand (<a>RotateKeyOnDemand</a>) rotation of the key
  /// material in customer managed KMS keys, regardless of whether or not
  /// automatic key rotation is enabled. You can use GetKeyRotationStatus to
  /// identify the date and time that an in progress on-demand rotation was
  /// initiated. You can use <a>ListKeyRotations</a> to view the details of
  /// completed rotations.
  /// <note>
  /// In May 2022, KMS changed the rotation schedule for Amazon Web Services
  /// managed keys from every three years to every year. For details, see
  /// <a>EnableKeyRotation</a>.
  /// </note>
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <ul>
  /// <li>
  /// Disabled: The key rotation status does not change when you disable a KMS
  /// key. However, while the KMS key is disabled, KMS does not rotate the key
  /// material. When you re-enable the KMS key, rotation resumes. If the key
  /// material in the re-enabled KMS key hasn't been rotated in one year, KMS
  /// rotates it immediately, and every year thereafter. If it's been less than
  /// a year since the key material in the re-enabled KMS key was rotated, the
  /// KMS key resumes its prior rotation schedule.
  /// </li>
  /// <li>
  /// Pending deletion: While a KMS key is pending deletion, its key rotation
  /// status is <code>false</code> and KMS does not rotate the key material. If
  /// you cancel the deletion, the original key rotation status returns to
  /// <code>true</code>.
  /// </li>
  /// </ul>
  /// <b>Cross-account use</b>: Yes. To perform this operation on a KMS key in a
  /// different Amazon Web Services account, specify the key ARN in the value of
  /// the <code>KeyId</code> parameter.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:GetKeyRotationStatus</a>
  /// (key policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>DisableKeyRotation</a>
  /// </li>
  /// <li>
  /// <a>EnableKeyRotation</a>
  /// </li>
  /// <li>
  /// <a>ListKeyRotations</a>
  /// </li>
  /// <li>
  /// <a>RotateKeyOnDemand</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [InvalidArnException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  /// May throw [UnsupportedOperationException].
  ///
  /// Parameter [keyId] :
  /// Gets the rotation status for the specified KMS key.
  ///
  /// Specify the key ID or key ARN of the KMS key. To specify a KMS key in a
  /// different Amazon Web Services account, you must use the key ARN.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  Future<GetKeyRotationStatusResponse> getKeyRotationStatus({
    required String keyId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.GetKeyRotationStatus'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
      },
    );

    return GetKeyRotationStatusResponse.fromJson(jsonResponse.body);
  }

  /// Returns the public key and an import token you need to import or reimport
  /// key material for a KMS key.
  ///
  /// By default, KMS keys are created with key material that KMS generates.
  /// This operation supports <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys.html">Importing
  /// key material</a>, an advanced feature that lets you generate and import
  /// the cryptographic key material for a KMS key.
  ///
  /// Before calling <code>GetParametersForImport</code>, use the
  /// <a>CreateKey</a> operation with an <code>Origin</code> value of
  /// <code>EXTERNAL</code> to create a KMS key with no key material. You can
  /// import key material for a symmetric encryption KMS key, HMAC KMS key,
  /// asymmetric encryption KMS key, or asymmetric signing KMS key. You can also
  /// import key material into a <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-overview.html">multi-Region
  /// key</a> of any supported type. However, you can't import key material into
  /// a KMS key in a <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html">custom
  /// key store</a>. You can also use <code>GetParametersForImport</code> to get
  /// a public key and import token to <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys-import-key-material.html#reimport-key-material">reimport
  /// the original key material</a> into a KMS key whose key material expired or
  /// was deleted.
  ///
  /// <code>GetParametersForImport</code> returns the items that you need to
  /// import your key material.
  ///
  /// <ul>
  /// <li>
  /// The public key (or "wrapping key") of an RSA key pair that KMS generates.
  ///
  /// You will use this public key to encrypt ("wrap") your key material while
  /// it's in transit to KMS.
  /// </li>
  /// <li>
  /// A import token that ensures that KMS can decrypt your key material and
  /// associate it with the correct KMS key.
  /// </li>
  /// </ul>
  /// The public key and its import token are permanently linked and must be
  /// used together. Each public key and import token set is valid for 24 hours.
  /// The expiration date and time appear in the <code>ParametersValidTo</code>
  /// field in the <code>GetParametersForImport</code> response. You cannot use
  /// an expired public key or import token in an <a>ImportKeyMaterial</a>
  /// request. If your key and token expire, send another
  /// <code>GetParametersForImport</code> request.
  ///
  /// <code>GetParametersForImport</code> requires the following information:
  ///
  /// <ul>
  /// <li>
  /// The key ID of the KMS key for which you are importing the key material.
  /// </li>
  /// <li>
  /// The key spec of the public key ("wrapping key") that you will use to
  /// encrypt your key material during import.
  /// </li>
  /// <li>
  /// The wrapping algorithm that you will use with the public key to encrypt
  /// your key material.
  /// </li>
  /// </ul>
  /// You can use the same or a different public key spec and wrapping algorithm
  /// each time you import or reimport the same key material.
  ///
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a KMS
  /// key in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:GetParametersForImport</a>
  /// (key policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>ImportKeyMaterial</a>
  /// </li>
  /// <li>
  /// <a>DeleteImportedKeyMaterial</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [InvalidArnException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  /// May throw [UnsupportedOperationException].
  ///
  /// Parameter [keyId] :
  /// The identifier of the KMS key that will be associated with the imported
  /// key material. The <code>Origin</code> of the KMS key must be
  /// <code>EXTERNAL</code>.
  ///
  /// All KMS key types are supported, including multi-Region keys. However, you
  /// cannot import key material into a KMS key in a custom key store.
  ///
  /// Specify the key ID or key ARN of the KMS key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  ///
  /// Parameter [wrappingAlgorithm] :
  /// The algorithm you will use with the RSA public key
  /// (<code>PublicKey</code>) in the response to protect your key material
  /// during import. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys-get-public-key-and-token.html#select-wrapping-algorithm">Select
  /// a wrapping algorithm</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// For RSA_AES wrapping algorithms, you encrypt your key material with an AES
  /// key that you generate, then encrypt your AES key with the RSA public key
  /// from KMS. For RSAES wrapping algorithms, you encrypt your key material
  /// directly with the RSA public key from KMS.
  ///
  /// The wrapping algorithms that you can use depend on the type of key
  /// material that you are importing. To import an RSA private key, you must
  /// use an RSA_AES wrapping algorithm.
  ///
  /// <ul>
  /// <li>
  /// <b>RSA_AES_KEY_WRAP_SHA_256</b> — Supported for wrapping RSA and ECC key
  /// material.
  /// </li>
  /// <li>
  /// <b>RSA_AES_KEY_WRAP_SHA_1</b> — Supported for wrapping RSA and ECC key
  /// material.
  /// </li>
  /// <li>
  /// <b>RSAES_OAEP_SHA_256</b> — Supported for all types of key material,
  /// except RSA key material (private key).
  ///
  /// You cannot use the RSAES_OAEP_SHA_256 wrapping algorithm with the RSA_2048
  /// wrapping key spec to wrap ECC_NIST_P521 key material.
  /// </li>
  /// <li>
  /// <b>RSAES_OAEP_SHA_1</b> — Supported for all types of key material, except
  /// RSA key material (private key).
  ///
  /// You cannot use the RSAES_OAEP_SHA_1 wrapping algorithm with the RSA_2048
  /// wrapping key spec to wrap ECC_NIST_P521 key material.
  /// </li>
  /// <li>
  /// <b>RSAES_PKCS1_V1_5</b> (Deprecated) — As of October 10, 2023, KMS does
  /// not support the RSAES_PKCS1_V1_5 wrapping algorithm.
  /// </li>
  /// </ul>
  ///
  /// Parameter [wrappingKeySpec] :
  /// The type of RSA public key to return in the response. You will use this
  /// wrapping key with the specified wrapping algorithm to protect your key
  /// material during import.
  ///
  /// Use the longest RSA wrapping key that is practical.
  ///
  /// You cannot use an RSA_2048 public key to directly wrap an ECC_NIST_P521
  /// private key. Instead, use an RSA_AES wrapping algorithm or choose a longer
  /// RSA public key.
  Future<GetParametersForImportResponse> getParametersForImport({
    required String keyId,
    required AlgorithmSpec wrappingAlgorithm,
    required WrappingKeySpec wrappingKeySpec,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.GetParametersForImport'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        'WrappingAlgorithm': wrappingAlgorithm.value,
        'WrappingKeySpec': wrappingKeySpec.value,
      },
    );

    return GetParametersForImportResponse.fromJson(jsonResponse.body);
  }

  /// Returns the public key of an asymmetric KMS key. Unlike the private key of
  /// a asymmetric KMS key, which never leaves KMS unencrypted, callers with
  /// <code>kms:GetPublicKey</code> permission can download the public key of an
  /// asymmetric KMS key. You can share the public key to allow others to
  /// encrypt messages and verify signatures outside of KMS. For information
  /// about asymmetric KMS keys, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html">Asymmetric
  /// KMS keys</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// You do not need to download the public key. Instead, you can use the
  /// public key within KMS by calling the <a>Encrypt</a>, <a>ReEncrypt</a>, or
  /// <a>Verify</a> operations with the identifier of an asymmetric KMS key.
  /// When you use the public key within KMS, you benefit from the
  /// authentication, authorization, and logging that are part of every KMS
  /// operation. You also reduce of risk of encrypting data that cannot be
  /// decrypted. These features are not effective outside of KMS.
  ///
  /// To help you use the public key safely outside of KMS,
  /// <code>GetPublicKey</code> returns important information about the public
  /// key in the response, including:
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/APIReference/API_GetPublicKey.html#KMS-GetPublicKey-response-KeySpec">KeySpec</a>:
  /// The type of key material in the public key, such as <code>RSA_4096</code>
  /// or <code>ECC_NIST_P521</code>.
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/APIReference/API_GetPublicKey.html#KMS-GetPublicKey-response-KeyUsage">KeyUsage</a>:
  /// Whether the key is used for encryption, signing, or deriving a shared
  /// secret.
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/APIReference/API_GetPublicKey.html#KMS-GetPublicKey-response-EncryptionAlgorithms">EncryptionAlgorithms</a>,
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/APIReference/API_GetPublicKey.html#KMS-GetPublicKey-response-KeyAgreementAlgorithms">KeyAgreementAlgorithms</a>,
  /// or <a
  /// href="https://docs.aws.amazon.com/kms/latest/APIReference/API_GetPublicKey.html#KMS-GetPublicKey-response-SigningAlgorithms">SigningAlgorithms</a>:
  /// A list of the encryption algorithms, key agreement algorithms, or signing
  /// algorithms for the key.
  /// </li>
  /// </ul>
  /// Although KMS cannot enforce these restrictions on external operations, it
  /// is crucial that you use this information to prevent the public key from
  /// being used improperly. For example, you can prevent a public signing key
  /// from being used encrypt data, or prevent a public key from being used with
  /// an encryption algorithm that is not supported by KMS. You can also avoid
  /// errors, such as using the wrong signing algorithm in a verification
  /// operation.
  ///
  /// To verify a signature outside of KMS with an SM2 public key (China Regions
  /// only), you must specify the distinguishing ID. By default, KMS uses
  /// <code>1234567812345678</code> as the distinguishing ID. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/offline-operations.html#key-spec-sm-offline-verification">Offline
  /// verification with SM2 key pairs</a>.
  ///
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: Yes. To perform this operation with a KMS key in
  /// a different Amazon Web Services account, specify the key ARN or alias ARN
  /// in the value of the <code>KeyId</code> parameter.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:GetPublicKey</a>
  /// (key policy)
  ///
  /// <b>Related operations</b>: <a>CreateKey</a>
  ///
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [DisabledException].
  /// May throw [InvalidArnException].
  /// May throw [InvalidGrantTokenException].
  /// May throw [InvalidKeyUsageException].
  /// May throw [KeyUnavailableException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  /// May throw [UnsupportedOperationException].
  ///
  /// Parameter [keyId] :
  /// Identifies the asymmetric KMS key that includes the public key.
  ///
  /// To specify a KMS key, use its key ID, key ARN, alias name, or alias ARN.
  /// When using an alias name, prefix it with <code>"alias/"</code>. To specify
  /// a KMS key in a different Amazon Web Services account, you must use the key
  /// ARN or alias ARN.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Alias name: <code>alias/ExampleAlias</code>
  /// </li>
  /// <li>
  /// Alias ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:alias/ExampleAlias</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>. To get the alias name and alias ARN, use
  /// <a>ListAliases</a>.
  ///
  /// Parameter [grantTokens] :
  /// A list of grant tokens.
  ///
  /// Use a grant token when your permission to call this operation comes from a
  /// new grant that has not yet achieved <i>eventual consistency</i>. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#grant_token">Grant
  /// token</a> and <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/using-grant-token.html">Using
  /// a grant token</a> in the <i>Key Management Service Developer Guide</i>.
  Future<GetPublicKeyResponse> getPublicKey({
    required String keyId,
    List<String>? grantTokens,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.GetPublicKey'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        if (grantTokens != null) 'GrantTokens': grantTokens,
      },
    );

    return GetPublicKeyResponse.fromJson(jsonResponse.body);
  }

  /// Imports or reimports key material into an existing KMS key that was
  /// created without key material. You can also use this operation to set or
  /// update the expiration model and expiration date of the imported key
  /// material.
  ///
  /// By default, KMS creates KMS keys with key material that it generates. You
  /// can also generate and import your own key material. For more information
  /// about importing key material, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys.html">Importing
  /// key material</a>.
  ///
  /// For asymmetric and HMAC keys, you cannot change the key material after the
  /// initial import. You can import multiple key materials into symmetric
  /// encryption keys and rotate the key material on demand using
  /// <code>RotateKeyOnDemand</code>.
  ///
  /// You can import new key materials into multi-Region symmetric encryption
  /// keys. To do so, you must import the new key material into the primary
  /// Region key. Then you can import the same key materials into the replica
  /// Region keys. You cannot directly import new key material into the replica
  /// Region keys.
  ///
  /// To import new key material for a multi-Region symmetric key, you’ll need
  /// to complete the following:
  /// <ol>
  /// <li>
  /// Call <code>ImportKeyMaterial</code> on the primary Region key with the
  /// <code>ImportType</code>set to <code>NEW_KEY_MATERIAL</code>.
  /// </li>
  /// <li>
  /// Call <code>ImportKeyMaterial</code> on the replica Region key with the
  /// <code>ImportType</code> set to <code>EXISTING_KEY_MATERIAL</code> using
  /// the same key material imported to the primary Region key. You must do this
  /// for every replica Region key before you can perform the
  /// <a>RotateKeyOnDemand</a> operation on the primary Region key.
  /// </li> </ol>
  /// After you import key material, you can <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys-import-key-material.html#reimport-key-material">reimport
  /// the same key material</a> into that KMS key or, if the key supports
  /// on-demand rotation, import new key material. You can use the
  /// <code>ImportType</code> parameter to indicate whether you are importing
  /// new key material or re-importing previously imported key material. You
  /// might reimport key material to replace key material that expired or key
  /// material that you deleted. You might also reimport key material to change
  /// the expiration model or expiration date of the key material.
  ///
  /// Each time you import key material into KMS, you can determine whether
  /// (<code>ExpirationModel</code>) and when (<code>ValidTo</code>) the key
  /// material expires. To change the expiration of your key material, you must
  /// import it again, either by calling <code>ImportKeyMaterial</code> or using
  /// the <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys-import-key-material.html#importing-keys-import-key-material-console">import
  /// features</a> of the KMS console.
  ///
  /// Before you call <code>ImportKeyMaterial</code>, complete these steps:
  ///
  /// <ul>
  /// <li>
  /// Create or identify a KMS key with <code>EXTERNAL</code> origin, which
  /// indicates that the KMS key is designed for imported key material.
  ///
  /// To create a new KMS key for imported key material, call the
  /// <a>CreateKey</a> operation with an <code>Origin</code> value of
  /// <code>EXTERNAL</code>. You can create a symmetric encryption KMS key, HMAC
  /// KMS key, asymmetric encryption KMS key, asymmetric key agreement key, or
  /// asymmetric signing KMS key. You can also import key material into a <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-overview.html">multi-Region
  /// key</a> of any supported type. However, you can't import key material into
  /// a KMS key in a <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html">custom
  /// key store</a>.
  /// </li>
  /// <li>
  /// Call the <a>GetParametersForImport</a> operation to get a public key and
  /// import token set for importing key material.
  /// </li>
  /// <li>
  /// Use the public key in the <a>GetParametersForImport</a> response to
  /// encrypt your key material.
  /// </li>
  /// </ul>
  /// Then, in an <code>ImportKeyMaterial</code> request, you submit your
  /// encrypted key material and import token. When calling this operation, you
  /// must specify the following values:
  ///
  /// <ul>
  /// <li>
  /// The key ID or key ARN of the KMS key to associate with the imported key
  /// material. Its <code>Origin</code> must be <code>EXTERNAL</code> and its
  /// <code>KeyState</code> must be <code>PendingImport</code> or
  /// <code>Enabled</code>. You cannot perform this operation on a KMS key in a
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html">custom
  /// key store</a>, or on a KMS key in a different Amazon Web Services account.
  /// To get the <code>Origin</code> and <code>KeyState</code> of a KMS key,
  /// call <a>DescribeKey</a>.
  /// </li>
  /// <li>
  /// The encrypted key material.
  /// </li>
  /// <li>
  /// The import token that <a>GetParametersForImport</a> returned. You must use
  /// a public key and token from the same <code>GetParametersForImport</code>
  /// response.
  /// </li>
  /// <li>
  /// Whether the key material expires (<code>ExpirationModel</code>) and, if
  /// so, when (<code>ValidTo</code>). For help with this choice, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys-import-key-material.html#importing-keys-expiration">Setting
  /// an expiration time</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// If you set an expiration date, KMS deletes the key material from the KMS
  /// key on the specified date, making the KMS key unusable. To use the KMS key
  /// in cryptographic operations again, you must reimport the same key
  /// material. However, you can delete and reimport the key material at any
  /// time, including before the key material expires. Each time you reimport,
  /// you can eliminate or reset the expiration time.
  /// </li>
  /// </ul>
  /// When this operation is successful, the state of the KMS key changes to
  /// <code>Enabled</code>, and you can use the KMS key in cryptographic
  /// operations. For symmetric encryption keys, you will need to import all of
  /// the key materials associated with the KMS key to change its state to
  /// <code>Enabled</code>. Use the <code>ListKeyRotations</code> operation to
  /// list the ID and import state of each key material associated with a KMS
  /// key.
  ///
  /// If this operation fails, use the exception to help determine the problem.
  /// If the error is related to the key material, the import token, or wrapping
  /// key, use <a>GetParametersForImport</a> to get a new public key and import
  /// token for the KMS key and repeat the import procedure. For help, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys-conceptual.html">Create
  /// a KMS key with imported key material</a> in the <i>Key Management Service
  /// Developer Guide</i>.
  ///
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a KMS
  /// key in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:ImportKeyMaterial</a>
  /// (key policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>DeleteImportedKeyMaterial</a>
  /// </li>
  /// <li>
  /// <a>GetParametersForImport</a>
  /// </li>
  /// <li>
  /// <a>ListKeyRotations</a>
  /// </li>
  /// <li>
  /// <a>RotateKeyOnDemand</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [ExpiredImportTokenException].
  /// May throw [IncorrectKeyMaterialException].
  /// May throw [InvalidArnException].
  /// May throw [InvalidCiphertextException].
  /// May throw [InvalidImportTokenException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  /// May throw [UnsupportedOperationException].
  ///
  /// Parameter [encryptedKeyMaterial] :
  /// The encrypted key material to import. The key material must be encrypted
  /// under the public wrapping key that <a>GetParametersForImport</a> returned,
  /// using the wrapping algorithm that you specified in the same
  /// <code>GetParametersForImport</code> request.
  ///
  /// Parameter [importToken] :
  /// The import token that you received in the response to a previous
  /// <a>GetParametersForImport</a> request. It must be from the same response
  /// that contained the public key that you used to encrypt the key material.
  ///
  /// Parameter [keyId] :
  /// The identifier of the KMS key that will be associated with the imported
  /// key material. This must be the same KMS key specified in the
  /// <code>KeyID</code> parameter of the corresponding
  /// <a>GetParametersForImport</a> request. The <code>Origin</code> of the KMS
  /// key must be <code>EXTERNAL</code> and its <code>KeyState</code> must be
  /// <code>PendingImport</code>.
  ///
  /// The KMS key can be a symmetric encryption KMS key, HMAC KMS key,
  /// asymmetric encryption KMS key, or asymmetric signing KMS key, including a
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-overview.html">multi-Region
  /// key</a> of any supported type. You cannot perform this operation on a KMS
  /// key in a custom key store, or on a KMS key in a different Amazon Web
  /// Services account.
  ///
  /// Specify the key ID or key ARN of the KMS key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  ///
  /// Parameter [expirationModel] :
  /// Specifies whether the key material expires. The default is
  /// <code>KEY_MATERIAL_EXPIRES</code>. For help with this choice, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys-import-key-material.html#importing-keys-expiration">Setting
  /// an expiration time</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// When the value of <code>ExpirationModel</code> is
  /// <code>KEY_MATERIAL_EXPIRES</code>, you must specify a value for the
  /// <code>ValidTo</code> parameter. When value is
  /// <code>KEY_MATERIAL_DOES_NOT_EXPIRE</code>, you must omit the
  /// <code>ValidTo</code> parameter.
  ///
  /// You cannot change the <code>ExpirationModel</code> or <code>ValidTo</code>
  /// values for the current import after the request completes. To change
  /// either value, you must reimport the key material.
  ///
  /// Parameter [importType] :
  /// Indicates whether the key material being imported is previously associated
  /// with this KMS key or not. This parameter is optional and only usable with
  /// symmetric encryption keys. If no key material has ever been imported into
  /// the KMS key, and this parameter is omitted, the parameter defaults to
  /// <code>NEW_KEY_MATERIAL</code>. After the first key material is imported,
  /// if this parameter is omitted then the parameter defaults to
  /// <code>EXISTING_KEY_MATERIAL</code>.
  ///
  /// For multi-Region keys, you must first import new key material into the
  /// primary Region key. You should use the <code>NEW_KEY_MATERIAL</code>
  /// import type when importing key material into the primary Region key. Then,
  /// you can import the same key material into the replica Region key. The
  /// import type for the replica Region key should be
  /// <code>EXISTING_KEY_MATERIAL</code>.
  ///
  /// Parameter [keyMaterialDescription] :
  /// Description for the key material being imported. This parameter is
  /// optional and only usable with symmetric encryption keys. If you do not
  /// specify a key material description, KMS retains the value you specified
  /// when you last imported the same key material into this KMS key.
  ///
  /// Parameter [keyMaterialId] :
  /// Identifies the key material being imported. This parameter is optional and
  /// only usable with symmetric encryption keys. You cannot specify a key
  /// material ID with <code>ImportType</code> set to
  /// <code>NEW_KEY_MATERIAL</code>. Whenever you import key material into a
  /// symmetric encryption key, KMS assigns a unique identifier to the key
  /// material based on the KMS key ID and the imported key material. When you
  /// re-import key material with a specified key material ID, KMS:
  ///
  /// <ul>
  /// <li>
  /// Computes the identifier for the key material
  /// </li>
  /// <li>
  /// Matches the computed identifier against the specified key material ID
  /// </li>
  /// <li>
  /// Verifies that the key material ID is already associated with the KMS key
  /// </li>
  /// </ul>
  /// To get the list of key material IDs associated with a KMS key, use
  /// <a>ListKeyRotations</a>.
  ///
  /// Parameter [validTo] :
  /// The date and time when the imported key material expires. This parameter
  /// is required when the value of the <code>ExpirationModel</code> parameter
  /// is <code>KEY_MATERIAL_EXPIRES</code>. Otherwise it is not valid.
  ///
  /// The value of this parameter must be a future date and time. The maximum
  /// value is 365 days from the request date.
  ///
  /// When the key material expires, KMS deletes the key material from the KMS
  /// key. Without its key material, the KMS key is unusable. To use the KMS key
  /// in cryptographic operations, you must reimport the same key material.
  ///
  /// You cannot change the <code>ExpirationModel</code> or <code>ValidTo</code>
  /// values for the current import after the request completes. To change
  /// either value, you must delete (<a>DeleteImportedKeyMaterial</a>) and
  /// reimport the key material.
  Future<ImportKeyMaterialResponse> importKeyMaterial({
    required Uint8List encryptedKeyMaterial,
    required Uint8List importToken,
    required String keyId,
    ExpirationModelType? expirationModel,
    ImportType? importType,
    String? keyMaterialDescription,
    String? keyMaterialId,
    DateTime? validTo,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.ImportKeyMaterial'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'EncryptedKeyMaterial': base64Encode(encryptedKeyMaterial),
        'ImportToken': base64Encode(importToken),
        'KeyId': keyId,
        if (expirationModel != null) 'ExpirationModel': expirationModel.value,
        if (importType != null) 'ImportType': importType.value,
        if (keyMaterialDescription != null)
          'KeyMaterialDescription': keyMaterialDescription,
        if (keyMaterialId != null) 'KeyMaterialId': keyMaterialId,
        if (validTo != null) 'ValidTo': unixTimestampToJson(validTo),
      },
    );

    return ImportKeyMaterialResponse.fromJson(jsonResponse.body);
  }

  /// Gets a list of aliases in the caller's Amazon Web Services account and
  /// region. For more information about aliases, see <a>CreateAlias</a>.
  ///
  /// By default, the <code>ListAliases</code> operation returns all aliases in
  /// the account and region. To get only the aliases associated with a
  /// particular KMS key, use the <code>KeyId</code> parameter.
  ///
  /// The <code>ListAliases</code> response can include aliases that you created
  /// and associated with your customer managed keys, and aliases that Amazon
  /// Web Services created and associated with Amazon Web Services managed keys
  /// in your account. You can recognize Amazon Web Services aliases because
  /// their names have the format <code>aws/<service-name></code>, such as
  /// <code>aws/dynamodb</code>.
  ///
  /// The response might also include aliases that have no
  /// <code>TargetKeyId</code> field. These are predefined aliases that Amazon
  /// Web Services has created but has not yet associated with a KMS key.
  /// Aliases that Amazon Web Services creates in your account, including
  /// predefined aliases, do not count against your <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/resource-limits.html#aliases-per-key">KMS
  /// aliases quota</a>.
  ///
  /// <b>Cross-account use</b>: No. <code>ListAliases</code> does not return
  /// aliases in other Amazon Web Services accounts.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:ListAliases</a>
  /// (IAM policy)
  ///
  /// For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/alias-access.html">Controlling
  /// access to aliases</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>CreateAlias</a>
  /// </li>
  /// <li>
  /// <a>DeleteAlias</a>
  /// </li>
  /// <li>
  /// <a>UpdateAlias</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [InvalidArnException].
  /// May throw [InvalidMarkerException].
  /// May throw [KMSInternalException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [keyId] :
  /// Lists only aliases that are associated with the specified KMS key. Enter a
  /// KMS key in your Amazon Web Services account.
  ///
  /// This parameter is optional. If you omit it, <code>ListAliases</code>
  /// returns all aliases in the account and Region.
  ///
  /// Specify the key ID or key ARN of the KMS key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  ///
  /// Parameter [limit] :
  /// Use this parameter to specify the maximum number of items to return. When
  /// this value is present, KMS does not return more than the specified number
  /// of items, but it might return fewer.
  ///
  /// This value is optional. If you include a value, it must be between 1 and
  /// 100, inclusive. If you do not include a value, it defaults to 50.
  ///
  /// Parameter [marker] :
  /// Use this parameter in a subsequent request after you receive a response
  /// with truncated results. Set it to the value of <code>NextMarker</code>
  /// from the truncated response you just received.
  Future<ListAliasesResponse> listAliases({
    String? keyId,
    int? limit,
    String? marker,
  }) async {
    _s.validateNumRange(
      'limit',
      limit,
      1,
      1000,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.ListAliases'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (keyId != null) 'KeyId': keyId,
        if (limit != null) 'Limit': limit,
        if (marker != null) 'Marker': marker,
      },
    );

    return ListAliasesResponse.fromJson(jsonResponse.body);
  }

  /// Gets a list of all grants for the specified KMS key.
  ///
  /// You must specify the KMS key in all requests. You can filter the grant
  /// list by grant ID, grantee principal, or grantee service principal.
  ///
  /// For detailed information about grants, including grant terminology, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html">Grants
  /// in KMS</a> in the <i> <i>Key Management Service Developer Guide</i> </i>.
  /// For examples of creating grants in several programming languages, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/example_kms_CreateGrant_section.html">Use
  /// CreateGrant with an Amazon Web Services SDK or CLI</a>.
  /// <note>
  /// When a grant is created with the <code>GranteePrincipal</code> field, the
  /// <code>ListGrants</code> response usually contains the user or role
  /// designated as the grantee principal in the grant. However, if the grantee
  /// principal is an Amazon Web Services service, the
  /// <code>GranteePrincipal</code> field contains an Amazon Web Services <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_principal.html#principal-services">service
  /// principal</a>, which might correspond to several different grantee
  /// principals, such as an IAM user, IAM role, or Amazon Web Services account.
  ///
  /// When a grant is created with the <code>GranteeServicePrincipal</code>
  /// field, the <code>ListGrants</code> response always includes a
  /// <code>GranteeServicePrincipal</code> that indicates the grantee is
  /// actually an Amazon Web Services <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_principal.html#principal-services">service
  /// principal</a>.
  /// </note>
  /// <b>Cross-account use</b>: Yes. To perform this operation on a KMS key in a
  /// different Amazon Web Services account, specify the key ARN in the value of
  /// the <code>KeyId</code> parameter.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:ListGrants</a>
  /// (key policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>CreateGrant</a>
  /// </li>
  /// <li>
  /// <a>ListRetirableGrants</a>
  /// </li>
  /// <li>
  /// <a>RetireGrant</a>
  /// </li>
  /// <li>
  /// <a>RevokeGrant</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [InvalidArnException].
  /// May throw [InvalidGrantIdException].
  /// May throw [InvalidMarkerException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [keyId] :
  /// Returns only grants for the specified KMS key. This parameter is required.
  ///
  /// Specify the key ID or key ARN of the KMS key. To specify a KMS key in a
  /// different Amazon Web Services account, you must use the key ARN.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  ///
  /// Parameter [grantId] :
  /// Returns only the grant with the specified grant ID. The grant ID uniquely
  /// identifies the grant.
  ///
  /// Parameter [granteePrincipal] :
  /// Returns only grants where the specified principal is the grantee principal
  /// for the grant.
  ///
  /// You can specify either <code>GranteePrincipal</code> or
  /// <code>GranteeServicePrincipal</code>, but not both.
  ///
  /// Parameter [granteeServicePrincipal] :
  /// Returns only grants where the specified Amazon Web Services service
  /// principal is the grantee service principal for the grant. This filter is
  /// only usable by callers in a service principal.
  ///
  /// You can specify either <code>GranteePrincipal</code> or
  /// <code>GranteeServicePrincipal</code>, but not both.
  ///
  /// Parameter [limit] :
  /// Use this parameter to specify the maximum number of items to return. When
  /// this value is present, KMS does not return more than the specified number
  /// of items, but it might return fewer.
  ///
  /// This value is optional. If you include a value, it must be between 1 and
  /// 100, inclusive. If you do not include a value, it defaults to 50.
  ///
  /// Parameter [marker] :
  /// Use this parameter in a subsequent request after you receive a response
  /// with truncated results. Set it to the value of <code>NextMarker</code>
  /// from the truncated response you just received.
  Future<ListGrantsResponse> listGrants({
    required String keyId,
    String? grantId,
    String? granteePrincipal,
    String? granteeServicePrincipal,
    int? limit,
    String? marker,
  }) async {
    _s.validateNumRange(
      'limit',
      limit,
      1,
      1000,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.ListGrants'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        if (grantId != null) 'GrantId': grantId,
        if (granteePrincipal != null) 'GranteePrincipal': granteePrincipal,
        if (granteeServicePrincipal != null)
          'GranteeServicePrincipal': granteeServicePrincipal,
        if (limit != null) 'Limit': limit,
        if (marker != null) 'Marker': marker,
      },
    );

    return ListGrantsResponse.fromJson(jsonResponse.body);
  }

  /// Gets the names of the key policies that are attached to a KMS key. This
  /// operation is designed to get policy names that you can use in a
  /// <a>GetKeyPolicy</a> operation. However, the only valid policy name is
  /// <code>default</code>.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a KMS
  /// key in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:ListKeyPolicies</a>
  /// (key policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>GetKeyPolicy</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/APIReference/API_PutKeyPolicy.html">PutKeyPolicy</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [InvalidArnException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [keyId] :
  /// Gets the names of key policies for the specified KMS key.
  ///
  /// Specify the key ID or key ARN of the KMS key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  ///
  /// Parameter [limit] :
  /// Use this parameter to specify the maximum number of items to return. When
  /// this value is present, KMS does not return more than the specified number
  /// of items, but it might return fewer.
  ///
  /// This value is optional. If you include a value, it must be between 1 and
  /// 1000, inclusive. If you do not include a value, it defaults to 100.
  ///
  /// Only one policy can be attached to a key.
  ///
  /// Parameter [marker] :
  /// Use this parameter in a subsequent request after you receive a response
  /// with truncated results. Set it to the value of <code>NextMarker</code>
  /// from the truncated response you just received.
  Future<ListKeyPoliciesResponse> listKeyPolicies({
    required String keyId,
    int? limit,
    String? marker,
  }) async {
    _s.validateNumRange(
      'limit',
      limit,
      1,
      1000,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.ListKeyPolicies'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        if (limit != null) 'Limit': limit,
        if (marker != null) 'Marker': marker,
      },
    );

    return ListKeyPoliciesResponse.fromJson(jsonResponse.body);
  }

  /// Returns information about the key materials associated with the specified
  /// KMS key. You can use the optional <code>IncludeKeyMaterial</code>
  /// parameter to control which key materials are included in the response.
  ///
  /// You must specify the KMS key in all requests. You can refine the key
  /// rotations list by limiting the number of rotations returned.
  ///
  /// For detailed information about automatic and on-demand key rotations, see
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/rotate-keys.html">Rotate
  /// KMS keys</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a KMS
  /// key in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:ListKeyRotations</a>
  /// (key policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>EnableKeyRotation</a>
  /// </li>
  /// <li>
  /// <a>DeleteImportedKeyMaterial</a>
  /// </li>
  /// <li>
  /// <a>DisableKeyRotation</a>
  /// </li>
  /// <li>
  /// <a>GetKeyRotationStatus</a>
  /// </li>
  /// <li>
  /// <a>ImportKeyMaterial</a>
  /// </li>
  /// <li>
  /// <a>RotateKeyOnDemand</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [InvalidArnException].
  /// May throw [InvalidMarkerException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  /// May throw [UnsupportedOperationException].
  ///
  /// Parameter [keyId] :
  /// Gets the key rotations for the specified KMS key.
  ///
  /// Specify the key ID or key ARN of the KMS key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  ///
  /// Parameter [includeKeyMaterial] :
  /// Use this optional parameter to control which key materials associated with
  /// this key are listed in the response. The default value of this parameter
  /// is <code>ROTATIONS_ONLY</code>. If you omit this parameter, KMS returns
  /// information on the key materials created by automatic or on-demand key
  /// rotation. When you specify a value of <code>ALL_KEY_MATERIAL</code>, KMS
  /// adds the first key material and any imported key material pending rotation
  /// to the response. This parameter can only be used with KMS keys that
  /// support automatic or on-demand key rotation.
  ///
  /// Parameter [limit] :
  /// Use this parameter to specify the maximum number of items to return. When
  /// this value is present, KMS does not return more than the specified number
  /// of items, but it might return fewer.
  ///
  /// This value is optional. If you include a value, it must be between 1 and
  /// 1000, inclusive. If you do not include a value, it defaults to 100.
  ///
  /// Parameter [marker] :
  /// Use this parameter in a subsequent request after you receive a response
  /// with truncated results. Set it to the value of <code>NextMarker</code>
  /// from the truncated response you just received.
  Future<ListKeyRotationsResponse> listKeyRotations({
    required String keyId,
    IncludeKeyMaterial? includeKeyMaterial,
    int? limit,
    String? marker,
  }) async {
    _s.validateNumRange(
      'limit',
      limit,
      1,
      1000,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.ListKeyRotations'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        if (includeKeyMaterial != null)
          'IncludeKeyMaterial': includeKeyMaterial.value,
        if (limit != null) 'Limit': limit,
        if (marker != null) 'Marker': marker,
      },
    );

    return ListKeyRotationsResponse.fromJson(jsonResponse.body);
  }

  /// Gets a list of all KMS keys in the caller's Amazon Web Services account
  /// and Region.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a KMS
  /// key in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:ListKeys</a>
  /// (IAM policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>CreateKey</a>
  /// </li>
  /// <li>
  /// <a>DescribeKey</a>
  /// </li>
  /// <li>
  /// <a>ListAliases</a>
  /// </li>
  /// <li>
  /// <a>ListResourceTags</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [InvalidMarkerException].
  /// May throw [KMSInternalException].
  ///
  /// Parameter [limit] :
  /// Use this parameter to specify the maximum number of items to return. When
  /// this value is present, KMS does not return more than the specified number
  /// of items, but it might return fewer.
  ///
  /// This value is optional. If you include a value, it must be between 1 and
  /// 1000, inclusive. If you do not include a value, it defaults to 100.
  ///
  /// Parameter [marker] :
  /// Use this parameter in a subsequent request after you receive a response
  /// with truncated results. Set it to the value of <code>NextMarker</code>
  /// from the truncated response you just received.
  Future<ListKeysResponse> listKeys({
    int? limit,
    String? marker,
  }) async {
    _s.validateNumRange(
      'limit',
      limit,
      1,
      1000,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.ListKeys'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (limit != null) 'Limit': limit,
        if (marker != null) 'Marker': marker,
      },
    );

    return ListKeysResponse.fromJson(jsonResponse.body);
  }

  /// Returns all tags on the specified KMS key.
  ///
  /// For general information about tags, including the format and syntax, see
  /// <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html">Tagging
  /// Amazon Web Services resources</a> in the <i>Amazon Web Services General
  /// Reference</i>. For information about using tags in KMS, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/tagging-keys.html">Tags
  /// in KMS</a>.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a KMS
  /// key in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:ListResourceTags</a>
  /// (key policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>CreateKey</a>
  /// </li>
  /// <li>
  /// <a>ReplicateKey</a>
  /// </li>
  /// <li>
  /// <a>TagResource</a>
  /// </li>
  /// <li>
  /// <a>UntagResource</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [InvalidArnException].
  /// May throw [InvalidMarkerException].
  /// May throw [KMSInternalException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [keyId] :
  /// Gets tags on the specified KMS key.
  ///
  /// Specify the key ID or key ARN of the KMS key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  ///
  /// Parameter [limit] :
  /// Use this parameter to specify the maximum number of items to return. When
  /// this value is present, KMS does not return more than the specified number
  /// of items, but it might return fewer.
  ///
  /// This value is optional. If you include a value, it must be between 1 and
  /// 50, inclusive. If you do not include a value, it defaults to 50.
  ///
  /// Parameter [marker] :
  /// Use this parameter in a subsequent request after you receive a response
  /// with truncated results. Set it to the value of <code>NextMarker</code>
  /// from the truncated response you just received.
  ///
  /// Do not attempt to construct this value. Use only the value of
  /// <code>NextMarker</code> from the truncated response you just received.
  Future<ListResourceTagsResponse> listResourceTags({
    required String keyId,
    int? limit,
    String? marker,
  }) async {
    _s.validateNumRange(
      'limit',
      limit,
      1,
      1000,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.ListResourceTags'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        if (limit != null) 'Limit': limit,
        if (marker != null) 'Marker': marker,
      },
    );

    return ListResourceTagsResponse.fromJson(jsonResponse.body);
  }

  /// Returns information about all grants in the Amazon Web Services account
  /// and Region that have the specified retiring principal or retiring service
  /// principal.
  ///
  /// You can specify any principal in your Amazon Web Services account. The
  /// grants that are returned include grants for KMS keys in your Amazon Web
  /// Services account and other Amazon Web Services accounts. You might use
  /// this operation to determine which grants you may retire. To retire a
  /// grant, use the <a>RetireGrant</a> operation.
  ///
  /// For detailed information about grants, including grant terminology, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html">Grants
  /// in KMS</a> in the <i> <i>Key Management Service Developer Guide</i> </i>.
  /// For examples of creating grants in several programming languages, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/example_kms_CreateGrant_section.html">Use
  /// CreateGrant with an Amazon Web Services SDK or CLI</a>.
  ///
  /// <b>Cross-account use</b>: You must specify a principal in your Amazon Web
  /// Services account. This operation returns a list of grants where the
  /// retiring principal specified in the <code>ListRetirableGrants</code>
  /// request is the same retiring principal on the grant. This can include
  /// grants on KMS keys owned by other Amazon Web Services accounts, but you do
  /// not need <code>kms:ListRetirableGrants</code> permission (or any other
  /// additional permission) in any Amazon Web Services account other than your
  /// own.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:ListRetirableGrants</a>
  /// (IAM policy) in your Amazon Web Services account.
  /// <note>
  /// When listing retirable grants by <code>RetiringPrincipal</code>, KMS
  /// authorizes <code>ListRetirableGrants</code> requests by evaluating the
  /// caller account's kms:ListRetirableGrants permissions. The authorized
  /// resource in <code>ListRetirableGrants</code> calls is the retiring
  /// principal specified in the request. KMS does not evaluate the caller's
  /// permissions to verify their access to any KMS keys or grants that might be
  /// returned by the <code>ListRetirableGrants</code> call.
  ///
  /// The <code>RetiringServicePrincipal</code> filter is only usable by callers
  /// in a service principal.
  /// </note>
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>CreateGrant</a>
  /// </li>
  /// <li>
  /// <a>ListGrants</a>
  /// </li>
  /// <li>
  /// <a>RetireGrant</a>
  /// </li>
  /// <li>
  /// <a>RevokeGrant</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [InvalidArnException].
  /// May throw [InvalidMarkerException].
  /// May throw [KMSInternalException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [limit] :
  /// Use this parameter to specify the maximum number of items to return. When
  /// this value is present, KMS does not return more than the specified number
  /// of items, but it might return fewer.
  ///
  /// This value is optional. If you include a value, it must be between 1 and
  /// 100, inclusive. If you do not include a value, it defaults to 50.
  ///
  /// Parameter [marker] :
  /// Use this parameter in a subsequent request after you receive a response
  /// with truncated results. Set it to the value of <code>NextMarker</code>
  /// from the truncated response you just received.
  ///
  /// Parameter [retiringPrincipal] :
  /// The retiring principal for which to list grants. Enter a principal in your
  /// Amazon Web Services account.
  ///
  /// To specify the retiring principal, use the <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">Amazon
  /// Resource Name (ARN)</a> of an Amazon Web Services principal. Valid
  /// principals include Amazon Web Services accounts, IAM users, IAM roles,
  /// federated users, and assumed role users. For help with the ARN syntax for
  /// a principal, see <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns">IAM
  /// ARNs</a> in the <i> <i>Identity and Access Management User Guide</i> </i>.
  ///
  /// You must specify either <code>RetiringPrincipal</code> or
  /// <code>RetiringServicePrincipal</code>, but not both.
  ///
  /// Parameter [retiringServicePrincipal] :
  /// The retiring service principal for which to list grants. This filter is
  /// only usable by callers in a service principal.
  ///
  /// You must specify either <code>RetiringPrincipal</code> or
  /// <code>RetiringServicePrincipal</code>, but not both.
  Future<ListGrantsResponse> listRetirableGrants({
    int? limit,
    String? marker,
    String? retiringPrincipal,
    String? retiringServicePrincipal,
  }) async {
    _s.validateNumRange(
      'limit',
      limit,
      1,
      1000,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.ListRetirableGrants'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (limit != null) 'Limit': limit,
        if (marker != null) 'Marker': marker,
        if (retiringPrincipal != null) 'RetiringPrincipal': retiringPrincipal,
        if (retiringServicePrincipal != null)
          'RetiringServicePrincipal': retiringServicePrincipal,
      },
    );

    return ListGrantsResponse.fromJson(jsonResponse.body);
  }

  /// Attaches a key policy to the specified KMS key.
  ///
  /// For more information about key policies, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-policies.html">Key
  /// Policies</a> in the <i>Key Management Service Developer Guide</i>. For
  /// help writing and formatting a JSON policy document, see the <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies.html">IAM
  /// JSON Policy Reference</a> in the <i> <i>Identity and Access Management
  /// User Guide</i> </i>. For examples of adding a key policy in multiple
  /// programming languages, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/example_kms_PutKeyPolicy_section.html">Use
  /// PutKeyPolicy with an Amazon Web Services SDK or CLI</a> in the <i>Key
  /// Management Service Developer Guide</i>.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a KMS
  /// key in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:PutKeyPolicy</a>
  /// (key policy)
  ///
  /// <b>Related operations</b>: <a>GetKeyPolicy</a>
  ///
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [InvalidArnException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [LimitExceededException].
  /// May throw [MalformedPolicyDocumentException].
  /// May throw [NotFoundException].
  /// May throw [UnsupportedOperationException].
  ///
  /// Parameter [keyId] :
  /// Sets the key policy on the specified KMS key.
  ///
  /// Specify the key ID or key ARN of the KMS key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  ///
  /// Parameter [policy] :
  /// The key policy to attach to the KMS key.
  ///
  /// The key policy must meet the following criteria:
  ///
  /// <ul>
  /// <li>
  /// The key policy must allow the calling principal to make a subsequent
  /// <code>PutKeyPolicy</code> request on the KMS key. This reduces the risk
  /// that the KMS key becomes unmanageable. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-policy-default.html#prevent-unmanageable-key">Default
  /// key policy</a> in the <i>Key Management Service Developer Guide</i>. (To
  /// omit this condition, set <code>BypassPolicyLockoutSafetyCheck</code> to
  /// true.)
  /// </li>
  /// <li>
  /// Each statement in the key policy must contain one or more principals. The
  /// principals in the key policy must exist and be visible to KMS. When you
  /// create a new Amazon Web Services principal, you might need to enforce a
  /// delay before including the new principal in a key policy because the new
  /// principal might not be immediately visible to KMS. For more information,
  /// see <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/troubleshoot_general.html#troubleshoot_general_eventual-consistency">Changes
  /// that I make are not always immediately visible</a> in the <i>Amazon Web
  /// Services Identity and Access Management User Guide</i>.
  /// </li>
  /// </ul> <note>
  /// If either of the required <code>Resource</code> or <code>Action</code>
  /// elements are missing from a key policy statement, the policy statement has
  /// no effect. When a key policy statement is missing one of these elements,
  /// the KMS console correctly reports an error, but the
  /// <code>PutKeyPolicy</code> API request succeeds, even though the policy
  /// statement is ineffective.
  ///
  /// For more information on required key policy elements, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-policy-overview.html#key-policy-elements">Elements
  /// in a key policy</a> in the <i>Key Management Service Developer Guide</i>.
  /// </note>
  /// A key policy document can include only the following characters:
  ///
  /// <ul>
  /// <li>
  /// Printable ASCII characters from the space character (<code>\u0020</code>)
  /// through the end of the ASCII character range.
  /// </li>
  /// <li>
  /// Printable characters in the Basic Latin and Latin-1 Supplement character
  /// set (through <code>\u00FF</code>).
  /// </li>
  /// <li>
  /// The tab (<code>\u0009</code>), line feed (<code>\u000A</code>), and
  /// carriage return (<code>\u000D</code>) special characters
  /// </li>
  /// </ul> <note>
  /// If the key policy exceeds the length constraint, KMS returns a
  /// <code>LimitExceededException</code>.
  /// </note>
  /// For information about key policies, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-policies.html">Key
  /// policies in KMS</a> in the <i>Key Management Service Developer
  /// Guide</i>.For help writing and formatting a JSON policy document, see the
  /// <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies.html">IAM
  /// JSON Policy Reference</a> in the <i> <i>Identity and Access Management
  /// User Guide</i> </i>.
  ///
  /// Parameter [bypassPolicyLockoutSafetyCheck] :
  /// Skips ("bypasses") the key policy lockout safety check. The default value
  /// is false.
  /// <important>
  /// Setting this value to true increases the risk that the KMS key becomes
  /// unmanageable. Do not set this value to true indiscriminately.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-policy-default.html#prevent-unmanageable-key">Default
  /// key policy</a> in the <i>Key Management Service Developer Guide</i>.
  /// </important>
  /// Use this parameter only when you intend to prevent the principal that is
  /// making the request from making a subsequent <a
  /// href="https://docs.aws.amazon.com/kms/latest/APIReference/API_PutKeyPolicy.html">PutKeyPolicy</a>
  /// request on the KMS key.
  ///
  /// Parameter [policyName] :
  /// The name of the key policy. If no policy name is specified, the default
  /// value is <code>default</code>. The only valid value is
  /// <code>default</code>.
  Future<void> putKeyPolicy({
    required String keyId,
    required String policy,
    bool? bypassPolicyLockoutSafetyCheck,
    String? policyName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.PutKeyPolicy'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        'Policy': policy,
        if (bypassPolicyLockoutSafetyCheck != null)
          'BypassPolicyLockoutSafetyCheck': bypassPolicyLockoutSafetyCheck,
        if (policyName != null) 'PolicyName': policyName,
      },
    );
  }

  /// Decrypts ciphertext and then reencrypts it entirely within KMS. You can
  /// use this operation to change the KMS key under which data is encrypted,
  /// such as when you <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/rotate-keys-manually.html">manually
  /// rotate</a> a KMS key or change the KMS key that protects a ciphertext. You
  /// can also use it to reencrypt ciphertext under the same KMS key, such as to
  /// change the <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/encrypt_context.html">encryption
  /// context</a> of a ciphertext.
  ///
  /// The <code>ReEncrypt</code> operation can decrypt ciphertext that was
  /// encrypted by using a KMS key in an KMS operation, such as <a>Encrypt</a>
  /// or <a>GenerateDataKey</a>. It can also decrypt ciphertext that was
  /// encrypted by using the public key of an <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html">asymmetric
  /// KMS key</a> outside of KMS. However, it cannot decrypt ciphertext produced
  /// by other libraries, such as the <a
  /// href="https://docs.aws.amazon.com/encryption-sdk/latest/developer-guide/">Amazon
  /// Web Services Encryption SDK</a> or <a
  /// href="https://docs.aws.amazon.com/AmazonS3/latest/dev/UsingClientSideEncryption.html">Amazon
  /// S3 client-side encryption</a>. These libraries return a ciphertext format
  /// that is incompatible with KMS.
  ///
  /// When you use the <code>ReEncrypt</code> operation, you need to provide
  /// information for the decrypt operation and the subsequent encrypt
  /// operation.
  ///
  /// <ul>
  /// <li>
  /// If your ciphertext was encrypted under an asymmetric KMS key, you must use
  /// the <code>SourceKeyId</code> parameter to identify the KMS key that
  /// encrypted the ciphertext. You must also supply the encryption algorithm
  /// that was used. This information is required to decrypt the data.
  /// </li>
  /// <li>
  /// If your ciphertext was encrypted under a symmetric encryption KMS key, the
  /// <code>SourceKeyId</code> parameter is optional. KMS can get this
  /// information from metadata that it adds to the symmetric ciphertext blob.
  /// This feature adds durability to your implementation by ensuring that
  /// authorized users can decrypt ciphertext decades after it was encrypted,
  /// even if they've lost track of the key ID. However, specifying the source
  /// KMS key is always recommended as a best practice. When you use the
  /// <code>SourceKeyId</code> parameter to specify a KMS key, KMS uses only the
  /// KMS key you specify. If the ciphertext was encrypted under a different KMS
  /// key, the <code>ReEncrypt</code> operation fails. This practice ensures
  /// that you use the KMS key that you intend.
  /// </li>
  /// <li>
  /// To reencrypt the data, you must use the <code>DestinationKeyId</code>
  /// parameter to specify the KMS key that re-encrypts the data after it is
  /// decrypted. If the destination KMS key is an asymmetric KMS key, you must
  /// also provide the encryption algorithm. The algorithm that you choose must
  /// be compatible with the KMS key.
  /// <important>
  /// When you use an asymmetric KMS key to encrypt or reencrypt data, be sure
  /// to record the KMS key and encryption algorithm that you choose. You will
  /// be required to provide the same KMS key and encryption algorithm when you
  /// decrypt the data. If the KMS key and algorithm do not match the values
  /// used to encrypt the data, the decrypt operation fails.
  ///
  /// You are not required to supply the key ID and encryption algorithm when
  /// you decrypt with symmetric encryption KMS keys because KMS stores this
  /// information in the ciphertext blob. KMS cannot store metadata in
  /// ciphertext generated with asymmetric keys. The standard format for
  /// asymmetric key ciphertext does not include configurable fields.
  /// </important> </li>
  /// </ul>
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  /// <note>
  /// When using grants with <code>SourceArn</code> constraints for
  /// <code>ReEncrypt</code> operations, the grants on both the source KMS key
  /// (for <code>ReEncryptFrom</code>) and the destination KMS key (for
  /// <code>ReEncryptTo</code>) must specify the same <code>SourceArn</code>
  /// value.
  /// </note>
  /// <b>Cross-account use</b>: Yes. The source KMS key and destination KMS key
  /// can be in different Amazon Web Services accounts. Either or both KMS keys
  /// can be in a different account than the caller. To specify a KMS key in a
  /// different account, use the <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN">key
  /// ARN</a> or <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-alias-ARN">alias
  /// ARN</a>. A short <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-id">key
  /// ID</a> is also acceptable for the source key when decrypting symmetric
  /// ciphertexts, though using a full key ARN is recommended to be more
  /// explicit about the intended KMS key.
  ///
  /// <b>Required permissions</b>:
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:ReEncryptFrom</a>
  /// permission on the source KMS key (key policy)
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:ReEncryptTo</a>
  /// permission on the destination KMS key (key policy)
  /// </li>
  /// </ul>
  /// To permit reencryption from or to a KMS key, include the
  /// <code>"kms:ReEncrypt*"</code> permission in your <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-policies.html">key
  /// policy</a>. This permission is automatically included in the key policy
  /// when you use the console to create a KMS key. But you must include it
  /// manually when you create a KMS key programmatically or when you use the
  /// <a>PutKeyPolicy</a> operation to set a key policy.
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>Decrypt</a>
  /// </li>
  /// <li>
  /// <a>Encrypt</a>
  /// </li>
  /// <li>
  /// <a>GenerateDataKey</a>
  /// </li>
  /// <li>
  /// <a>GenerateDataKeyPair</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [DisabledException].
  /// May throw [DryRunOperationException].
  /// May throw [IncorrectKeyException].
  /// May throw [InvalidCiphertextException].
  /// May throw [InvalidGrantTokenException].
  /// May throw [InvalidKeyUsageException].
  /// May throw [KeyUnavailableException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [destinationKeyId] :
  /// A unique identifier for the KMS key that is used to reencrypt the data.
  /// Specify a symmetric encryption KMS key or an asymmetric KMS key with a
  /// <code>KeyUsage</code> value of <code>ENCRYPT_DECRYPT</code>. To find the
  /// <code>KeyUsage</code> value of a KMS key, use the <a>DescribeKey</a>
  /// operation.
  ///
  /// To specify a KMS key, use its key ID, key ARN, alias name, or alias ARN.
  /// When using an alias name, prefix it with <code>"alias/"</code>. To specify
  /// a KMS key in a different Amazon Web Services account, you must use the key
  /// ARN or alias ARN.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Alias name: <code>alias/ExampleAlias</code>
  /// </li>
  /// <li>
  /// Alias ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:alias/ExampleAlias</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>. To get the alias name and alias ARN, use
  /// <a>ListAliases</a>.
  ///
  /// Parameter [ciphertextBlob] :
  /// Ciphertext of the data to reencrypt.
  ///
  /// This parameter is required in all cases except when <code>DryRun</code> is
  /// <code>true</code> and <code>DryRunModifiers</code> is set to
  /// <code>IGNORE_CIPHERTEXT</code>.
  ///
  /// Parameter [destinationEncryptionAlgorithm] :
  /// Specifies the encryption algorithm that KMS will use to reecrypt the data
  /// after it has decrypted it. The default value,
  /// <code>SYMMETRIC_DEFAULT</code>, represents the encryption algorithm used
  /// for symmetric encryption KMS keys.
  ///
  /// This parameter is required only when the destination KMS key is an
  /// asymmetric KMS key.
  ///
  /// Parameter [destinationEncryptionContext] :
  /// Specifies that encryption context to use when the reencrypting the data.
  /// <important>
  /// Do not include confidential or sensitive information in this field. This
  /// field may be displayed in plaintext in CloudTrail logs and other output.
  /// </important>
  /// A destination encryption context is valid only when the destination KMS
  /// key is a symmetric encryption KMS key. The standard ciphertext format for
  /// asymmetric KMS keys does not include fields for metadata.
  ///
  /// An <i>encryption context</i> is a collection of non-secret key-value pairs
  /// that represent additional authenticated data. When you use an encryption
  /// context to encrypt data, you must specify the same (an exact
  /// case-sensitive match) encryption context to decrypt the data. An
  /// encryption context is supported only on operations with symmetric
  /// encryption KMS keys. On operations with symmetric encryption KMS keys, an
  /// encryption context is optional, but it is strongly recommended.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/encrypt_context.html">Encryption
  /// context</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [dryRun] :
  /// Checks if your request will succeed. <code>DryRun</code> is an optional
  /// parameter.
  ///
  /// To learn more about how to use this parameter, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/testing-permissions.html">Testing
  /// your permissions</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [dryRunModifiers] :
  /// Specifies the modifiers to apply to the dry run operation.
  /// <code>DryRunModifiers</code> is an optional parameter that only applies
  /// when <code>DryRun</code> is set to <code>true</code>.
  ///
  /// When set to <code>IGNORE_CIPHERTEXT</code>, KMS performs only
  /// authorization validation without ciphertext validation. This allows you to
  /// test permissions without requiring a valid ciphertext blob.
  ///
  /// To learn more about how to use this parameter, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/testing-permissions.html">Testing
  /// your permissions</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [grantTokens] :
  /// A list of grant tokens.
  ///
  /// Use a grant token when your permission to call this operation comes from a
  /// new grant that has not yet achieved <i>eventual consistency</i>. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#grant_token">Grant
  /// token</a> and <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/using-grant-token.html">Using
  /// a grant token</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [sourceEncryptionAlgorithm] :
  /// Specifies the encryption algorithm that KMS will use to decrypt the
  /// ciphertext before it is reencrypted. The default value,
  /// <code>SYMMETRIC_DEFAULT</code>, represents the algorithm used for
  /// symmetric encryption KMS keys.
  ///
  /// Specify the same algorithm that was used to encrypt the ciphertext. If you
  /// specify a different algorithm, the decrypt attempt fails.
  ///
  /// This parameter is required only when the ciphertext was encrypted under an
  /// asymmetric KMS key.
  ///
  /// Parameter [sourceEncryptionContext] :
  /// Specifies the encryption context to use to decrypt the ciphertext. Enter
  /// the same encryption context that was used to encrypt the ciphertext.
  ///
  /// An <i>encryption context</i> is a collection of non-secret key-value pairs
  /// that represent additional authenticated data. When you use an encryption
  /// context to encrypt data, you must specify the same (an exact
  /// case-sensitive match) encryption context to decrypt the data. An
  /// encryption context is supported only on operations with symmetric
  /// encryption KMS keys. On operations with symmetric encryption KMS keys, an
  /// encryption context is optional, but it is strongly recommended.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/encrypt_context.html">Encryption
  /// context</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [sourceKeyId] :
  /// Specifies the KMS key that KMS will use to decrypt the ciphertext before
  /// it is re-encrypted.
  ///
  /// Enter a key ID of the KMS key that was used to encrypt the ciphertext. If
  /// you identify a different KMS key, the <code>ReEncrypt</code> operation
  /// throws an <code>IncorrectKeyException</code>.
  ///
  /// This parameter is required only when the ciphertext was encrypted under an
  /// asymmetric KMS key or when <code>DryRun</code> is <code>true</code> and
  /// <code>DryRunModifiers</code> is set to <code>IGNORE_CIPHERTEXT</code>. If
  /// you used a symmetric encryption KMS key, KMS can get the KMS key from
  /// metadata that it adds to the symmetric ciphertext blob. However, it is
  /// always recommended as a best practice. This practice ensures that you use
  /// the KMS key that you intend.
  ///
  /// To specify a KMS key, use its key ID, key ARN, alias name, or alias ARN.
  /// When using an alias name, prefix it with <code>"alias/"</code>. To specify
  /// a KMS key in a different Amazon Web Services account, you should use the
  /// key ARN or alias ARN.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Alias name: <code>alias/ExampleAlias</code>
  /// </li>
  /// <li>
  /// Alias ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:alias/ExampleAlias</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>. To get the alias name and alias ARN, use
  /// <a>ListAliases</a>.
  Future<ReEncryptResponse> reEncrypt({
    required String destinationKeyId,
    Uint8List? ciphertextBlob,
    EncryptionAlgorithmSpec? destinationEncryptionAlgorithm,
    Map<String, String>? destinationEncryptionContext,
    bool? dryRun,
    List<DryRunModifierType>? dryRunModifiers,
    List<String>? grantTokens,
    EncryptionAlgorithmSpec? sourceEncryptionAlgorithm,
    Map<String, String>? sourceEncryptionContext,
    String? sourceKeyId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.ReEncrypt'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'DestinationKeyId': destinationKeyId,
        if (ciphertextBlob != null)
          'CiphertextBlob': base64Encode(ciphertextBlob),
        if (destinationEncryptionAlgorithm != null)
          'DestinationEncryptionAlgorithm':
              destinationEncryptionAlgorithm.value,
        if (destinationEncryptionContext != null)
          'DestinationEncryptionContext': destinationEncryptionContext,
        if (dryRun != null) 'DryRun': dryRun,
        if (dryRunModifiers != null)
          'DryRunModifiers': dryRunModifiers.map((e) => e.value).toList(),
        if (grantTokens != null) 'GrantTokens': grantTokens,
        if (sourceEncryptionAlgorithm != null)
          'SourceEncryptionAlgorithm': sourceEncryptionAlgorithm.value,
        if (sourceEncryptionContext != null)
          'SourceEncryptionContext': sourceEncryptionContext,
        if (sourceKeyId != null) 'SourceKeyId': sourceKeyId,
      },
    );

    return ReEncryptResponse.fromJson(jsonResponse.body);
  }

  /// Replicates a multi-Region key into the specified Region. This operation
  /// creates a multi-Region replica key based on a multi-Region primary key in
  /// a different Region of the same Amazon Web Services partition. You can
  /// create multiple replicas of a primary key, but each must be in a different
  /// Region. To create a multi-Region primary key, use the <a>CreateKey</a>
  /// operation.
  ///
  /// This operation supports <i>multi-Region keys</i>, an KMS feature that lets
  /// you create multiple interoperable KMS keys in different Amazon Web
  /// Services Regions. Because these KMS keys have the same key ID, key
  /// material, and other metadata, you can use them interchangeably to encrypt
  /// data in one Amazon Web Services Region and decrypt it in a different
  /// Amazon Web Services Region without re-encrypting the data or making a
  /// cross-Region call. For more information about multi-Region keys, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-overview.html">Multi-Region
  /// keys in KMS</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// A <i>replica key</i> is a fully-functional KMS key that can be used
  /// independently of its primary and peer replica keys. A primary key and its
  /// replica keys share properties that make them interoperable. They have the
  /// same <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-id">key
  /// ID</a> and key material. They also have the same key spec, key usage, key
  /// material origin, and automatic key rotation status. KMS automatically
  /// synchronizes these shared properties among related multi-Region keys. All
  /// other properties of a replica key can differ, including its <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-policies.html">key
  /// policy</a>, <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/tagging-keys.html">tags</a>,
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-alias.html">aliases</a>,
  /// and <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">key
  /// state</a>. KMS pricing and quotas for KMS keys apply to each primary key
  /// and replica key.
  ///
  /// When this operation completes, the new replica key has a transient key
  /// state of <code>Creating</code>. This key state changes to
  /// <code>Enabled</code> (or <code>PendingImport</code>) after a few seconds
  /// when the process of creating the new replica key is complete. While the
  /// key state is <code>Creating</code>, you can manage key, but you cannot yet
  /// use it in cryptographic operations. If you are creating and using the
  /// replica key programmatically, retry on
  /// <code>KMSInvalidStateException</code> or call <code>DescribeKey</code> to
  /// check its <code>KeyState</code> value before using it. For details about
  /// the <code>Creating</code> key state, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// You cannot create more than one replica of a primary key in any Region. If
  /// the Region already includes a replica of the key you're trying to
  /// replicate, <code>ReplicateKey</code> returns an
  /// <code>AlreadyExistsException</code> error. If the key state of the
  /// existing replica is <code>PendingDeletion</code>, you can cancel the
  /// scheduled key deletion (<a>CancelKeyDeletion</a>) or wait for the key to
  /// be deleted. The new replica key you create will have the same <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-overview.html#mrk-sync-properties">shared
  /// properties</a> as the original replica key.
  ///
  /// The CloudTrail log of a <code>ReplicateKey</code> operation records a
  /// <code>ReplicateKey</code> operation in the primary key's Region and a
  /// <a>CreateKey</a> operation in the replica key's Region.
  ///
  /// If you replicate a multi-Region primary key with imported key material,
  /// the replica key is created with no key material. You must import the same
  /// key material that you imported into the primary key.
  ///
  /// To convert a replica key to a primary key, use the
  /// <a>UpdatePrimaryRegion</a> operation.
  /// <note>
  /// <code>ReplicateKey</code> uses different default values for the
  /// <code>KeyPolicy</code> and <code>Tags</code> parameters than those used in
  /// the KMS console. For details, see the parameter descriptions.
  /// </note>
  /// <b>Cross-account use</b>: No. You cannot use this operation to create a
  /// replica key in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>:
  ///
  /// <ul>
  /// <li>
  /// <code>kms:ReplicateKey</code> on the primary key (in the primary key's
  /// Region). Include this permission in the primary key's key policy.
  /// </li>
  /// <li>
  /// <code>kms:CreateKey</code> in an IAM policy in the replica Region.
  /// </li>
  /// <li>
  /// To use the <code>Tags</code> parameter, <code>kms:TagResource</code> in an
  /// IAM policy in the replica Region.
  /// </li>
  /// </ul>
  /// <b>Related operations</b>
  ///
  /// <ul>
  /// <li>
  /// <a>CreateKey</a>
  /// </li>
  /// <li>
  /// <a>UpdatePrimaryRegion</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [AlreadyExistsException].
  /// May throw [DisabledException].
  /// May throw [InvalidArnException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [LimitExceededException].
  /// May throw [MalformedPolicyDocumentException].
  /// May throw [NotFoundException].
  /// May throw [TagException].
  /// May throw [UnsupportedOperationException].
  ///
  /// Parameter [keyId] :
  /// Identifies the multi-Region primary key that is being replicated. To
  /// determine whether a KMS key is a multi-Region primary key, use the
  /// <a>DescribeKey</a> operation to check the value of the
  /// <code>MultiRegionKeyType</code> property.
  ///
  /// Specify the key ID or key ARN of a multi-Region primary key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>mrk-1234abcd12ab34cd56ef1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/mrk-1234abcd12ab34cd56ef1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  ///
  /// Parameter [replicaRegion] :
  /// The Region ID of the Amazon Web Services Region for this replica key.
  ///
  /// Enter the Region ID, such as <code>us-east-1</code> or
  /// <code>ap-southeast-2</code>. For a list of Amazon Web Services Regions in
  /// which KMS is supported, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/kms.html#kms_region">KMS
  /// service endpoints</a> in the <i>Amazon Web Services General Reference</i>.
  ///
  /// The replica must be in a different Amazon Web Services Region than its
  /// primary key and other replicas of that primary key, but in the same Amazon
  /// Web Services partition. KMS must be available in the replica Region. If
  /// the Region is not enabled by default, the Amazon Web Services account must
  /// be enabled in the Region. For information about Amazon Web Services
  /// partitions, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">Amazon
  /// Resource Names (ARNs)</a> in the <i>Amazon Web Services General
  /// Reference</i>. For information about enabling and disabling Regions, see
  /// <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/rande-manage.html#rande-manage-enable">Enabling
  /// a Region</a> and <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/rande-manage.html#rande-manage-disable">Disabling
  /// a Region</a> in the <i>Amazon Web Services General Reference</i>.
  ///
  /// Parameter [bypassPolicyLockoutSafetyCheck] :
  /// Skips ("bypasses") the key policy lockout safety check. The default value
  /// is false.
  /// <important>
  /// Setting this value to true increases the risk that the KMS key becomes
  /// unmanageable. Do not set this value to true indiscriminately.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-policy-default.html#prevent-unmanageable-key">Default
  /// key policy</a> in the <i>Key Management Service Developer Guide</i>.
  /// </important>
  /// Use this parameter only when you intend to prevent the principal that is
  /// making the request from making a subsequent <a
  /// href="https://docs.aws.amazon.com/kms/latest/APIReference/API_PutKeyPolicy.html">PutKeyPolicy</a>
  /// request on the KMS key.
  ///
  /// Parameter [description] :
  /// A description of the KMS key. The default value is an empty string (no
  /// description).
  /// <important>
  /// Do not include confidential or sensitive information in this field. This
  /// field may be displayed in plaintext in CloudTrail logs and other output.
  /// </important>
  /// The description is not a shared property of multi-Region keys. You can
  /// specify the same description or a different description for each key in a
  /// set of related multi-Region keys. KMS does not synchronize this property.
  ///
  /// Parameter [policy] :
  /// The key policy to attach to the KMS key. This parameter is optional. If
  /// you do not provide a key policy, KMS attaches the <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-policy-default.html">default
  /// key policy</a> to the KMS key.
  ///
  /// The key policy is not a shared property of multi-Region keys. You can
  /// specify the same key policy or a different key policy for each key in a
  /// set of related multi-Region keys. KMS does not synchronize this property.
  ///
  /// If you provide a key policy, it must meet the following criteria:
  ///
  /// <ul>
  /// <li>
  /// The key policy must allow the calling principal to make a subsequent
  /// <code>PutKeyPolicy</code> request on the KMS key. This reduces the risk
  /// that the KMS key becomes unmanageable. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-policy-default.html#prevent-unmanageable-key">Default
  /// key policy</a> in the <i>Key Management Service Developer Guide</i>. (To
  /// omit this condition, set <code>BypassPolicyLockoutSafetyCheck</code> to
  /// true.)
  /// </li>
  /// <li>
  /// Each statement in the key policy must contain one or more principals. The
  /// principals in the key policy must exist and be visible to KMS. When you
  /// create a new Amazon Web Services principal, you might need to enforce a
  /// delay before including the new principal in a key policy because the new
  /// principal might not be immediately visible to KMS. For more information,
  /// see <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/troubleshoot_general.html#troubleshoot_general_eventual-consistency">Changes
  /// that I make are not always immediately visible</a> in the <i>Amazon Web
  /// Services Identity and Access Management User Guide</i>.
  /// </li>
  /// </ul>
  /// A key policy document can include only the following characters:
  ///
  /// <ul>
  /// <li>
  /// Printable ASCII characters from the space character (<code>\u0020</code>)
  /// through the end of the ASCII character range.
  /// </li>
  /// <li>
  /// Printable characters in the Basic Latin and Latin-1 Supplement character
  /// set (through <code>\u00FF</code>).
  /// </li>
  /// <li>
  /// The tab (<code>\u0009</code>), line feed (<code>\u000A</code>), and
  /// carriage return (<code>\u000D</code>) special characters
  /// </li>
  /// </ul>
  /// For information about key policies, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-policies.html">Key
  /// policies in KMS</a> in the <i>Key Management Service Developer Guide</i>.
  /// For help writing and formatting a JSON policy document, see the <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies.html">IAM
  /// JSON Policy Reference</a> in the <i> <i>Identity and Access Management
  /// User Guide</i> </i>.
  ///
  /// Parameter [tags] :
  /// Assigns one or more tags to the replica key. Use this parameter to tag the
  /// KMS key when it is created. To tag an existing KMS key, use the
  /// <a>TagResource</a> operation.
  /// <important>
  /// Do not include confidential or sensitive information in this field. This
  /// field may be displayed in plaintext in CloudTrail logs and other output.
  /// </important> <note>
  /// Tagging or untagging a KMS key can allow or deny permission to the KMS
  /// key. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/abac.html">ABAC
  /// for KMS</a> in the <i>Key Management Service Developer Guide</i>.
  /// </note>
  /// To use this parameter, you must have <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:TagResource</a>
  /// permission in an IAM policy.
  ///
  /// Tags are not a shared property of multi-Region keys. You can specify the
  /// same tags or different tags for each key in a set of related multi-Region
  /// keys. KMS does not synchronize this property.
  ///
  /// Each tag consists of a tag key and a tag value. Both the tag key and the
  /// tag value are required, but the tag value can be an empty (null) string.
  /// You cannot have more than one tag on a KMS key with the same tag key. If
  /// you specify an existing tag key with a different tag value, KMS replaces
  /// the current tag value with the specified one.
  ///
  /// When you add tags to an Amazon Web Services resource, Amazon Web Services
  /// generates a cost allocation report with usage and costs aggregated by
  /// tags. Tags can also be used to control access to a KMS key. For details,
  /// see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/tagging-keys.html">Tags
  /// in KMS</a>.
  Future<ReplicateKeyResponse> replicateKey({
    required String keyId,
    required String replicaRegion,
    bool? bypassPolicyLockoutSafetyCheck,
    String? description,
    String? policy,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.ReplicateKey'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        'ReplicaRegion': replicaRegion,
        if (bypassPolicyLockoutSafetyCheck != null)
          'BypassPolicyLockoutSafetyCheck': bypassPolicyLockoutSafetyCheck,
        if (description != null) 'Description': description,
        if (policy != null) 'Policy': policy,
        if (tags != null) 'Tags': tags,
      },
    );

    return ReplicateKeyResponse.fromJson(jsonResponse.body);
  }

  /// Deletes a grant. Typically, you retire a grant when you no longer need its
  /// permissions. To identify the grant to retire, use a <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#grant_token">grant
  /// token</a>, or both the grant ID and a key identifier (key ID or key ARN)
  /// of the KMS key. The <a>CreateGrant</a> operation returns both values.
  ///
  /// This operation can be called by the <i>retiring principal</i> for a grant,
  /// by the <i>grantee principal</i> if the grant allows the
  /// <code>RetireGrant</code> operation, and by the Amazon Web Services account
  /// in which the grant is created. It can also be called by principals to whom
  /// permission for retiring a grant is delegated.
  ///
  /// For detailed information about grants, including grant terminology, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html">Grants
  /// in KMS</a> in the <i> <i>Key Management Service Developer Guide</i> </i>.
  /// For examples of creating grants in several programming languages, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/example_kms_CreateGrant_section.html">Use
  /// CreateGrant with an Amazon Web Services SDK or CLI</a>.
  ///
  /// <b>Cross-account use</b>: Yes. You can retire a grant on a KMS key in a
  /// different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: Permission to retire a grant is determined
  /// primarily by the grant. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grant-delete.html">Retiring
  /// and revoking grants</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>CreateGrant</a>
  /// </li>
  /// <li>
  /// <a>ListGrants</a>
  /// </li>
  /// <li>
  /// <a>ListRetirableGrants</a>
  /// </li>
  /// <li>
  /// <a>RevokeGrant</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [DryRunOperationException].
  /// May throw [InvalidArnException].
  /// May throw [InvalidGrantIdException].
  /// May throw [InvalidGrantTokenException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [dryRun] :
  /// Checks if your request will succeed. <code>DryRun</code> is an optional
  /// parameter.
  ///
  /// To learn more about how to use this parameter, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/testing-permissions.html">Testing
  /// your permissions</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [grantId] :
  /// Identifies the grant to retire. To get the grant ID, use
  /// <a>CreateGrant</a>, <a>ListGrants</a>, or <a>ListRetirableGrants</a>.
  ///
  /// <ul>
  /// <li>
  /// Grant ID Example -
  /// 0123456789012345678901234567890123456789012345678901234567890123
  /// </li>
  /// </ul>
  ///
  /// Parameter [grantToken] :
  /// Identifies the grant to be retired. You can use a grant token to identify
  /// a new grant even before it has achieved eventual consistency.
  ///
  /// Only the <a>CreateGrant</a> operation returns a grant token. For details,
  /// see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#grant_token">Grant
  /// token</a> and <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#terms-eventual-consistency">Eventual
  /// consistency</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [keyId] :
  /// The key ARN KMS key associated with the grant. To find the key ARN, use
  /// the <a>ListKeys</a> operation.
  ///
  /// For example:
  /// <code>arn:aws:kms:us-east-2:444455556666:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  Future<void> retireGrant({
    bool? dryRun,
    String? grantId,
    String? grantToken,
    String? keyId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.RetireGrant'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (dryRun != null) 'DryRun': dryRun,
        if (grantId != null) 'GrantId': grantId,
        if (grantToken != null) 'GrantToken': grantToken,
        if (keyId != null) 'KeyId': keyId,
      },
    );
  }

  /// Deletes the specified grant. You revoke a grant to terminate the
  /// permissions that the grant allows. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grant-delete.html">Retiring
  /// and revoking grants</a> in the <i> <i>Key Management Service Developer
  /// Guide</i> </i>.
  ///
  /// When you create, retire, or revoke a grant, there might be a brief delay,
  /// usually less than five minutes, until the grant is available throughout
  /// KMS. This state is known as <i>eventual consistency</i>. For details, see
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#terms-eventual-consistency">Eventual
  /// consistency</a> in the <i> <i>Key Management Service Developer Guide</i>
  /// </i>.
  ///
  /// For detailed information about grants, including grant terminology, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html">Grants
  /// in KMS</a> in the <i> <i>Key Management Service Developer Guide</i> </i>.
  /// For examples of creating grants in several programming languages, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/example_kms_CreateGrant_section.html">Use
  /// CreateGrant with an Amazon Web Services SDK or CLI</a>.
  ///
  /// <b>Cross-account use</b>: Yes. To perform this operation on a KMS key in a
  /// different Amazon Web Services account, specify the key ARN in the value of
  /// the <code>KeyId</code> parameter.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:RevokeGrant</a>
  /// (key policy).
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>CreateGrant</a>
  /// </li>
  /// <li>
  /// <a>ListGrants</a>
  /// </li>
  /// <li>
  /// <a>ListRetirableGrants</a>
  /// </li>
  /// <li>
  /// <a>RetireGrant</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [DryRunOperationException].
  /// May throw [InvalidArnException].
  /// May throw [InvalidGrantIdException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [grantId] :
  /// Identifies the grant to revoke. To get the grant ID, use
  /// <a>CreateGrant</a>, <a>ListGrants</a>, or <a>ListRetirableGrants</a>.
  ///
  /// Parameter [keyId] :
  /// A unique identifier for the KMS key associated with the grant. To get the
  /// key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  ///
  /// Specify the key ID or key ARN of the KMS key. To specify a KMS key in a
  /// different Amazon Web Services account, you must use the key ARN.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  ///
  /// Parameter [dryRun] :
  /// Checks if your request will succeed. <code>DryRun</code> is an optional
  /// parameter.
  ///
  /// To learn more about how to use this parameter, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/testing-permissions.html">Testing
  /// your permissions</a> in the <i>Key Management Service Developer Guide</i>.
  Future<void> revokeGrant({
    required String grantId,
    required String keyId,
    bool? dryRun,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.RevokeGrant'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'GrantId': grantId,
        'KeyId': keyId,
        if (dryRun != null) 'DryRun': dryRun,
      },
    );
  }

  /// Immediately initiates rotation of the key material of the specified
  /// symmetric encryption KMS key.
  ///
  /// You can perform <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/rotating-keys-on-demand.html">on-demand
  /// rotation</a> of the key material in customer managed KMS keys, regardless
  /// of whether or not <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/rotating-keys-enable-disable.html">automatic
  /// key rotation</a> is enabled. On-demand rotations do not change existing
  /// automatic rotation schedules. For example, consider a KMS key that has
  /// automatic key rotation enabled with a rotation period of 730 days. If the
  /// key is scheduled to automatically rotate on April 14, 2024, and you
  /// perform an on-demand rotation on April 10, 2024, the key will
  /// automatically rotate, as scheduled, on April 14, 2024 and every 730 days
  /// thereafter.
  /// <note>
  /// You can perform on-demand key rotation a <b>maximum of 25 times</b> per
  /// KMS key. You can use the KMS console to view the number of remaining
  /// on-demand rotations available for a KMS key.
  /// </note>
  /// You can use <a>GetKeyRotationStatus</a> to identify any in progress
  /// on-demand rotations. You can use <a>ListKeyRotations</a> to identify the
  /// date that completed on-demand rotations were performed. You can monitor
  /// rotation of the key material for your KMS keys in CloudTrail and Amazon
  /// CloudWatch.
  ///
  /// On-demand key rotation is supported only on symmetric encryption KMS keys.
  /// You cannot perform on-demand rotation of <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html">asymmetric
  /// KMS keys</a>, <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/hmac.html">HMAC
  /// KMS keys</a>, or KMS keys in a <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html">custom
  /// key store</a>. When you initiate on-demand key rotation on a symmetric
  /// encryption KMS key with imported key material, you must have already
  /// imported <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys-import-key-material.html">new
  /// key material</a> and that key material's state should be
  /// <code>PENDING_ROTATION</code>. Use the <code>ListKeyRotations</code>
  /// operation to check the state of all key materials associated with a KMS
  /// key. To perform on-demand rotation of a set of related <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/rotate-keys.html#multi-region-rotate">multi-Region
  /// keys</a>, import new key material in the primary Region key, import the
  /// same key material in each replica Region key, and invoke the on-demand
  /// rotation on the primary Region key.
  ///
  /// You cannot initiate on-demand rotation of <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-key">Amazon
  /// Web Services managed KMS keys</a>. KMS always rotates the key material of
  /// Amazon Web Services managed keys every year. Rotation of <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-owned-key">Amazon
  /// Web Services owned KMS keys</a> is managed by the Amazon Web Services
  /// service that owns the key.
  ///
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a KMS
  /// key in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:RotateKeyOnDemand</a>
  /// (key policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>EnableKeyRotation</a>
  /// </li>
  /// <li>
  /// <a>DisableKeyRotation</a>
  /// </li>
  /// <li>
  /// <a>GetKeyRotationStatus</a>
  /// </li>
  /// <li>
  /// <a>ImportKeyMaterial</a>
  /// </li>
  /// <li>
  /// <a>ListKeyRotations</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [ConflictException].
  /// May throw [DependencyTimeoutException].
  /// May throw [DisabledException].
  /// May throw [InvalidArnException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [LimitExceededException].
  /// May throw [NotFoundException].
  /// May throw [UnsupportedOperationException].
  ///
  /// Parameter [keyId] :
  /// Identifies a symmetric encryption KMS key. You cannot perform on-demand
  /// rotation of <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html">asymmetric
  /// KMS keys</a>, <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/hmac.html">HMAC
  /// KMS keys</a>, multi-Region KMS keys with <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/importing-keys.html">imported
  /// key material</a>, or KMS keys in a <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html">custom
  /// key store</a>. To perform on-demand rotation of a set of related <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/rotate-keys.html#multi-region-rotate">multi-Region
  /// keys</a>, invoke the on-demand rotation on the primary key.
  ///
  /// Specify the key ID or key ARN of the KMS key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  Future<RotateKeyOnDemandResponse> rotateKeyOnDemand({
    required String keyId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.RotateKeyOnDemand'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
      },
    );

    return RotateKeyOnDemandResponse.fromJson(jsonResponse.body);
  }

  /// Schedules the deletion of a KMS key. By default, KMS applies a waiting
  /// period of 30 days, but you can specify a waiting period of 7-30 days. When
  /// this operation is successful, the key state of the KMS key changes to
  /// <code>PendingDeletion</code> and the key can't be used in any
  /// cryptographic operations. It remains in this state for the duration of the
  /// waiting period. Before the waiting period ends, you can use
  /// <a>CancelKeyDeletion</a> to cancel the deletion of the KMS key. After the
  /// waiting period ends, KMS deletes the KMS key, its key material, and all
  /// KMS data associated with it, including all aliases that refer to it.
  /// <important>
  /// Deleting a KMS key is a destructive and potentially dangerous operation.
  /// When a KMS key is deleted, all data that was encrypted under the KMS key
  /// is unrecoverable. (The only exception is a <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-delete.html">multi-Region
  /// replica key</a>, or an <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/deleting-keys.html#import-delete-key">asymmetric
  /// or HMAC KMS key with imported key material</a>.) To prevent the use of a
  /// KMS key without deleting it, use <a>DisableKey</a>.
  /// </important>
  /// You can schedule the deletion of a multi-Region primary key and its
  /// replica keys at any time. However, KMS will not delete a multi-Region
  /// primary key with existing replica keys. If you schedule the deletion of a
  /// primary key with replicas, its key state changes to
  /// <code>PendingReplicaDeletion</code> and it cannot be replicated or used in
  /// cryptographic operations. This status can continue indefinitely. When the
  /// last of its replicas keys is deleted (not just scheduled), the key state
  /// of the primary key changes to <code>PendingDeletion</code> and its waiting
  /// period (<code>PendingWindowInDays</code>) begins. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/deleting-keys.html#deleting-mrks">Deleting
  /// multi-Region keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// When KMS <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/deleting-keys.html#delete-cmk-keystore">deletes
  /// a KMS key from an CloudHSM key store</a>, it makes a best effort to delete
  /// the associated key material from the associated CloudHSM cluster. However,
  /// you might need to manually <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/fix-keystore.html#fix-keystore-orphaned-key">delete
  /// the orphaned key material</a> from the cluster and its backups. <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/deleting-keys.html#delete-xks-key">Deleting
  /// a KMS key from an external key store</a> has no effect on the associated
  /// external key. However, for both types of custom key stores, deleting a KMS
  /// key is destructive and irreversible. You cannot decrypt ciphertext
  /// encrypted under the KMS key by using only its associated external key or
  /// CloudHSM key. Also, you cannot recreate a KMS key in an external key store
  /// by creating a new KMS key with the same key material.
  ///
  /// For more information about scheduling a KMS key for deletion, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/deleting-keys.html">Deleting
  /// KMS keys</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a KMS
  /// key in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: kms:ScheduleKeyDeletion (key policy)
  ///
  /// <b>Related operations</b>
  ///
  /// <ul>
  /// <li>
  /// <a>CancelKeyDeletion</a>
  /// </li>
  /// <li>
  /// <a>DisableKey</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [InvalidArnException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [keyId] :
  /// The unique identifier of the KMS key to delete.
  ///
  /// Specify the key ID or key ARN of the KMS key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  ///
  /// Parameter [pendingWindowInDays] :
  /// The waiting period, specified in number of days. After the waiting period
  /// ends, KMS deletes the KMS key.
  ///
  /// If the KMS key is a multi-Region primary key with replica keys, the
  /// waiting period begins when the last of its replica keys is deleted.
  /// Otherwise, the waiting period begins immediately.
  ///
  /// This value is optional. If you include a value, it must be between 7 and
  /// 30, inclusive. If you do not include a value, it defaults to 30. You can
  /// use the <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/conditions-kms.html#conditions-kms-schedule-key-deletion-pending-window-in-days">
  /// <code>kms:ScheduleKeyDeletionPendingWindowInDays</code> </a> condition key
  /// to further constrain the values that principals can specify in the
  /// <code>PendingWindowInDays</code> parameter.
  Future<ScheduleKeyDeletionResponse> scheduleKeyDeletion({
    required String keyId,
    int? pendingWindowInDays,
  }) async {
    _s.validateNumRange(
      'pendingWindowInDays',
      pendingWindowInDays,
      1,
      365,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.ScheduleKeyDeletion'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        if (pendingWindowInDays != null)
          'PendingWindowInDays': pendingWindowInDays,
      },
    );

    return ScheduleKeyDeletionResponse.fromJson(jsonResponse.body);
  }

  /// Creates a <a
  /// href="https://en.wikipedia.org/wiki/Digital_signature">digital
  /// signature</a> for a message or message digest by using the private key in
  /// an asymmetric signing KMS key. To verify the signature, use the
  /// <a>Verify</a> operation, or use the public key in the same asymmetric KMS
  /// key outside of KMS. For information about asymmetric KMS keys, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html">Asymmetric
  /// KMS keys</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Digital signatures are generated and verified by using asymmetric key
  /// pair, such as an RSA, ECC, or ML-DSA pair that is represented by an
  /// asymmetric KMS key. The key owner (or an authorized user) uses their
  /// private key to sign a message. Anyone with the public key can verify that
  /// the message was signed with that particular private key and that the
  /// message hasn't changed since it was signed.
  ///
  /// To use the <code>Sign</code> operation, provide the following information:
  ///
  /// <ul>
  /// <li>
  /// Use the <code>KeyId</code> parameter to identify an asymmetric KMS key
  /// with a <code>KeyUsage</code> value of <code>SIGN_VERIFY</code>. To get the
  /// <code>KeyUsage</code> value of a KMS key, use the <a>DescribeKey</a>
  /// operation. The caller must have <code>kms:Sign</code> permission on the
  /// KMS key.
  /// </li>
  /// <li>
  /// Use the <code>Message</code> parameter to specify the message or message
  /// digest to sign. You can submit messages of up to 4096 bytes. To sign a
  /// larger message, generate a hash digest of the message, and then provide
  /// the hash digest in the <code>Message</code> parameter. To indicate whether
  /// the message is a full message, a digest, or an ML-DSA EXTERNAL_MU, use the
  /// <code>MessageType</code> parameter.
  /// </li>
  /// <li>
  /// Choose a signing algorithm that is compatible with the KMS key.
  /// </li>
  /// </ul> <important>
  /// When signing a message, be sure to record the KMS key and the signing
  /// algorithm. This information is required to verify the signature.
  /// </important> <note>
  /// Best practices recommend that you limit the time during which any
  /// signature is effective. This deters an attack where the actor uses a
  /// signed message to establish validity repeatedly or long after the message
  /// is superseded. Signatures do not include a timestamp, but you can include
  /// a timestamp in the signed message to help you detect when its time to
  /// refresh the signature.
  /// </note>
  /// To verify the signature that this operation generates, use the
  /// <a>Verify</a> operation. Or use the <a>GetPublicKey</a> operation to
  /// download the public key and then use the public key to verify the
  /// signature outside of KMS.
  ///
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: Yes. To perform this operation with a KMS key in
  /// a different Amazon Web Services account, specify the key ARN or alias ARN
  /// in the value of the <code>KeyId</code> parameter.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:Sign</a>
  /// (key policy)
  ///
  /// <b>Related operations</b>: <a>Verify</a>
  ///
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [DisabledException].
  /// May throw [DryRunOperationException].
  /// May throw [InvalidGrantTokenException].
  /// May throw [InvalidKeyUsageException].
  /// May throw [KeyUnavailableException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [keyId] :
  /// Identifies an asymmetric KMS key. KMS uses the private key in the
  /// asymmetric KMS key to sign the message. The <code>KeyUsage</code> type of
  /// the KMS key must be <code>SIGN_VERIFY</code>. To find the
  /// <code>KeyUsage</code> of a KMS key, use the <a>DescribeKey</a> operation.
  ///
  /// To specify a KMS key, use its key ID, key ARN, alias name, or alias ARN.
  /// When using an alias name, prefix it with <code>"alias/"</code>. To specify
  /// a KMS key in a different Amazon Web Services account, you must use the key
  /// ARN or alias ARN.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Alias name: <code>alias/ExampleAlias</code>
  /// </li>
  /// <li>
  /// Alias ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:alias/ExampleAlias</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>. To get the alias name and alias ARN, use
  /// <a>ListAliases</a>.
  ///
  /// Parameter [message] :
  /// Specifies the message or message digest to sign. Messages can be 0-4096
  /// bytes. To sign a larger message, provide a message digest.
  ///
  /// If you provide a message digest, use the <code>DIGEST</code> value of
  /// <code>MessageType</code> to prevent the digest from being hashed again
  /// while signing.
  ///
  /// Parameter [signingAlgorithm] :
  /// Specifies the signing algorithm to use when signing the message.
  ///
  /// Choose an algorithm that is compatible with the type and size of the
  /// specified asymmetric KMS key. When signing with RSA key pairs, RSASSA-PSS
  /// algorithms are preferred. We include RSASSA-PKCS1-v1_5 algorithms for
  /// compatibility with existing applications.
  ///
  /// Parameter [dryRun] :
  /// Checks if your request will succeed. <code>DryRun</code> is an optional
  /// parameter.
  ///
  /// To learn more about how to use this parameter, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/testing-permissions.html">Testing
  /// your permissions</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [grantTokens] :
  /// A list of grant tokens.
  ///
  /// Use a grant token when your permission to call this operation comes from a
  /// new grant that has not yet achieved <i>eventual consistency</i>. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#grant_token">Grant
  /// token</a> and <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/using-grant-token.html">Using
  /// a grant token</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [messageType] :
  /// Tells KMS whether the value of the <code>Message</code> parameter should
  /// be hashed as part of the signing algorithm. Use <code>RAW</code> for
  /// unhashed messages; use <code>DIGEST</code> for message digests, which are
  /// already hashed; use <code>EXTERNAL_MU</code> for 64-byte representative μ
  /// used in ML-DSA signing as defined in NIST FIPS 204 Section 6.2.
  ///
  /// When the value of <code>MessageType</code> is <code>RAW</code>, KMS uses
  /// the standard signing algorithm, which begins with a hash function. When
  /// the value is <code>DIGEST</code>, KMS skips the hashing step in the
  /// signing algorithm. When the value is <code>EXTERNAL_MU</code> KMS skips
  /// the concatenated hashing of the public key hash and the message done in
  /// the ML-DSA signing algorithm.
  /// <important>
  /// Use the <code>DIGEST</code> or <code>EXTERNAL_MU</code> value only when
  /// the value of the <code>Message</code> parameter is a message digest. If
  /// you use the <code>DIGEST</code> value with an unhashed message, the
  /// security of the signing operation can be compromised.
  /// </important>
  /// When using ECC_NIST_EDWARDS25519 KMS keys:
  ///
  /// <ul>
  /// <li>
  /// ED25519_SHA_512 signing algorithm requires KMS
  /// <code>MessageType:RAW</code>
  /// </li>
  /// <li>
  /// ED25519_PH_SHA_512 signing algorithm requires KMS
  /// <code>MessageType:DIGEST</code>
  /// </li>
  /// </ul> <important>
  /// When you specify the ED25519_PH_SHA_512 signing algorithm with
  /// <code>MessageType:DIGEST</code>, KMS still performs the SHA-512 prehash
  /// described in <a
  /// href="https://nvlpubs.nist.gov/nistpubs/FIPS/NIST.FIPS.186-5.pdf#page=39">Step
  /// 1 of Section 7.8.1 in FIPS 186-5</a>. This means the input is hashed
  /// twice: once by you and once by KMS.
  /// </important>
  /// When the value of <code>MessageType</code> is <code>DIGEST</code>, the
  /// length of the <code>Message</code> value must match the length of hashed
  /// messages for the specified signing algorithm.
  ///
  /// When the value of <code>MessageType</code> is <code>EXTERNAL_MU</code> the
  /// length of the <code>Message</code> value must be 64 bytes.
  ///
  /// You can submit a message digest and omit the <code>MessageType</code> or
  /// specify <code>RAW</code> so the digest is hashed again while signing.
  /// However, this can cause verification failures when verifying with a system
  /// that assumes a single hash.
  ///
  /// The hashing algorithm that <code>Sign</code> uses is based on the
  /// <code>SigningAlgorithm</code> value.
  ///
  /// <ul>
  /// <li>
  /// Signing algorithms that end in SHA_256 use the SHA_256 hashing algorithm.
  /// </li>
  /// <li>
  /// Signing algorithms that end in SHA_384 use the SHA_384 hashing algorithm.
  /// </li>
  /// <li>
  /// Signing algorithms that end in SHA_512 use the SHA_512 hashing algorithm.
  /// </li>
  /// <li>
  /// Signing algorithms that end in SHAKE_256 use the SHAKE_256 hashing
  /// algorithm.
  /// </li>
  /// <li>
  /// SM2DSA uses the SM3 hashing algorithm. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/offline-operations.html#key-spec-sm-offline-verification">Offline
  /// verification with SM2 key pairs</a>.
  /// </li>
  /// </ul>
  Future<SignResponse> sign({
    required String keyId,
    required Uint8List message,
    required SigningAlgorithmSpec signingAlgorithm,
    bool? dryRun,
    List<String>? grantTokens,
    MessageType? messageType,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.Sign'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        'Message': base64Encode(message),
        'SigningAlgorithm': signingAlgorithm.value,
        if (dryRun != null) 'DryRun': dryRun,
        if (grantTokens != null) 'GrantTokens': grantTokens,
        if (messageType != null) 'MessageType': messageType.value,
      },
    );

    return SignResponse.fromJson(jsonResponse.body);
  }

  /// Adds or edits tags on a <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#customer-mgn-key">customer
  /// managed key</a>.
  /// <note>
  /// Tagging or untagging a KMS key can allow or deny permission to the KMS
  /// key. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/abac.html">ABAC
  /// for KMS</a> in the <i>Key Management Service Developer Guide</i>.
  /// </note>
  /// Each tag consists of a tag key and a tag value, both of which are
  /// case-sensitive strings. The tag value can be an empty (null) string. To
  /// add a tag, specify a new tag key and a tag value. To edit a tag, specify
  /// an existing tag key and a new tag value.
  ///
  /// You can use this operation to tag a <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#customer-mgn-key">customer
  /// managed key</a>, but you cannot tag an <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-key">Amazon
  /// Web Services managed key</a>, an <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-owned-key">Amazon
  /// Web Services owned key</a>, a <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html">custom
  /// key store</a>, or an <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-alias.html">alias</a>.
  ///
  /// You can also add tags to a KMS key while creating it (<a>CreateKey</a>) or
  /// replicating it (<a>ReplicateKey</a>).
  ///
  /// For information about using tags in KMS, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/tagging-keys.html">Tagging
  /// keys</a>. For general information about tags, including the format and
  /// syntax, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html">Tagging
  /// Amazon Web Services resources</a> in the <i>Amazon Web Services General
  /// Reference</i>.
  ///
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a KMS
  /// key in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:TagResource</a>
  /// (key policy)
  ///
  /// <b>Related operations</b>
  ///
  /// <ul>
  /// <li>
  /// <a>CreateKey</a>
  /// </li>
  /// <li>
  /// <a>ListResourceTags</a>
  /// </li>
  /// <li>
  /// <a>ReplicateKey</a>
  /// </li>
  /// <li>
  /// <a>UntagResource</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [InvalidArnException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [LimitExceededException].
  /// May throw [NotFoundException].
  /// May throw [TagException].
  ///
  /// Parameter [keyId] :
  /// Identifies a customer managed key in the account and Region.
  ///
  /// Specify the key ID or key ARN of the KMS key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  ///
  /// Parameter [tags] :
  /// One or more tags. Each tag consists of a tag key and a tag value. The tag
  /// value can be an empty (null) string.
  /// <important>
  /// Do not include confidential or sensitive information in this field. This
  /// field may be displayed in plaintext in CloudTrail logs and other output.
  /// </important>
  /// You cannot have more than one tag on a KMS key with the same tag key. If
  /// you specify an existing tag key with a different tag value, KMS replaces
  /// the current tag value with the specified one.
  Future<void> tagResource({
    required String keyId,
    required List<Tag> tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.TagResource'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        'Tags': tags,
      },
    );
  }

  /// Deletes tags from a <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#customer-mgn-key">customer
  /// managed key</a>. To delete a tag, specify the tag key and the KMS key.
  /// <note>
  /// Tagging or untagging a KMS key can allow or deny permission to the KMS
  /// key. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/abac.html">ABAC
  /// for KMS</a> in the <i>Key Management Service Developer Guide</i>.
  /// </note>
  /// When it succeeds, the <code>UntagResource</code> operation doesn't return
  /// any output. Also, if the specified tag key isn't found on the KMS key, it
  /// doesn't throw an exception or return a response. To confirm that the
  /// operation worked, use the <a>ListResourceTags</a> operation.
  ///
  /// For information about using tags in KMS, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/tagging-keys.html">Tagging
  /// keys</a>. For general information about tags, including the format and
  /// syntax, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html">Tagging
  /// Amazon Web Services resources</a> in the <i>Amazon Web Services General
  /// Reference</i>.
  ///
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a KMS
  /// key in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:UntagResource</a>
  /// (key policy)
  ///
  /// <b>Related operations</b>
  ///
  /// <ul>
  /// <li>
  /// <a>CreateKey</a>
  /// </li>
  /// <li>
  /// <a>ListResourceTags</a>
  /// </li>
  /// <li>
  /// <a>ReplicateKey</a>
  /// </li>
  /// <li>
  /// <a>TagResource</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [InvalidArnException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  /// May throw [TagException].
  ///
  /// Parameter [keyId] :
  /// Identifies the KMS key from which you are removing tags.
  ///
  /// Specify the key ID or key ARN of the KMS key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  ///
  /// Parameter [tagKeys] :
  /// One or more tag keys. Specify only the tag keys, not the tag values.
  Future<void> untagResource({
    required String keyId,
    required List<String> tagKeys,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.UntagResource'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        'TagKeys': tagKeys,
      },
    );
  }

  /// Associates an existing KMS alias with a different KMS key. Each alias is
  /// associated with only one KMS key at a time, although a KMS key can have
  /// multiple aliases. The alias and the KMS key must be in the same Amazon Web
  /// Services account and Region.
  /// <note>
  /// Adding, deleting, or updating an alias can allow or deny permission to the
  /// KMS key. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/abac.html">ABAC
  /// for KMS</a> in the <i>Key Management Service Developer Guide</i>.
  /// </note>
  /// The current and new KMS key must be the same type (both symmetric or both
  /// asymmetric or both HMAC), and they must have the same key usage. This
  /// restriction prevents errors in code that uses aliases. If you must assign
  /// an alias to a different type of KMS key, use <a>DeleteAlias</a> to delete
  /// the old alias and <a>CreateAlias</a> to create a new alias.
  ///
  /// You cannot use <code>UpdateAlias</code> to change an alias name. To change
  /// an alias name, use <a>DeleteAlias</a> to delete the old alias and
  /// <a>CreateAlias</a> to create a new alias.
  ///
  /// Because an alias is not a property of a KMS key, you can create, update,
  /// and delete the aliases of a KMS key without affecting the KMS key. Also,
  /// aliases do not appear in the response from the <a>DescribeKey</a>
  /// operation. To get the aliases of all KMS keys in the account, use the
  /// <a>ListAliases</a> operation.
  ///
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a KMS
  /// key in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:UpdateAlias</a>
  /// on the alias (IAM policy).
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:UpdateAlias</a>
  /// on the current KMS key (key policy).
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:UpdateAlias</a>
  /// on the new KMS key (key policy).
  /// </li>
  /// </ul>
  /// For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-alias.html#alias-access">Controlling
  /// access to aliases</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>CreateAlias</a>
  /// </li>
  /// <li>
  /// <a>DeleteAlias</a>
  /// </li>
  /// <li>
  /// <a>ListAliases</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [LimitExceededException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [aliasName] :
  /// Identifies the alias that is changing its KMS key. This value must begin
  /// with <code>alias/</code> followed by the alias name, such as
  /// <code>alias/ExampleAlias</code>. You cannot use <code>UpdateAlias</code>
  /// to change the alias name.
  /// <important>
  /// Do not include confidential or sensitive information in this field. This
  /// field may be displayed in plaintext in CloudTrail logs and other output.
  /// </important>
  ///
  /// Parameter [targetKeyId] :
  /// Identifies the <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#customer-mgn-key">customer
  /// managed key</a> to associate with the alias. You don't have permission to
  /// associate an alias with an <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-key">Amazon
  /// Web Services managed key</a>.
  ///
  /// The KMS key must be in the same Amazon Web Services account and Region as
  /// the alias. Also, the new target KMS key must be the same type as the
  /// current target KMS key (both symmetric or both asymmetric or both HMAC)
  /// and they must have the same key usage.
  ///
  /// Specify the key ID or key ARN of the KMS key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  ///
  /// To verify that the alias is mapped to the correct KMS key, use
  /// <a>ListAliases</a>.
  Future<void> updateAlias({
    required String aliasName,
    required String targetKeyId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.UpdateAlias'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AliasName': aliasName,
        'TargetKeyId': targetKeyId,
      },
    );
  }

  /// Changes the properties of a custom key store. You can use this operation
  /// to change the properties of an CloudHSM key store or an external key
  /// store.
  ///
  /// Use the required <code>CustomKeyStoreId</code> parameter to identify the
  /// custom key store. Use the remaining optional parameters to change its
  /// properties. This operation does not return any property values. To verify
  /// the updated property values, use the <a>DescribeCustomKeyStores</a>
  /// operation.
  ///
  /// This operation is part of the custom key stores feature in KMS, which
  /// combines the convenience and extensive integration of KMS with the
  /// isolation and control of a key store that you own and manage.
  /// <important>
  /// When updating the properties of an external key store, verify that the
  /// updated settings connect your key store, via the external key store proxy,
  /// to the same external key manager as the previous settings, or to a backup
  /// or snapshot of the external key manager with the same cryptographic keys.
  /// If the updated connection settings fail, you can fix them and retry,
  /// although an extended delay might disrupt Amazon Web Services services.
  /// However, if KMS permanently loses its access to cryptographic keys,
  /// ciphertext encrypted under those keys is unrecoverable.
  /// </important> <note>
  /// For external key stores:
  ///
  /// Some external key managers provide a simpler method for updating an
  /// external key store. For details, see your external key manager
  /// documentation.
  ///
  /// When updating an external key store in the KMS console, you can upload a
  /// JSON-based proxy configuration file with the desired values. You cannot
  /// upload the proxy configuration file to the
  /// <code>UpdateCustomKeyStore</code> operation. However, you can use the file
  /// to help you determine the correct values for the
  /// <code>UpdateCustomKeyStore</code> parameters.
  /// </note>
  /// For an CloudHSM key store, you can use this operation to change the custom
  /// key store friendly name (<code>NewCustomKeyStoreName</code>), to tell KMS
  /// about a change to the <code>kmsuser</code> crypto user password
  /// (<code>KeyStorePassword</code>), or to associate the custom key store with
  /// a different, but related, CloudHSM cluster
  /// (<code>CloudHsmClusterId</code>). To update most properties of an CloudHSM
  /// key store, the <code>ConnectionState</code> of the CloudHSM key store must
  /// be <code>DISCONNECTED</code>. However, you can update the
  /// <code>CustomKeyStoreName</code> of an AWS CloudHSM key store when it is in
  /// the <code>CONNECTED</code> or <code>DISCONNECTED</code> state.
  ///
  /// For an external key store, you can use this operation to change the custom
  /// key store friendly name (<code>NewCustomKeyStoreName</code>), or to tell
  /// KMS about a change to the external key store proxy authentication
  /// credentials (<code>XksProxyAuthenticationCredential</code>), connection
  /// method (<code>XksProxyConnectivity</code>), external proxy endpoint
  /// (<code>XksProxyUriEndpoint</code>) and path
  /// (<code>XksProxyUriPath</code>). For external key stores with an
  /// <code>XksProxyConnectivity</code> of <code>VPC_ENDPOINT_SERVICE</code>,
  /// you can also update the Amazon VPC endpoint service name
  /// (<code>XksProxyVpcEndpointServiceName</code>). To update most properties
  /// of an external key store, the <code>ConnectionState</code> of the external
  /// key store must be <code>DISCONNECTED</code>. However, you can update the
  /// <code>CustomKeyStoreName</code>,
  /// <code>XksProxyAuthenticationCredential</code>, and
  /// <code>XksProxyUriPath</code> of an external key store when it is in the
  /// CONNECTED or DISCONNECTED state.
  ///
  /// If your update requires a <code>DISCONNECTED</code> state, before using
  /// <code>UpdateCustomKeyStore</code>, use the <a>DisconnectCustomKeyStore</a>
  /// operation to disconnect the custom key store. After the
  /// <code>UpdateCustomKeyStore</code> operation completes, use the
  /// <a>ConnectCustomKeyStore</a> to reconnect the custom key store. To find
  /// the <code>ConnectionState</code> of the custom key store, use the
  /// <a>DescribeCustomKeyStores</a> operation.
  ///
  ///
  ///
  /// Before updating the custom key store, verify that the new values allow KMS
  /// to connect the custom key store to its backing key store. For example,
  /// before you change the <code>XksProxyUriPath</code> value, verify that the
  /// external key store proxy is reachable at the new path.
  ///
  /// If the operation succeeds, it returns a JSON object with no properties.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a
  /// custom key store in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:UpdateCustomKeyStore</a>
  /// (IAM policy)
  ///
  /// <b>Related operations:</b>
  ///
  /// <ul>
  /// <li>
  /// <a>ConnectCustomKeyStore</a>
  /// </li>
  /// <li>
  /// <a>CreateCustomKeyStore</a>
  /// </li>
  /// <li>
  /// <a>DeleteCustomKeyStore</a>
  /// </li>
  /// <li>
  /// <a>DescribeCustomKeyStores</a>
  /// </li>
  /// <li>
  /// <a>DisconnectCustomKeyStore</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [CloudHsmClusterInvalidConfigurationException].
  /// May throw [CloudHsmClusterNotActiveException].
  /// May throw [CloudHsmClusterNotFoundException].
  /// May throw [CloudHsmClusterNotRelatedException].
  /// May throw [CustomKeyStoreInvalidStateException].
  /// May throw [CustomKeyStoreNameInUseException].
  /// May throw [CustomKeyStoreNotFoundException].
  /// May throw [KMSInternalException].
  /// May throw [XksProxyIncorrectAuthenticationCredentialException].
  /// May throw [XksProxyInvalidConfigurationException].
  /// May throw [XksProxyInvalidResponseException].
  /// May throw [XksProxyUriEndpointInUseException].
  /// May throw [XksProxyUriInUseException].
  /// May throw [XksProxyUriUnreachableException].
  /// May throw [XksProxyVpcEndpointServiceInUseException].
  /// May throw [XksProxyVpcEndpointServiceInvalidConfigurationException].
  /// May throw [XksProxyVpcEndpointServiceNotFoundException].
  ///
  /// Parameter [customKeyStoreId] :
  /// Identifies the custom key store that you want to update. Enter the ID of
  /// the custom key store. To find the ID of a custom key store, use the
  /// <a>DescribeCustomKeyStores</a> operation.
  ///
  /// Parameter [cloudHsmClusterId] :
  /// Associates the custom key store with a related CloudHSM cluster. This
  /// parameter is valid only for custom key stores with a
  /// <code>CustomKeyStoreType</code> of <code>AWS_CLOUDHSM</code>.
  ///
  /// Enter the cluster ID of the cluster that you used to create the custom key
  /// store or a cluster that shares a backup history and has the same cluster
  /// certificate as the original cluster. You cannot use this parameter to
  /// associate a custom key store with an unrelated cluster. In addition, the
  /// replacement cluster must <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/create-keystore.html#before-keystore">fulfill
  /// the requirements</a> for a cluster associated with a custom key store. To
  /// view the cluster certificate of a cluster, use the <a
  /// href="https://docs.aws.amazon.com/cloudhsm/latest/APIReference/API_DescribeClusters.html">DescribeClusters</a>
  /// operation.
  ///
  /// To change this value, the CloudHSM key store must be disconnected.
  ///
  /// Parameter [keyStorePassword] :
  /// Enter the current password of the <code>kmsuser</code> crypto user (CU) in
  /// the CloudHSM cluster that is associated with the custom key store. This
  /// parameter is valid only for custom key stores with a
  /// <code>CustomKeyStoreType</code> of <code>AWS_CLOUDHSM</code>.
  ///
  /// This parameter tells KMS the current password of the <code>kmsuser</code>
  /// crypto user (CU). It does not set or change the password of any users in
  /// the CloudHSM cluster.
  ///
  /// To change this value, the CloudHSM key store must be disconnected.
  ///
  /// Parameter [newCustomKeyStoreName] :
  /// Changes the friendly name of the custom key store to the value that you
  /// specify. The custom key store name must be unique in the Amazon Web
  /// Services account.
  /// <important>
  /// Do not include confidential or sensitive information in this field. This
  /// field may be displayed in plaintext in CloudTrail logs and other output.
  /// </important>
  /// To change this value, the custom key store can be connected or
  /// disconnected.
  ///
  /// Parameter [xksProxyAuthenticationCredential] :
  /// Changes the credentials that KMS uses to sign requests to the external key
  /// store proxy (XKS proxy). This parameter is valid only for custom key
  /// stores with a <code>CustomKeyStoreType</code> of
  /// <code>EXTERNAL_KEY_STORE</code>.
  ///
  /// You must specify both the <code>AccessKeyId</code> and
  /// <code>SecretAccessKey</code> value in the authentication credential, even
  /// if you are only updating one value.
  ///
  /// This parameter doesn't establish or change your authentication credentials
  /// on the proxy. It just tells KMS the credential that you established with
  /// your external key store proxy. For example, if you rotate the credential
  /// on your external key store proxy, you can use this parameter to update the
  /// credential in KMS.
  ///
  /// You can change this value when the external key store is connected or
  /// disconnected.
  ///
  /// Parameter [xksProxyConnectivity] :
  /// Changes the connectivity setting for the external key store. To indicate
  /// that the external key store proxy uses a Amazon VPC endpoint service to
  /// communicate with KMS, specify <code>VPC_ENDPOINT_SERVICE</code>.
  /// Otherwise, specify <code>PUBLIC_ENDPOINT</code>.
  ///
  /// If you change the <code>XksProxyConnectivity</code> to
  /// <code>VPC_ENDPOINT_SERVICE</code>, you must also change the
  /// <code>XksProxyUriEndpoint</code> and add an
  /// <code>XksProxyVpcEndpointServiceName</code> value.
  ///
  /// If you change the <code>XksProxyConnectivity</code> to
  /// <code>PUBLIC_ENDPOINT</code>, you must also change the
  /// <code>XksProxyUriEndpoint</code> and specify a null or empty string for
  /// the <code>XksProxyVpcEndpointServiceName</code> value.
  ///
  /// To change this value, the external key store must be disconnected.
  ///
  /// Parameter [xksProxyUriEndpoint] :
  /// Changes the URI endpoint that KMS uses to connect to your external key
  /// store proxy (XKS proxy). This parameter is valid only for custom key
  /// stores with a <code>CustomKeyStoreType</code> of
  /// <code>EXTERNAL_KEY_STORE</code>.
  ///
  /// For external key stores with an <code>XksProxyConnectivity</code> value of
  /// <code>PUBLIC_ENDPOINT</code>, the protocol must be HTTPS.
  ///
  /// For external key stores with an <code>XksProxyConnectivity</code> value of
  /// <code>VPC_ENDPOINT_SERVICE</code>, specify <code>https://</code> followed
  /// by the private DNS name associated with the VPC endpoint service. Each
  /// external key store must use a different private DNS name.
  ///
  /// The combined <code>XksProxyUriEndpoint</code> and
  /// <code>XksProxyUriPath</code> values must be unique in the Amazon Web
  /// Services account and Region.
  ///
  /// To change this value, the external key store must be disconnected.
  ///
  /// Parameter [xksProxyUriPath] :
  /// Changes the base path to the proxy APIs for this external key store. To
  /// find this value, see the documentation for your external key manager and
  /// external key store proxy (XKS proxy). This parameter is valid only for
  /// custom key stores with a <code>CustomKeyStoreType</code> of
  /// <code>EXTERNAL_KEY_STORE</code>.
  ///
  /// The value must start with <code>/</code> and must end with
  /// <code>/kms/xks/v1</code>, where <code>v1</code> represents the version of
  /// the KMS external key store proxy API. You can include an optional prefix
  /// between the required elements such as
  /// <code>/<i>example</i>/kms/xks/v1</code>.
  ///
  /// The combined <code>XksProxyUriEndpoint</code> and
  /// <code>XksProxyUriPath</code> values must be unique in the Amazon Web
  /// Services account and Region.
  ///
  /// You can change this value when the external key store is connected or
  /// disconnected.
  ///
  /// Parameter [xksProxyVpcEndpointServiceName] :
  /// Changes the name that KMS uses to identify the Amazon VPC endpoint service
  /// for your external key store proxy (XKS proxy). This parameter is valid
  /// when the <code>CustomKeyStoreType</code> is
  /// <code>EXTERNAL_KEY_STORE</code> and the <code>XksProxyConnectivity</code>
  /// is <code>VPC_ENDPOINT_SERVICE</code>.
  ///
  /// To change this value, the external key store must be disconnected.
  ///
  /// Parameter [xksProxyVpcEndpointServiceOwner] :
  /// Changes the Amazon Web Services account ID that KMS uses to identify the
  /// Amazon VPC endpoint service for your external key store proxy (XKS proxy).
  /// This parameter is optional. If not specified, the current Amazon Web
  /// Services account ID for the VPC endpoint service will not be updated.
  ///
  /// To change this value, the external key store must be disconnected.
  Future<void> updateCustomKeyStore({
    required String customKeyStoreId,
    String? cloudHsmClusterId,
    String? keyStorePassword,
    String? newCustomKeyStoreName,
    XksProxyAuthenticationCredentialType? xksProxyAuthenticationCredential,
    XksProxyConnectivityType? xksProxyConnectivity,
    String? xksProxyUriEndpoint,
    String? xksProxyUriPath,
    String? xksProxyVpcEndpointServiceName,
    String? xksProxyVpcEndpointServiceOwner,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.UpdateCustomKeyStore'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'CustomKeyStoreId': customKeyStoreId,
        if (cloudHsmClusterId != null) 'CloudHsmClusterId': cloudHsmClusterId,
        if (keyStorePassword != null) 'KeyStorePassword': keyStorePassword,
        if (newCustomKeyStoreName != null)
          'NewCustomKeyStoreName': newCustomKeyStoreName,
        if (xksProxyAuthenticationCredential != null)
          'XksProxyAuthenticationCredential': xksProxyAuthenticationCredential,
        if (xksProxyConnectivity != null)
          'XksProxyConnectivity': xksProxyConnectivity.value,
        if (xksProxyUriEndpoint != null)
          'XksProxyUriEndpoint': xksProxyUriEndpoint,
        if (xksProxyUriPath != null) 'XksProxyUriPath': xksProxyUriPath,
        if (xksProxyVpcEndpointServiceName != null)
          'XksProxyVpcEndpointServiceName': xksProxyVpcEndpointServiceName,
        if (xksProxyVpcEndpointServiceOwner != null)
          'XksProxyVpcEndpointServiceOwner': xksProxyVpcEndpointServiceOwner,
      },
    );
  }

  /// Updates the description of a KMS key. To see the description of a KMS key,
  /// use <a>DescribeKey</a>.
  ///
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: No. You cannot perform this operation on a KMS
  /// key in a different Amazon Web Services account.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:UpdateKeyDescription</a>
  /// (key policy)
  ///
  /// <b>Related operations</b>
  ///
  /// <ul>
  /// <li>
  /// <a>CreateKey</a>
  /// </li>
  /// <li>
  /// <a>DescribeKey</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [InvalidArnException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [description] :
  /// New description for the KMS key.
  /// <important>
  /// Do not include confidential or sensitive information in this field. This
  /// field may be displayed in plaintext in CloudTrail logs and other output.
  /// </important>
  ///
  /// Parameter [keyId] :
  /// Updates the description of the specified KMS key.
  ///
  /// Specify the key ID or key ARN of the KMS key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  Future<void> updateKeyDescription({
    required String description,
    required String keyId,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.UpdateKeyDescription'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Description': description,
        'KeyId': keyId,
      },
    );
  }

  /// Changes the primary key of a multi-Region key.
  ///
  /// This operation changes the replica key in the specified Region to a
  /// primary key and changes the former primary key to a replica key. For
  /// example, suppose you have a primary key in <code>us-east-1</code> and a
  /// replica key in <code>eu-west-2</code>. If you run
  /// <code>UpdatePrimaryRegion</code> with a <code>PrimaryRegion</code> value
  /// of <code>eu-west-2</code>, the primary key is now the key in
  /// <code>eu-west-2</code>, and the key in <code>us-east-1</code> becomes a
  /// replica key. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-update.html">Change
  /// the primary key in a set of multi-Region keys</a> in the <i>Key Management
  /// Service Developer Guide</i>.
  ///
  /// This operation supports <i>multi-Region keys</i>, an KMS feature that lets
  /// you create multiple interoperable KMS keys in different Amazon Web
  /// Services Regions. Because these KMS keys have the same key ID, key
  /// material, and other metadata, you can use them interchangeably to encrypt
  /// data in one Amazon Web Services Region and decrypt it in a different
  /// Amazon Web Services Region without re-encrypting the data or making a
  /// cross-Region call. For more information about multi-Region keys, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-overview.html">Multi-Region
  /// keys in KMS</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// The <i>primary key</i> of a multi-Region key is the source for properties
  /// that are always shared by primary and replica keys, including the key
  /// material, <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-id">key
  /// ID</a>, <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-spec">key
  /// spec</a>, <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-usage">key
  /// usage</a>, <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-origin">key
  /// material origin</a>, and <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/rotate-keys.html">automatic
  /// key rotation</a>. It's the only key that can be replicated. You cannot <a
  /// href="https://docs.aws.amazon.com/kms/latest/APIReference/API_ScheduleKeyDeletion.html">delete
  /// the primary key</a> until all replica keys are deleted.
  ///
  /// The key ID and primary Region that you specify uniquely identify the
  /// replica key that will become the primary key. The primary Region must
  /// already have a replica key. This operation does not create a KMS key in
  /// the specified Region. To find the replica keys, use the <a>DescribeKey</a>
  /// operation on the primary key or any replica key. To create a replica key,
  /// use the <a>ReplicateKey</a> operation.
  ///
  /// You can run this operation while using the affected multi-Region keys in
  /// cryptographic operations. This operation should not delay, interrupt, or
  /// cause failures in cryptographic operations.
  ///
  /// Even after this operation completes, the process of updating the primary
  /// Region might still be in progress for a few more seconds. Operations such
  /// as <code>DescribeKey</code> might display both the old and new primary
  /// keys as replicas. The old and new primary keys have a transient key state
  /// of <code>Updating</code>. The original key state is restored when the
  /// update is complete. While the key state is <code>Updating</code>, you can
  /// use the keys in cryptographic operations, but you cannot replicate the new
  /// primary key or perform certain management operations, such as enabling or
  /// disabling these keys. For details about the <code>Updating</code> key
  /// state, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// This operation does not return any output. To verify that primary key is
  /// changed, use the <a>DescribeKey</a> operation.
  ///
  /// <b>Cross-account use</b>: No. You cannot use this operation in a different
  /// Amazon Web Services account.
  ///
  /// <b>Required permissions</b>:
  ///
  /// <ul>
  /// <li>
  /// <code>kms:UpdatePrimaryRegion</code> on the current primary key (in the
  /// primary key's Region). Include this permission primary key's key policy.
  /// </li>
  /// <li>
  /// <code>kms:UpdatePrimaryRegion</code> on the current replica key (in the
  /// replica key's Region). Include this permission in the replica key's key
  /// policy.
  /// </li>
  /// </ul>
  /// <b>Related operations</b>
  ///
  /// <ul>
  /// <li>
  /// <a>CreateKey</a>
  /// </li>
  /// <li>
  /// <a>ReplicateKey</a>
  /// </li>
  /// </ul>
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DisabledException].
  /// May throw [InvalidArnException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  /// May throw [UnsupportedOperationException].
  ///
  /// Parameter [keyId] :
  /// Identifies the current primary key. When the operation completes, this KMS
  /// key will be a replica key.
  ///
  /// Specify the key ID or key ARN of a multi-Region primary key.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>mrk-1234abcd12ab34cd56ef1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/mrk-1234abcd12ab34cd56ef1234567890ab</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>.
  ///
  /// Parameter [primaryRegion] :
  /// The Amazon Web Services Region of the new primary key. Enter the Region
  /// ID, such as <code>us-east-1</code> or <code>ap-southeast-2</code>. There
  /// must be an existing replica key in this Region.
  ///
  /// When the operation completes, the multi-Region key in this Region will be
  /// the primary key.
  Future<void> updatePrimaryRegion({
    required String keyId,
    required String primaryRegion,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.UpdatePrimaryRegion'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        'PrimaryRegion': primaryRegion,
      },
    );
  }

  /// Verifies a digital signature that was generated by the <a>Sign</a>
  /// operation.
  ///
  ///
  ///
  /// Verification confirms that an authorized user signed the message with the
  /// specified KMS key and signing algorithm, and the message hasn't changed
  /// since it was signed. If the signature is verified, the value of the
  /// <code>SignatureValid</code> field in the response is <code>True</code>. If
  /// the signature verification fails, the <code>Verify</code> operation fails
  /// with an <code>KMSInvalidSignatureException</code> exception.
  ///
  /// A digital signature is generated by using the private key in an asymmetric
  /// KMS key. The signature is verified by using the public key in the same
  /// asymmetric KMS key. For information about asymmetric KMS keys, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html">Asymmetric
  /// KMS keys</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// To use the <code>Verify</code> operation, specify the same asymmetric KMS
  /// key, message, and signing algorithm that were used to produce the
  /// signature. The message type does not need to be the same as the one used
  /// for signing, but it must indicate whether the value of the
  /// <code>Message</code> parameter should be hashed as part of the
  /// verification process.
  ///
  /// You can also verify the digital signature by using the public key of the
  /// KMS key outside of KMS. Use the <a>GetPublicKey</a> operation to download
  /// the public key in the asymmetric KMS key and then use the public key to
  /// verify the signature outside of KMS. The advantage of using the
  /// <code>Verify</code> operation is that it is performed within KMS. As a
  /// result, it's easy to call, the operation is performed within the FIPS
  /// boundary, it is logged in CloudTrail, and you can use key policy and IAM
  /// policy to determine who is authorized to use the KMS key to verify
  /// signatures.
  ///
  /// To verify a signature outside of KMS with an SM2 public key (China Regions
  /// only), you must specify the distinguishing ID. By default, KMS uses
  /// <code>1234567812345678</code> as the distinguishing ID. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/offline-operations.html#key-spec-sm-offline-verification">Offline
  /// verification with SM2 key pairs</a>.
  ///
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: Yes. To perform this operation with a KMS key in
  /// a different Amazon Web Services account, specify the key ARN or alias ARN
  /// in the value of the <code>KeyId</code> parameter.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:Verify</a>
  /// (key policy)
  ///
  /// <b>Related operations</b>: <a>Sign</a>
  ///
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DependencyTimeoutException].
  /// May throw [DisabledException].
  /// May throw [DryRunOperationException].
  /// May throw [InvalidGrantTokenException].
  /// May throw [InvalidKeyUsageException].
  /// May throw [KeyUnavailableException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidSignatureException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [keyId] :
  /// Identifies the asymmetric KMS key that will be used to verify the
  /// signature. This must be the same KMS key that was used to generate the
  /// signature. If you specify a different KMS key, the signature verification
  /// fails.
  ///
  /// To specify a KMS key, use its key ID, key ARN, alias name, or alias ARN.
  /// When using an alias name, prefix it with <code>"alias/"</code>. To specify
  /// a KMS key in a different Amazon Web Services account, you must use the key
  /// ARN or alias ARN.
  ///
  /// For example:
  ///
  /// <ul>
  /// <li>
  /// Key ID: <code>1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Key ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab</code>
  /// </li>
  /// <li>
  /// Alias name: <code>alias/ExampleAlias</code>
  /// </li>
  /// <li>
  /// Alias ARN:
  /// <code>arn:aws:kms:us-east-2:111122223333:alias/ExampleAlias</code>
  /// </li>
  /// </ul>
  /// To get the key ID and key ARN for a KMS key, use <a>ListKeys</a> or
  /// <a>DescribeKey</a>. To get the alias name and alias ARN, use
  /// <a>ListAliases</a>.
  ///
  /// Parameter [message] :
  /// Specifies the message that was signed. You can submit a raw message of up
  /// to 4096 bytes, or a hash digest of the message. If you submit a digest,
  /// use the <code>MessageType</code> parameter with a value of
  /// <code>DIGEST</code>.
  ///
  /// If the message specified here is different from the message that was
  /// signed, the signature verification fails. A message and its hash digest
  /// are considered to be the same message.
  ///
  /// Parameter [signature] :
  /// The signature that the <code>Sign</code> operation generated.
  ///
  /// Parameter [signingAlgorithm] :
  /// The signing algorithm that was used to sign the message. If you submit a
  /// different algorithm, the signature verification fails.
  ///
  /// Parameter [dryRun] :
  /// Checks if your request will succeed. <code>DryRun</code> is an optional
  /// parameter.
  ///
  /// To learn more about how to use this parameter, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/testing-permissions.html">Testing
  /// your permissions</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [grantTokens] :
  /// A list of grant tokens.
  ///
  /// Use a grant token when your permission to call this operation comes from a
  /// new grant that has not yet achieved <i>eventual consistency</i>. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#grant_token">Grant
  /// token</a> and <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/using-grant-token.html">Using
  /// a grant token</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [messageType] :
  /// Tells KMS whether the value of the <code>Message</code> parameter should
  /// be hashed as part of the signing algorithm. Use <code>RAW</code> for
  /// unhashed messages; use <code>DIGEST</code> for message digests, which are
  /// already hashed; use <code>EXTERNAL_MU</code> for 64-byte representative μ
  /// used in ML-DSA signing as defined in NIST FIPS 204 Section 6.2.
  ///
  /// When the value of <code>MessageType</code> is <code>RAW</code>, KMS uses
  /// the standard signing algorithm, which begins with a hash function. When
  /// the value is <code>DIGEST</code>, KMS skips the hashing step in the
  /// signing algorithm. When the value is <code>EXTERNAL_MU</code> KMS skips
  /// the concatenated hashing of the public key hash and the message done in
  /// the ML-DSA signing algorithm.
  /// <important>
  /// Use the <code>DIGEST</code> or <code>EXTERNAL_MU</code> value only when
  /// the value of the <code>Message</code> parameter is a message digest. If
  /// you use the <code>DIGEST</code> value with an unhashed message, the
  /// security of the signing operation can be compromised.
  /// </important>
  /// When using ECC_NIST_EDWARDS25519 KMS keys:
  ///
  /// <ul>
  /// <li>
  /// ED25519_SHA_512 signing algorithm requires KMS
  /// <code>MessageType:RAW</code>
  /// </li>
  /// <li>
  /// ED25519_PH_SHA_512 signing algorithm requires KMS
  /// <code>MessageType:DIGEST</code>
  /// </li>
  /// </ul> <important>
  /// When you specify the ED25519_PH_SHA_512 signing algorithm with
  /// <code>MessageType:DIGEST</code>, KMS still performs the SHA-512 prehash
  /// described in <a
  /// href="https://nvlpubs.nist.gov/nistpubs/FIPS/NIST.FIPS.186-5.pdf#page=39">Step
  /// 1 of Section 7.8.1 in FIPS 186-5</a>. This means the input is hashed
  /// twice: once by you and once by KMS.
  /// </important>
  /// When the value of <code>MessageType</code> is <code>DIGEST</code>, the
  /// length of the <code>Message</code> value must match the length of hashed
  /// messages for the specified signing algorithm.
  ///
  /// When the value of <code>MessageType</code> is <code>EXTERNAL_MU</code> the
  /// length of the <code>Message</code> value must be 64 bytes.
  ///
  /// You can submit a message digest and omit the <code>MessageType</code> or
  /// specify <code>RAW</code> so the digest is hashed again while signing.
  /// However, if the signed message is hashed once while signing, but twice
  /// while verifying, verification fails, even when the message hasn't changed.
  ///
  /// The hashing algorithm that <code>Verify</code> uses is based on the
  /// <code>SigningAlgorithm</code> value.
  ///
  /// <ul>
  /// <li>
  /// Signing algorithms that end in SHA_256 use the SHA_256 hashing algorithm.
  /// </li>
  /// <li>
  /// Signing algorithms that end in SHA_384 use the SHA_384 hashing algorithm.
  /// </li>
  /// <li>
  /// Signing algorithms that end in SHA_512 use the SHA_512 hashing algorithm.
  /// </li>
  /// <li>
  /// Signing algorithms that end in SHAKE_256 use the SHAKE_256 hashing
  /// algorithm.
  /// </li>
  /// <li>
  /// SM2DSA uses the SM3 hashing algorithm. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/offline-operations.html#key-spec-sm-offline-verification">Offline
  /// verification with SM2 key pairs</a>.
  /// </li>
  /// </ul>
  Future<VerifyResponse> verify({
    required String keyId,
    required Uint8List message,
    required Uint8List signature,
    required SigningAlgorithmSpec signingAlgorithm,
    bool? dryRun,
    List<String>? grantTokens,
    MessageType? messageType,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.Verify'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        'Message': base64Encode(message),
        'Signature': base64Encode(signature),
        'SigningAlgorithm': signingAlgorithm.value,
        if (dryRun != null) 'DryRun': dryRun,
        if (grantTokens != null) 'GrantTokens': grantTokens,
        if (messageType != null) 'MessageType': messageType.value,
      },
    );

    return VerifyResponse.fromJson(jsonResponse.body);
  }

  /// Verifies the hash-based message authentication code (HMAC) for a specified
  /// message, HMAC KMS key, and MAC algorithm. To verify the HMAC,
  /// <code>VerifyMac</code> computes an HMAC using the message, HMAC KMS key,
  /// and MAC algorithm that you specify, and compares the computed HMAC to the
  /// HMAC that you specify. If the HMACs are identical, the verification
  /// succeeds; otherwise, it fails. Verification indicates that the message
  /// hasn't changed since the HMAC was calculated, and the specified key was
  /// used to generate and verify the HMAC.
  ///
  /// HMAC KMS keys and the HMAC algorithms that KMS uses conform to industry
  /// standards defined in <a
  /// href="https://datatracker.ietf.org/doc/html/rfc2104">RFC 2104</a>.
  ///
  /// This operation is part of KMS support for HMAC KMS keys. For details, see
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/hmac.html">HMAC
  /// keys in KMS</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// The KMS key that you use for this operation must be in a compatible key
  /// state. For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>Cross-account use</b>: Yes. To perform this operation with a KMS key in
  /// a different Amazon Web Services account, specify the key ARN or alias ARN
  /// in the value of the <code>KeyId</code> parameter.
  ///
  /// <b>Required permissions</b>: <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-api-permissions-reference.html">kms:VerifyMac</a>
  /// (key policy)
  ///
  /// <b>Related operations</b>: <a>GenerateMac</a>
  ///
  /// <b>Eventual consistency</b>: The KMS API follows an eventual consistency
  /// model. For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/accessing-kms.html#programming-eventual-consistency">KMS
  /// eventual consistency</a>.
  ///
  /// May throw [DisabledException].
  /// May throw [DryRunOperationException].
  /// May throw [InvalidGrantTokenException].
  /// May throw [InvalidKeyUsageException].
  /// May throw [KeyUnavailableException].
  /// May throw [KMSInternalException].
  /// May throw [KMSInvalidMacException].
  /// May throw [KMSInvalidStateException].
  /// May throw [NotFoundException].
  ///
  /// Parameter [keyId] :
  /// The KMS key that will be used in the verification.
  ///
  /// Enter a key ID of the KMS key that was used to generate the HMAC. If you
  /// identify a different KMS key, the <code>VerifyMac</code> operation fails.
  ///
  /// Parameter [mac] :
  /// The HMAC to verify. Enter the HMAC that was generated by the
  /// <a>GenerateMac</a> operation when you specified the same message, HMAC KMS
  /// key, and MAC algorithm as the values specified in this request.
  ///
  /// Parameter [macAlgorithm] :
  /// The MAC algorithm that will be used in the verification. Enter the same
  /// MAC algorithm that was used to compute the HMAC. This algorithm must be
  /// supported by the HMAC KMS key identified by the <code>KeyId</code>
  /// parameter.
  ///
  /// Parameter [message] :
  /// The message that will be used in the verification. Enter the same message
  /// that was used to generate the HMAC.
  ///
  /// <a>GenerateMac</a> and <code>VerifyMac</code> do not provide special
  /// handling for message digests. If you generated an HMAC for a hash digest
  /// of a message, you must verify the HMAC for the same hash digest.
  ///
  /// Parameter [dryRun] :
  /// Checks if your request will succeed. <code>DryRun</code> is an optional
  /// parameter.
  ///
  /// To learn more about how to use this parameter, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/testing-permissions.html">Testing
  /// your permissions</a> in the <i>Key Management Service Developer Guide</i>.
  ///
  /// Parameter [grantTokens] :
  /// A list of grant tokens.
  ///
  /// Use a grant token when your permission to call this operation comes from a
  /// new grant that has not yet achieved <i>eventual consistency</i>. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#grant_token">Grant
  /// token</a> and <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/using-grant-token.html">Using
  /// a grant token</a> in the <i>Key Management Service Developer Guide</i>.
  Future<VerifyMacResponse> verifyMac({
    required String keyId,
    required Uint8List mac,
    required MacAlgorithmSpec macAlgorithm,
    required Uint8List message,
    bool? dryRun,
    List<String>? grantTokens,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'TrentService.VerifyMac'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'KeyId': keyId,
        'Mac': base64Encode(mac),
        'MacAlgorithm': macAlgorithm.value,
        'Message': base64Encode(message),
        if (dryRun != null) 'DryRun': dryRun,
        if (grantTokens != null) 'GrantTokens': grantTokens,
      },
    );

    return VerifyMacResponse.fromJson(jsonResponse.body);
  }
}

/// @nodoc
class CancelKeyDeletionResponse {
  /// The Amazon Resource Name (<a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN">key
  /// ARN</a>) of the KMS key whose deletion is canceled.
  final String? keyId;

  CancelKeyDeletionResponse({
    this.keyId,
  });

  factory CancelKeyDeletionResponse.fromJson(Map<String, dynamic> json) {
    return CancelKeyDeletionResponse(
      keyId: json['KeyId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final keyId = this.keyId;
    return {
      if (keyId != null) 'KeyId': keyId,
    };
  }
}

/// @nodoc
class ConnectCustomKeyStoreResponse {
  ConnectCustomKeyStoreResponse();

  factory ConnectCustomKeyStoreResponse.fromJson(Map<String, dynamic> _) {
    return ConnectCustomKeyStoreResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class CreateCustomKeyStoreResponse {
  /// A unique identifier for the new custom key store.
  final String? customKeyStoreId;

  CreateCustomKeyStoreResponse({
    this.customKeyStoreId,
  });

  factory CreateCustomKeyStoreResponse.fromJson(Map<String, dynamic> json) {
    return CreateCustomKeyStoreResponse(
      customKeyStoreId: json['CustomKeyStoreId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final customKeyStoreId = this.customKeyStoreId;
    return {
      if (customKeyStoreId != null) 'CustomKeyStoreId': customKeyStoreId,
    };
  }
}

/// @nodoc
class CreateGrantResponse {
  /// The unique identifier for the grant.
  ///
  /// You can use the <code>GrantId</code> in a <a>ListGrants</a>,
  /// <a>RetireGrant</a>, or <a>RevokeGrant</a> operation.
  final String? grantId;

  /// The grant token.
  ///
  /// Use a grant token when your permission to call this operation comes from a
  /// new grant that has not yet achieved <i>eventual consistency</i>. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/grants.html#grant_token">Grant
  /// token</a> and <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/using-grant-token.html">Using
  /// a grant token</a> in the <i>Key Management Service Developer Guide</i>.
  final String? grantToken;

  CreateGrantResponse({
    this.grantId,
    this.grantToken,
  });

  factory CreateGrantResponse.fromJson(Map<String, dynamic> json) {
    return CreateGrantResponse(
      grantId: json['GrantId'] as String?,
      grantToken: json['GrantToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final grantId = this.grantId;
    final grantToken = this.grantToken;
    return {
      if (grantId != null) 'GrantId': grantId,
      if (grantToken != null) 'GrantToken': grantToken,
    };
  }
}

/// @nodoc
class CreateKeyResponse {
  /// Metadata associated with the KMS key.
  final KeyMetadata? keyMetadata;

  CreateKeyResponse({
    this.keyMetadata,
  });

  factory CreateKeyResponse.fromJson(Map<String, dynamic> json) {
    return CreateKeyResponse(
      keyMetadata: json['KeyMetadata'] != null
          ? KeyMetadata.fromJson(json['KeyMetadata'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final keyMetadata = this.keyMetadata;
    return {
      if (keyMetadata != null) 'KeyMetadata': keyMetadata,
    };
  }
}

/// @nodoc
class DecryptResponse {
  /// The plaintext data encrypted with the public key from the attestation
  /// document. This ciphertext can be decrypted only by using a private key from
  /// the attested environment.
  ///
  /// This field is included in the response only when the <code>Recipient</code>
  /// parameter in the request includes a valid attestation document from an
  /// Amazon Web Services Nitro enclave or NitroTPM. For information about the
  /// interaction between KMS and Amazon Web Services Nitro Enclaves or Amazon Web
  /// Services NitroTPM, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/cryptographic-attestation.html">Cryptographic
  /// attestation support in KMS</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  final Uint8List? ciphertextForRecipient;

  /// The encryption algorithm that was used to decrypt the ciphertext.
  final EncryptionAlgorithmSpec? encryptionAlgorithm;

  /// The Amazon Resource Name (<a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN">key
  /// ARN</a>) of the KMS key that was used to decrypt the ciphertext.
  final String? keyId;

  /// The identifier of the key material used to decrypt the ciphertext. This
  /// field is present only when the operation uses a symmetric encryption KMS
  /// key. This field is omitted if the request includes the
  /// <code>Recipient</code> parameter.
  final String? keyMaterialId;

  /// Decrypted plaintext data. When you use the HTTP API or the Amazon Web
  /// Services CLI, the value is Base64-encoded. Otherwise, it is not
  /// Base64-encoded.
  ///
  /// If the response includes the <code>CiphertextForRecipient</code> field, the
  /// <code>Plaintext</code> field is null or empty.
  final Uint8List? plaintext;

  DecryptResponse({
    this.ciphertextForRecipient,
    this.encryptionAlgorithm,
    this.keyId,
    this.keyMaterialId,
    this.plaintext,
  });

  factory DecryptResponse.fromJson(Map<String, dynamic> json) {
    return DecryptResponse(
      ciphertextForRecipient:
          _s.decodeNullableUint8List(json['CiphertextForRecipient'] as String?),
      encryptionAlgorithm: (json['EncryptionAlgorithm'] as String?)
          ?.let(EncryptionAlgorithmSpec.fromString),
      keyId: json['KeyId'] as String?,
      keyMaterialId: json['KeyMaterialId'] as String?,
      plaintext: _s.decodeNullableUint8List(json['Plaintext'] as String?),
    );
  }

  Map<String, dynamic> toJson() {
    final ciphertextForRecipient = this.ciphertextForRecipient;
    final encryptionAlgorithm = this.encryptionAlgorithm;
    final keyId = this.keyId;
    final keyMaterialId = this.keyMaterialId;
    final plaintext = this.plaintext;
    return {
      if (ciphertextForRecipient != null)
        'CiphertextForRecipient': base64Encode(ciphertextForRecipient),
      if (encryptionAlgorithm != null)
        'EncryptionAlgorithm': encryptionAlgorithm.value,
      if (keyId != null) 'KeyId': keyId,
      if (keyMaterialId != null) 'KeyMaterialId': keyMaterialId,
      if (plaintext != null) 'Plaintext': base64Encode(plaintext),
    };
  }
}

/// @nodoc
class DeleteCustomKeyStoreResponse {
  DeleteCustomKeyStoreResponse();

  factory DeleteCustomKeyStoreResponse.fromJson(Map<String, dynamic> _) {
    return DeleteCustomKeyStoreResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteImportedKeyMaterialResponse {
  /// The Amazon Resource Name (<a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN">key
  /// ARN</a>) of the KMS key from which the key material was deleted.
  final String? keyId;

  /// Identifies the deleted key material.
  final String? keyMaterialId;

  DeleteImportedKeyMaterialResponse({
    this.keyId,
    this.keyMaterialId,
  });

  factory DeleteImportedKeyMaterialResponse.fromJson(
      Map<String, dynamic> json) {
    return DeleteImportedKeyMaterialResponse(
      keyId: json['KeyId'] as String?,
      keyMaterialId: json['KeyMaterialId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final keyId = this.keyId;
    final keyMaterialId = this.keyMaterialId;
    return {
      if (keyId != null) 'KeyId': keyId,
      if (keyMaterialId != null) 'KeyMaterialId': keyMaterialId,
    };
  }
}

/// @nodoc
class DeriveSharedSecretResponse {
  /// The plaintext shared secret encrypted with the public key from the
  /// attestation document. This ciphertext can be decrypted only by using a
  /// private key from the attested environment.
  ///
  /// This field is included in the response only when the <code>Recipient</code>
  /// parameter in the request includes a valid attestation document from an
  /// Amazon Web Services Nitro enclave or NitroTPM. For information about the
  /// interaction between KMS and Amazon Web Services Nitro Enclaves or Amazon Web
  /// Services NitroTPM, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/cryptographic-attestation.html">Cryptographic
  /// attestation support in KMS</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  final Uint8List? ciphertextForRecipient;

  /// Identifies the key agreement algorithm used to derive the shared secret.
  final KeyAgreementAlgorithmSpec? keyAgreementAlgorithm;

  /// Identifies the KMS key used to derive the shared secret.
  final String? keyId;

  /// The source of the key material for the specified KMS key.
  ///
  /// When this value is <code>AWS_KMS</code>, KMS created the key material. When
  /// this value is <code>EXTERNAL</code>, the key material was imported or the
  /// KMS key doesn't have any key material.
  ///
  /// The only valid values for DeriveSharedSecret are <code>AWS_KMS</code> and
  /// <code>EXTERNAL</code>. DeriveSharedSecret does not support KMS keys with a
  /// <code>KeyOrigin</code> value of <code>AWS_CLOUDHSM</code> or
  /// <code>EXTERNAL_KEY_STORE</code>.
  final OriginType? keyOrigin;

  /// The raw secret derived from the specified key agreement algorithm, private
  /// key in the asymmetric KMS key, and your peer's public key.
  ///
  /// If the response includes the <code>CiphertextForRecipient</code> field, the
  /// <code>SharedSecret</code> field is null or empty.
  final Uint8List? sharedSecret;

  DeriveSharedSecretResponse({
    this.ciphertextForRecipient,
    this.keyAgreementAlgorithm,
    this.keyId,
    this.keyOrigin,
    this.sharedSecret,
  });

  factory DeriveSharedSecretResponse.fromJson(Map<String, dynamic> json) {
    return DeriveSharedSecretResponse(
      ciphertextForRecipient:
          _s.decodeNullableUint8List(json['CiphertextForRecipient'] as String?),
      keyAgreementAlgorithm: (json['KeyAgreementAlgorithm'] as String?)
          ?.let(KeyAgreementAlgorithmSpec.fromString),
      keyId: json['KeyId'] as String?,
      keyOrigin: (json['KeyOrigin'] as String?)?.let(OriginType.fromString),
      sharedSecret: _s.decodeNullableUint8List(json['SharedSecret'] as String?),
    );
  }

  Map<String, dynamic> toJson() {
    final ciphertextForRecipient = this.ciphertextForRecipient;
    final keyAgreementAlgorithm = this.keyAgreementAlgorithm;
    final keyId = this.keyId;
    final keyOrigin = this.keyOrigin;
    final sharedSecret = this.sharedSecret;
    return {
      if (ciphertextForRecipient != null)
        'CiphertextForRecipient': base64Encode(ciphertextForRecipient),
      if (keyAgreementAlgorithm != null)
        'KeyAgreementAlgorithm': keyAgreementAlgorithm.value,
      if (keyId != null) 'KeyId': keyId,
      if (keyOrigin != null) 'KeyOrigin': keyOrigin.value,
      if (sharedSecret != null) 'SharedSecret': base64Encode(sharedSecret),
    };
  }
}

/// @nodoc
class DescribeCustomKeyStoresResponse {
  /// Contains metadata about each custom key store.
  final List<CustomKeyStoresListEntry>? customKeyStores;

  /// When <code>Truncated</code> is true, this element is present and contains
  /// the value to use for the <code>Marker</code> parameter in a subsequent
  /// request.
  final String? nextMarker;

  /// A flag that indicates whether there are more items in the list. When this
  /// value is true, the list in this response is truncated. To get more items,
  /// pass the value of the <code>NextMarker</code> element in this response to
  /// the <code>Marker</code> parameter in a subsequent request.
  final bool? truncated;

  DescribeCustomKeyStoresResponse({
    this.customKeyStores,
    this.nextMarker,
    this.truncated,
  });

  factory DescribeCustomKeyStoresResponse.fromJson(Map<String, dynamic> json) {
    return DescribeCustomKeyStoresResponse(
      customKeyStores: (json['CustomKeyStores'] as List?)
          ?.nonNulls
          .map((e) =>
              CustomKeyStoresListEntry.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextMarker: json['NextMarker'] as String?,
      truncated: json['Truncated'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final customKeyStores = this.customKeyStores;
    final nextMarker = this.nextMarker;
    final truncated = this.truncated;
    return {
      if (customKeyStores != null) 'CustomKeyStores': customKeyStores,
      if (nextMarker != null) 'NextMarker': nextMarker,
      if (truncated != null) 'Truncated': truncated,
    };
  }
}

/// @nodoc
class DescribeKeyResponse {
  /// Metadata associated with the key.
  final KeyMetadata? keyMetadata;

  DescribeKeyResponse({
    this.keyMetadata,
  });

  factory DescribeKeyResponse.fromJson(Map<String, dynamic> json) {
    return DescribeKeyResponse(
      keyMetadata: json['KeyMetadata'] != null
          ? KeyMetadata.fromJson(json['KeyMetadata'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final keyMetadata = this.keyMetadata;
    return {
      if (keyMetadata != null) 'KeyMetadata': keyMetadata,
    };
  }
}

/// @nodoc
class DisconnectCustomKeyStoreResponse {
  DisconnectCustomKeyStoreResponse();

  factory DisconnectCustomKeyStoreResponse.fromJson(Map<String, dynamic> _) {
    return DisconnectCustomKeyStoreResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class EncryptResponse {
  /// The encrypted plaintext. When you use the HTTP API or the Amazon Web
  /// Services CLI, the value is Base64-encoded. Otherwise, it is not
  /// Base64-encoded.
  final Uint8List? ciphertextBlob;

  /// The encryption algorithm that was used to encrypt the plaintext.
  final EncryptionAlgorithmSpec? encryptionAlgorithm;

  /// The Amazon Resource Name (<a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN">key
  /// ARN</a>) of the KMS key that was used to encrypt the plaintext.
  final String? keyId;

  EncryptResponse({
    this.ciphertextBlob,
    this.encryptionAlgorithm,
    this.keyId,
  });

  factory EncryptResponse.fromJson(Map<String, dynamic> json) {
    return EncryptResponse(
      ciphertextBlob:
          _s.decodeNullableUint8List(json['CiphertextBlob'] as String?),
      encryptionAlgorithm: (json['EncryptionAlgorithm'] as String?)
          ?.let(EncryptionAlgorithmSpec.fromString),
      keyId: json['KeyId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final ciphertextBlob = this.ciphertextBlob;
    final encryptionAlgorithm = this.encryptionAlgorithm;
    final keyId = this.keyId;
    return {
      if (ciphertextBlob != null)
        'CiphertextBlob': base64Encode(ciphertextBlob),
      if (encryptionAlgorithm != null)
        'EncryptionAlgorithm': encryptionAlgorithm.value,
      if (keyId != null) 'KeyId': keyId,
    };
  }
}

/// @nodoc
class GenerateDataKeyResponse {
  /// The encrypted copy of the data key. When you use the HTTP API or the Amazon
  /// Web Services CLI, the value is Base64-encoded. Otherwise, it is not
  /// Base64-encoded.
  final Uint8List? ciphertextBlob;

  /// The plaintext data key encrypted with the public key from the attestation
  /// document. This ciphertext can be decrypted only by using a private key from
  /// the attested environment.
  ///
  /// This field is included in the response only when the <code>Recipient</code>
  /// parameter in the request includes a valid attestation document from an
  /// Amazon Web Services Nitro enclave or NitroTPM. For information about the
  /// interaction between KMS and Amazon Web Services Nitro Enclaves or Amazon Web
  /// Services NitroTPM, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/cryptographic-attestation.html">Cryptographic
  /// attestation support in KMS</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  final Uint8List? ciphertextForRecipient;

  /// The Amazon Resource Name (<a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN">key
  /// ARN</a>) of the KMS key that encrypted the data key.
  final String? keyId;

  /// The identifier of the key material used to encrypt the data key. This field
  /// is omitted if the request includes the <code>Recipient</code> parameter.
  final String? keyMaterialId;

  /// The plaintext data key. When you use the HTTP API or the Amazon Web Services
  /// CLI, the value is Base64-encoded. Otherwise, it is not Base64-encoded. Use
  /// this data key to encrypt your data outside of KMS. Then, remove it from
  /// memory as soon as possible.
  ///
  /// If the response includes the <code>CiphertextForRecipient</code> field, the
  /// <code>Plaintext</code> field is null or empty.
  final Uint8List? plaintext;

  GenerateDataKeyResponse({
    this.ciphertextBlob,
    this.ciphertextForRecipient,
    this.keyId,
    this.keyMaterialId,
    this.plaintext,
  });

  factory GenerateDataKeyResponse.fromJson(Map<String, dynamic> json) {
    return GenerateDataKeyResponse(
      ciphertextBlob:
          _s.decodeNullableUint8List(json['CiphertextBlob'] as String?),
      ciphertextForRecipient:
          _s.decodeNullableUint8List(json['CiphertextForRecipient'] as String?),
      keyId: json['KeyId'] as String?,
      keyMaterialId: json['KeyMaterialId'] as String?,
      plaintext: _s.decodeNullableUint8List(json['Plaintext'] as String?),
    );
  }

  Map<String, dynamic> toJson() {
    final ciphertextBlob = this.ciphertextBlob;
    final ciphertextForRecipient = this.ciphertextForRecipient;
    final keyId = this.keyId;
    final keyMaterialId = this.keyMaterialId;
    final plaintext = this.plaintext;
    return {
      if (ciphertextBlob != null)
        'CiphertextBlob': base64Encode(ciphertextBlob),
      if (ciphertextForRecipient != null)
        'CiphertextForRecipient': base64Encode(ciphertextForRecipient),
      if (keyId != null) 'KeyId': keyId,
      if (keyMaterialId != null) 'KeyMaterialId': keyMaterialId,
      if (plaintext != null) 'Plaintext': base64Encode(plaintext),
    };
  }
}

/// @nodoc
class GenerateDataKeyPairResponse {
  /// The plaintext private data key encrypted with the public key from the
  /// attestation document. This ciphertext can be decrypted only by using a
  /// private key from the attested environment.
  ///
  /// This field is included in the response only when the <code>Recipient</code>
  /// parameter in the request includes a valid attestation document from an
  /// Amazon Web Services Nitro enclave or NitroTPM. For information about the
  /// interaction between KMS and Amazon Web Services Nitro Enclaves or Amazon Web
  /// Services NitroTPM, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/cryptographic-attestation.html">Cryptographic
  /// attestation support in KMS</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  final Uint8List? ciphertextForRecipient;

  /// The Amazon Resource Name (<a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN">key
  /// ARN</a>) of the KMS key that encrypted the private key.
  final String? keyId;

  /// The identifier of the key material used to encrypt the private key.
  final String? keyMaterialId;

  /// The type of data key pair that was generated.
  final DataKeyPairSpec? keyPairSpec;

  /// The encrypted copy of the private key. When you use the HTTP API or the
  /// Amazon Web Services CLI, the value is Base64-encoded. Otherwise, it is not
  /// Base64-encoded.
  final Uint8List? privateKeyCiphertextBlob;

  /// The plaintext copy of the private key. When you use the HTTP API or the
  /// Amazon Web Services CLI, the value is Base64-encoded. Otherwise, it is not
  /// Base64-encoded.
  ///
  /// If the response includes the <code>CiphertextForRecipient</code> field, the
  /// <code>PrivateKeyPlaintext</code> field is null or empty.
  final Uint8List? privateKeyPlaintext;

  /// The public key (in plaintext). When you use the HTTP API or the Amazon Web
  /// Services CLI, the value is Base64-encoded. Otherwise, it is not
  /// Base64-encoded.
  final Uint8List? publicKey;

  GenerateDataKeyPairResponse({
    this.ciphertextForRecipient,
    this.keyId,
    this.keyMaterialId,
    this.keyPairSpec,
    this.privateKeyCiphertextBlob,
    this.privateKeyPlaintext,
    this.publicKey,
  });

  factory GenerateDataKeyPairResponse.fromJson(Map<String, dynamic> json) {
    return GenerateDataKeyPairResponse(
      ciphertextForRecipient:
          _s.decodeNullableUint8List(json['CiphertextForRecipient'] as String?),
      keyId: json['KeyId'] as String?,
      keyMaterialId: json['KeyMaterialId'] as String?,
      keyPairSpec:
          (json['KeyPairSpec'] as String?)?.let(DataKeyPairSpec.fromString),
      privateKeyCiphertextBlob: _s
          .decodeNullableUint8List(json['PrivateKeyCiphertextBlob'] as String?),
      privateKeyPlaintext:
          _s.decodeNullableUint8List(json['PrivateKeyPlaintext'] as String?),
      publicKey: _s.decodeNullableUint8List(json['PublicKey'] as String?),
    );
  }

  Map<String, dynamic> toJson() {
    final ciphertextForRecipient = this.ciphertextForRecipient;
    final keyId = this.keyId;
    final keyMaterialId = this.keyMaterialId;
    final keyPairSpec = this.keyPairSpec;
    final privateKeyCiphertextBlob = this.privateKeyCiphertextBlob;
    final privateKeyPlaintext = this.privateKeyPlaintext;
    final publicKey = this.publicKey;
    return {
      if (ciphertextForRecipient != null)
        'CiphertextForRecipient': base64Encode(ciphertextForRecipient),
      if (keyId != null) 'KeyId': keyId,
      if (keyMaterialId != null) 'KeyMaterialId': keyMaterialId,
      if (keyPairSpec != null) 'KeyPairSpec': keyPairSpec.value,
      if (privateKeyCiphertextBlob != null)
        'PrivateKeyCiphertextBlob': base64Encode(privateKeyCiphertextBlob),
      if (privateKeyPlaintext != null)
        'PrivateKeyPlaintext': base64Encode(privateKeyPlaintext),
      if (publicKey != null) 'PublicKey': base64Encode(publicKey),
    };
  }
}

/// @nodoc
class GenerateDataKeyPairWithoutPlaintextResponse {
  /// The Amazon Resource Name (<a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN">key
  /// ARN</a>) of the KMS key that encrypted the private key.
  final String? keyId;

  /// The identifier of the key material used to encrypt the private key.
  final String? keyMaterialId;

  /// The type of data key pair that was generated.
  final DataKeyPairSpec? keyPairSpec;

  /// The encrypted copy of the private key. When you use the HTTP API or the
  /// Amazon Web Services CLI, the value is Base64-encoded. Otherwise, it is not
  /// Base64-encoded.
  final Uint8List? privateKeyCiphertextBlob;

  /// The public key (in plaintext). When you use the HTTP API or the Amazon Web
  /// Services CLI, the value is Base64-encoded. Otherwise, it is not
  /// Base64-encoded.
  final Uint8List? publicKey;

  GenerateDataKeyPairWithoutPlaintextResponse({
    this.keyId,
    this.keyMaterialId,
    this.keyPairSpec,
    this.privateKeyCiphertextBlob,
    this.publicKey,
  });

  factory GenerateDataKeyPairWithoutPlaintextResponse.fromJson(
      Map<String, dynamic> json) {
    return GenerateDataKeyPairWithoutPlaintextResponse(
      keyId: json['KeyId'] as String?,
      keyMaterialId: json['KeyMaterialId'] as String?,
      keyPairSpec:
          (json['KeyPairSpec'] as String?)?.let(DataKeyPairSpec.fromString),
      privateKeyCiphertextBlob: _s
          .decodeNullableUint8List(json['PrivateKeyCiphertextBlob'] as String?),
      publicKey: _s.decodeNullableUint8List(json['PublicKey'] as String?),
    );
  }

  Map<String, dynamic> toJson() {
    final keyId = this.keyId;
    final keyMaterialId = this.keyMaterialId;
    final keyPairSpec = this.keyPairSpec;
    final privateKeyCiphertextBlob = this.privateKeyCiphertextBlob;
    final publicKey = this.publicKey;
    return {
      if (keyId != null) 'KeyId': keyId,
      if (keyMaterialId != null) 'KeyMaterialId': keyMaterialId,
      if (keyPairSpec != null) 'KeyPairSpec': keyPairSpec.value,
      if (privateKeyCiphertextBlob != null)
        'PrivateKeyCiphertextBlob': base64Encode(privateKeyCiphertextBlob),
      if (publicKey != null) 'PublicKey': base64Encode(publicKey),
    };
  }
}

/// @nodoc
class GenerateDataKeyWithoutPlaintextResponse {
  /// The encrypted data key. When you use the HTTP API or the Amazon Web Services
  /// CLI, the value is Base64-encoded. Otherwise, it is not Base64-encoded.
  final Uint8List? ciphertextBlob;

  /// The Amazon Resource Name (<a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN">key
  /// ARN</a>) of the KMS key that encrypted the data key.
  final String? keyId;

  /// The identifier of the key material used to encrypt the data key.
  final String? keyMaterialId;

  GenerateDataKeyWithoutPlaintextResponse({
    this.ciphertextBlob,
    this.keyId,
    this.keyMaterialId,
  });

  factory GenerateDataKeyWithoutPlaintextResponse.fromJson(
      Map<String, dynamic> json) {
    return GenerateDataKeyWithoutPlaintextResponse(
      ciphertextBlob:
          _s.decodeNullableUint8List(json['CiphertextBlob'] as String?),
      keyId: json['KeyId'] as String?,
      keyMaterialId: json['KeyMaterialId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final ciphertextBlob = this.ciphertextBlob;
    final keyId = this.keyId;
    final keyMaterialId = this.keyMaterialId;
    return {
      if (ciphertextBlob != null)
        'CiphertextBlob': base64Encode(ciphertextBlob),
      if (keyId != null) 'KeyId': keyId,
      if (keyMaterialId != null) 'KeyMaterialId': keyMaterialId,
    };
  }
}

/// @nodoc
class GenerateMacResponse {
  /// The HMAC KMS key used in the operation.
  final String? keyId;

  /// The hash-based message authentication code (HMAC) that was generated for the
  /// specified message, HMAC KMS key, and MAC algorithm.
  ///
  /// This is the standard, raw HMAC defined in <a
  /// href="https://datatracker.ietf.org/doc/html/rfc2104">RFC 2104</a>.
  final Uint8List? mac;

  /// The MAC algorithm that was used to generate the HMAC.
  final MacAlgorithmSpec? macAlgorithm;

  GenerateMacResponse({
    this.keyId,
    this.mac,
    this.macAlgorithm,
  });

  factory GenerateMacResponse.fromJson(Map<String, dynamic> json) {
    return GenerateMacResponse(
      keyId: json['KeyId'] as String?,
      mac: _s.decodeNullableUint8List(json['Mac'] as String?),
      macAlgorithm:
          (json['MacAlgorithm'] as String?)?.let(MacAlgorithmSpec.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final keyId = this.keyId;
    final mac = this.mac;
    final macAlgorithm = this.macAlgorithm;
    return {
      if (keyId != null) 'KeyId': keyId,
      if (mac != null) 'Mac': base64Encode(mac),
      if (macAlgorithm != null) 'MacAlgorithm': macAlgorithm.value,
    };
  }
}

/// @nodoc
class GenerateRandomResponse {
  /// The plaintext random bytes encrypted with the public key from the
  /// attestation document. This ciphertext can be decrypted only by using a
  /// private key from the attested environment.
  ///
  /// This field is included in the response only when the <code>Recipient</code>
  /// parameter in the request includes a valid attestation document from an
  /// Amazon Web Services Nitro enclave or NitroTPM. For information about the
  /// interaction between KMS and Amazon Web Services Nitro Enclaves or Amazon Web
  /// Services NitroTPM, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/cryptographic-attestation.html">Cryptographic
  /// attestation support in KMS</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  final Uint8List? ciphertextForRecipient;

  /// The random byte string. When you use the HTTP API or the Amazon Web Services
  /// CLI, the value is Base64-encoded. Otherwise, it is not Base64-encoded.
  ///
  /// If the response includes the <code>CiphertextForRecipient</code> field, the
  /// <code>Plaintext</code> field is null or empty.
  final Uint8List? plaintext;

  GenerateRandomResponse({
    this.ciphertextForRecipient,
    this.plaintext,
  });

  factory GenerateRandomResponse.fromJson(Map<String, dynamic> json) {
    return GenerateRandomResponse(
      ciphertextForRecipient:
          _s.decodeNullableUint8List(json['CiphertextForRecipient'] as String?),
      plaintext: _s.decodeNullableUint8List(json['Plaintext'] as String?),
    );
  }

  Map<String, dynamic> toJson() {
    final ciphertextForRecipient = this.ciphertextForRecipient;
    final plaintext = this.plaintext;
    return {
      if (ciphertextForRecipient != null)
        'CiphertextForRecipient': base64Encode(ciphertextForRecipient),
      if (plaintext != null) 'Plaintext': base64Encode(plaintext),
    };
  }
}

/// @nodoc
class GetKeyLastUsageResponse {
  /// The date and time when the KMS key was created.
  final DateTime? keyCreationDate;

  /// The globally unique identifier for the KMS key.
  final String? keyId;

  /// Contains usage information about the last time the KMS key was used for a
  /// successful cryptographic operation. If the key has not been used since
  /// tracking began, this response element is empty.
  final KeyLastUsageData? keyLastUsage;

  /// The date from which KMS began recording cryptographic activity for this key,
  /// or the date the KMS key was created, whichever is later.
  final DateTime? trackingStartDate;

  GetKeyLastUsageResponse({
    this.keyCreationDate,
    this.keyId,
    this.keyLastUsage,
    this.trackingStartDate,
  });

  factory GetKeyLastUsageResponse.fromJson(Map<String, dynamic> json) {
    return GetKeyLastUsageResponse(
      keyCreationDate: timeStampFromJson(json['KeyCreationDate']),
      keyId: json['KeyId'] as String?,
      keyLastUsage: json['KeyLastUsage'] != null
          ? KeyLastUsageData.fromJson(
              json['KeyLastUsage'] as Map<String, dynamic>)
          : null,
      trackingStartDate: timeStampFromJson(json['TrackingStartDate']),
    );
  }

  Map<String, dynamic> toJson() {
    final keyCreationDate = this.keyCreationDate;
    final keyId = this.keyId;
    final keyLastUsage = this.keyLastUsage;
    final trackingStartDate = this.trackingStartDate;
    return {
      if (keyCreationDate != null)
        'KeyCreationDate': unixTimestampToJson(keyCreationDate),
      if (keyId != null) 'KeyId': keyId,
      if (keyLastUsage != null) 'KeyLastUsage': keyLastUsage,
      if (trackingStartDate != null)
        'TrackingStartDate': unixTimestampToJson(trackingStartDate),
    };
  }
}

/// @nodoc
class GetKeyPolicyResponse {
  /// A key policy document in JSON format.
  final String? policy;

  /// The name of the key policy. The only valid value is <code>default</code>.
  final String? policyName;

  GetKeyPolicyResponse({
    this.policy,
    this.policyName,
  });

  factory GetKeyPolicyResponse.fromJson(Map<String, dynamic> json) {
    return GetKeyPolicyResponse(
      policy: json['Policy'] as String?,
      policyName: json['PolicyName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final policy = this.policy;
    final policyName = this.policyName;
    return {
      if (policy != null) 'Policy': policy,
      if (policyName != null) 'PolicyName': policyName,
    };
  }
}

/// @nodoc
class GetKeyRotationStatusResponse {
  /// Identifies the specified symmetric encryption KMS key.
  final String? keyId;

  /// A Boolean value that specifies whether key rotation is enabled.
  final bool? keyRotationEnabled;

  /// The next date that KMS will automatically rotate the key material.
  final DateTime? nextRotationDate;

  /// Identifies the date and time that an in progress on-demand rotation was
  /// initiated.
  ///
  /// KMS uses a background process to perform rotations. As a result, there might
  /// be a slight delay between initiating on-demand key rotation and the
  /// rotation's completion. Once the on-demand rotation is complete, KMS removes
  /// this field from the response. You can use <a>ListKeyRotations</a> to view
  /// the details of the completed on-demand rotation.
  final DateTime? onDemandRotationStartDate;

  /// The number of days between each automatic rotation. The default value is 365
  /// days.
  final int? rotationPeriodInDays;

  GetKeyRotationStatusResponse({
    this.keyId,
    this.keyRotationEnabled,
    this.nextRotationDate,
    this.onDemandRotationStartDate,
    this.rotationPeriodInDays,
  });

  factory GetKeyRotationStatusResponse.fromJson(Map<String, dynamic> json) {
    return GetKeyRotationStatusResponse(
      keyId: json['KeyId'] as String?,
      keyRotationEnabled: json['KeyRotationEnabled'] as bool?,
      nextRotationDate: timeStampFromJson(json['NextRotationDate']),
      onDemandRotationStartDate:
          timeStampFromJson(json['OnDemandRotationStartDate']),
      rotationPeriodInDays: json['RotationPeriodInDays'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final keyId = this.keyId;
    final keyRotationEnabled = this.keyRotationEnabled;
    final nextRotationDate = this.nextRotationDate;
    final onDemandRotationStartDate = this.onDemandRotationStartDate;
    final rotationPeriodInDays = this.rotationPeriodInDays;
    return {
      if (keyId != null) 'KeyId': keyId,
      if (keyRotationEnabled != null) 'KeyRotationEnabled': keyRotationEnabled,
      if (nextRotationDate != null)
        'NextRotationDate': unixTimestampToJson(nextRotationDate),
      if (onDemandRotationStartDate != null)
        'OnDemandRotationStartDate':
            unixTimestampToJson(onDemandRotationStartDate),
      if (rotationPeriodInDays != null)
        'RotationPeriodInDays': rotationPeriodInDays,
    };
  }
}

/// @nodoc
class GetParametersForImportResponse {
  /// The import token to send in a subsequent <a>ImportKeyMaterial</a> request.
  final Uint8List? importToken;

  /// The Amazon Resource Name (<a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN">key
  /// ARN</a>) of the KMS key to use in a subsequent <a>ImportKeyMaterial</a>
  /// request. This is the same KMS key specified in the
  /// <code>GetParametersForImport</code> request.
  final String? keyId;

  /// The time at which the import token and public key are no longer valid. After
  /// this time, you cannot use them to make an <a>ImportKeyMaterial</a> request
  /// and you must send another <code>GetParametersForImport</code> request to get
  /// new ones.
  final DateTime? parametersValidTo;

  /// The public key to use to encrypt the key material before importing it with
  /// <a>ImportKeyMaterial</a>.
  final Uint8List? publicKey;

  GetParametersForImportResponse({
    this.importToken,
    this.keyId,
    this.parametersValidTo,
    this.publicKey,
  });

  factory GetParametersForImportResponse.fromJson(Map<String, dynamic> json) {
    return GetParametersForImportResponse(
      importToken: _s.decodeNullableUint8List(json['ImportToken'] as String?),
      keyId: json['KeyId'] as String?,
      parametersValidTo: timeStampFromJson(json['ParametersValidTo']),
      publicKey: _s.decodeNullableUint8List(json['PublicKey'] as String?),
    );
  }

  Map<String, dynamic> toJson() {
    final importToken = this.importToken;
    final keyId = this.keyId;
    final parametersValidTo = this.parametersValidTo;
    final publicKey = this.publicKey;
    return {
      if (importToken != null) 'ImportToken': base64Encode(importToken),
      if (keyId != null) 'KeyId': keyId,
      if (parametersValidTo != null)
        'ParametersValidTo': unixTimestampToJson(parametersValidTo),
      if (publicKey != null) 'PublicKey': base64Encode(publicKey),
    };
  }
}

/// @nodoc
class GetPublicKeyResponse {
  /// Instead, use the <code>KeySpec</code> field in the <code>GetPublicKey</code>
  /// response.
  ///
  /// The <code>KeySpec</code> and <code>CustomerMasterKeySpec</code> fields have
  /// the same value. We recommend that you use the <code>KeySpec</code> field in
  /// your code. However, to avoid breaking changes, KMS supports both fields.
  final CustomerMasterKeySpec? customerMasterKeySpec;

  /// The encryption algorithms that KMS supports for this key.
  ///
  /// This information is critical. If a public key encrypts data outside of KMS
  /// by using an unsupported encryption algorithm, the ciphertext cannot be
  /// decrypted.
  ///
  /// This field appears in the response only when the <code>KeyUsage</code> of
  /// the public key is <code>ENCRYPT_DECRYPT</code>.
  final List<EncryptionAlgorithmSpec>? encryptionAlgorithms;

  /// The key agreement algorithm used to derive a shared secret. This field is
  /// present only when the KMS key has a <code>KeyUsage</code> value of
  /// <code>KEY_AGREEMENT</code>.
  final List<KeyAgreementAlgorithmSpec>? keyAgreementAlgorithms;

  /// The Amazon Resource Name (<a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN">key
  /// ARN</a>) of the asymmetric KMS key from which the public key was downloaded.
  final String? keyId;

  /// The type of the of the public key that was downloaded.
  final KeySpec? keySpec;

  /// The permitted use of the public key. Valid values for asymmetric key pairs
  /// are <code>ENCRYPT_DECRYPT</code>, <code>SIGN_VERIFY</code>, and
  /// <code>KEY_AGREEMENT</code>.
  ///
  /// This information is critical. For example, if a public key with
  /// <code>SIGN_VERIFY</code> key usage encrypts data outside of KMS, the
  /// ciphertext cannot be decrypted.
  final KeyUsageType? keyUsage;

  /// The exported public key.
  ///
  /// The value is a DER-encoded X.509 public key, also known as
  /// <code>SubjectPublicKeyInfo</code> (SPKI), as defined in <a
  /// href="https://tools.ietf.org/html/rfc5280">RFC 5280</a>. When you use the
  /// HTTP API or the Amazon Web Services CLI, the value is Base64-encoded.
  /// Otherwise, it is not Base64-encoded.
  ///
  ///
  final Uint8List? publicKey;

  /// The signing algorithms that KMS supports for this key.
  ///
  /// This field appears in the response only when the <code>KeyUsage</code> of
  /// the public key is <code>SIGN_VERIFY</code>.
  final List<SigningAlgorithmSpec>? signingAlgorithms;

  GetPublicKeyResponse({
    this.customerMasterKeySpec,
    this.encryptionAlgorithms,
    this.keyAgreementAlgorithms,
    this.keyId,
    this.keySpec,
    this.keyUsage,
    this.publicKey,
    this.signingAlgorithms,
  });

  factory GetPublicKeyResponse.fromJson(Map<String, dynamic> json) {
    return GetPublicKeyResponse(
      customerMasterKeySpec: (json['CustomerMasterKeySpec'] as String?)
          ?.let(CustomerMasterKeySpec.fromString),
      encryptionAlgorithms: (json['EncryptionAlgorithms'] as List?)
          ?.nonNulls
          .map((e) => EncryptionAlgorithmSpec.fromString((e as String)))
          .toList(),
      keyAgreementAlgorithms: (json['KeyAgreementAlgorithms'] as List?)
          ?.nonNulls
          .map((e) => KeyAgreementAlgorithmSpec.fromString((e as String)))
          .toList(),
      keyId: json['KeyId'] as String?,
      keySpec: (json['KeySpec'] as String?)?.let(KeySpec.fromString),
      keyUsage: (json['KeyUsage'] as String?)?.let(KeyUsageType.fromString),
      publicKey: _s.decodeNullableUint8List(json['PublicKey'] as String?),
      signingAlgorithms: (json['SigningAlgorithms'] as List?)
          ?.nonNulls
          .map((e) => SigningAlgorithmSpec.fromString((e as String)))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final customerMasterKeySpec = this.customerMasterKeySpec;
    final encryptionAlgorithms = this.encryptionAlgorithms;
    final keyAgreementAlgorithms = this.keyAgreementAlgorithms;
    final keyId = this.keyId;
    final keySpec = this.keySpec;
    final keyUsage = this.keyUsage;
    final publicKey = this.publicKey;
    final signingAlgorithms = this.signingAlgorithms;
    return {
      if (customerMasterKeySpec != null)
        'CustomerMasterKeySpec': customerMasterKeySpec.value,
      if (encryptionAlgorithms != null)
        'EncryptionAlgorithms':
            encryptionAlgorithms.map((e) => e.value).toList(),
      if (keyAgreementAlgorithms != null)
        'KeyAgreementAlgorithms':
            keyAgreementAlgorithms.map((e) => e.value).toList(),
      if (keyId != null) 'KeyId': keyId,
      if (keySpec != null) 'KeySpec': keySpec.value,
      if (keyUsage != null) 'KeyUsage': keyUsage.value,
      if (publicKey != null) 'PublicKey': base64Encode(publicKey),
      if (signingAlgorithms != null)
        'SigningAlgorithms': signingAlgorithms.map((e) => e.value).toList(),
    };
  }
}

/// @nodoc
class ImportKeyMaterialResponse {
  /// The Amazon Resource Name (<a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN">key
  /// ARN</a>) of the KMS key into which key material was imported.
  final String? keyId;

  /// Identifies the imported key material.
  final String? keyMaterialId;

  ImportKeyMaterialResponse({
    this.keyId,
    this.keyMaterialId,
  });

  factory ImportKeyMaterialResponse.fromJson(Map<String, dynamic> json) {
    return ImportKeyMaterialResponse(
      keyId: json['KeyId'] as String?,
      keyMaterialId: json['KeyMaterialId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final keyId = this.keyId;
    final keyMaterialId = this.keyMaterialId;
    return {
      if (keyId != null) 'KeyId': keyId,
      if (keyMaterialId != null) 'KeyMaterialId': keyMaterialId,
    };
  }
}

/// @nodoc
class ListAliasesResponse {
  /// A list of aliases.
  final List<AliasListEntry>? aliases;

  /// When <code>Truncated</code> is true, this element is present and contains
  /// the value to use for the <code>Marker</code> parameter in a subsequent
  /// request.
  final String? nextMarker;

  /// A flag that indicates whether there are more items in the list. When this
  /// value is true, the list in this response is truncated. To get more items,
  /// pass the value of the <code>NextMarker</code> element in this response to
  /// the <code>Marker</code> parameter in a subsequent request.
  final bool? truncated;

  ListAliasesResponse({
    this.aliases,
    this.nextMarker,
    this.truncated,
  });

  factory ListAliasesResponse.fromJson(Map<String, dynamic> json) {
    return ListAliasesResponse(
      aliases: (json['Aliases'] as List?)
          ?.nonNulls
          .map((e) => AliasListEntry.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextMarker: json['NextMarker'] as String?,
      truncated: json['Truncated'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final aliases = this.aliases;
    final nextMarker = this.nextMarker;
    final truncated = this.truncated;
    return {
      if (aliases != null) 'Aliases': aliases,
      if (nextMarker != null) 'NextMarker': nextMarker,
      if (truncated != null) 'Truncated': truncated,
    };
  }
}

/// @nodoc
class ListGrantsResponse {
  /// A list of grants.
  final List<GrantListEntry>? grants;

  /// When <code>Truncated</code> is true, this element is present and contains
  /// the value to use for the <code>Marker</code> parameter in a subsequent
  /// request.
  final String? nextMarker;

  /// A flag that indicates whether there are more items in the list. When this
  /// value is true, the list in this response is truncated. To get more items,
  /// pass the value of the <code>NextMarker</code> element in this response to
  /// the <code>Marker</code> parameter in a subsequent request.
  final bool? truncated;

  ListGrantsResponse({
    this.grants,
    this.nextMarker,
    this.truncated,
  });

  factory ListGrantsResponse.fromJson(Map<String, dynamic> json) {
    return ListGrantsResponse(
      grants: (json['Grants'] as List?)
          ?.nonNulls
          .map((e) => GrantListEntry.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextMarker: json['NextMarker'] as String?,
      truncated: json['Truncated'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final grants = this.grants;
    final nextMarker = this.nextMarker;
    final truncated = this.truncated;
    return {
      if (grants != null) 'Grants': grants,
      if (nextMarker != null) 'NextMarker': nextMarker,
      if (truncated != null) 'Truncated': truncated,
    };
  }
}

/// @nodoc
class ListKeyPoliciesResponse {
  /// When <code>Truncated</code> is true, this element is present and contains
  /// the value to use for the <code>Marker</code> parameter in a subsequent
  /// request.
  final String? nextMarker;

  /// A list of key policy names. The only valid value is <code>default</code>.
  final List<String>? policyNames;

  /// A flag that indicates whether there are more items in the list. When this
  /// value is true, the list in this response is truncated. To get more items,
  /// pass the value of the <code>NextMarker</code> element in this response to
  /// the <code>Marker</code> parameter in a subsequent request.
  final bool? truncated;

  ListKeyPoliciesResponse({
    this.nextMarker,
    this.policyNames,
    this.truncated,
  });

  factory ListKeyPoliciesResponse.fromJson(Map<String, dynamic> json) {
    return ListKeyPoliciesResponse(
      nextMarker: json['NextMarker'] as String?,
      policyNames: (json['PolicyNames'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      truncated: json['Truncated'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final nextMarker = this.nextMarker;
    final policyNames = this.policyNames;
    final truncated = this.truncated;
    return {
      if (nextMarker != null) 'NextMarker': nextMarker,
      if (policyNames != null) 'PolicyNames': policyNames,
      if (truncated != null) 'Truncated': truncated,
    };
  }
}

/// @nodoc
class ListKeyRotationsResponse {
  /// When <code>Truncated</code> is true, this element is present and contains
  /// the value to use for the <code>Marker</code> parameter in a subsequent
  /// request.
  final String? nextMarker;

  /// A list of completed key material rotations. When the optional input
  /// parameter <code>IncludeKeyMaterial</code> is specified with a value of
  /// <code>ALL_KEY_MATERIAL</code>, this list includes the first key material and
  /// any imported key material pending rotation.
  final List<RotationsListEntry>? rotations;

  /// A flag that indicates whether there are more items in the list. When this
  /// value is true, the list in this response is truncated. To get more items,
  /// pass the value of the <code>NextMarker</code> element in this response to
  /// the <code>Marker</code> parameter in a subsequent request.
  final bool? truncated;

  ListKeyRotationsResponse({
    this.nextMarker,
    this.rotations,
    this.truncated,
  });

  factory ListKeyRotationsResponse.fromJson(Map<String, dynamic> json) {
    return ListKeyRotationsResponse(
      nextMarker: json['NextMarker'] as String?,
      rotations: (json['Rotations'] as List?)
          ?.nonNulls
          .map((e) => RotationsListEntry.fromJson(e as Map<String, dynamic>))
          .toList(),
      truncated: json['Truncated'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final nextMarker = this.nextMarker;
    final rotations = this.rotations;
    final truncated = this.truncated;
    return {
      if (nextMarker != null) 'NextMarker': nextMarker,
      if (rotations != null) 'Rotations': rotations,
      if (truncated != null) 'Truncated': truncated,
    };
  }
}

/// @nodoc
class ListKeysResponse {
  /// A list of KMS keys.
  final List<KeyListEntry>? keys;

  /// When <code>Truncated</code> is true, this element is present and contains
  /// the value to use for the <code>Marker</code> parameter in a subsequent
  /// request.
  final String? nextMarker;

  /// A flag that indicates whether there are more items in the list. When this
  /// value is true, the list in this response is truncated. To get more items,
  /// pass the value of the <code>NextMarker</code> element in this response to
  /// the <code>Marker</code> parameter in a subsequent request.
  final bool? truncated;

  ListKeysResponse({
    this.keys,
    this.nextMarker,
    this.truncated,
  });

  factory ListKeysResponse.fromJson(Map<String, dynamic> json) {
    return ListKeysResponse(
      keys: (json['Keys'] as List?)
          ?.nonNulls
          .map((e) => KeyListEntry.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextMarker: json['NextMarker'] as String?,
      truncated: json['Truncated'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final keys = this.keys;
    final nextMarker = this.nextMarker;
    final truncated = this.truncated;
    return {
      if (keys != null) 'Keys': keys,
      if (nextMarker != null) 'NextMarker': nextMarker,
      if (truncated != null) 'Truncated': truncated,
    };
  }
}

/// @nodoc
class ListResourceTagsResponse {
  /// When <code>Truncated</code> is true, this element is present and contains
  /// the value to use for the <code>Marker</code> parameter in a subsequent
  /// request.
  ///
  /// Do not assume or infer any information from this value.
  final String? nextMarker;

  /// A list of tags. Each tag consists of a tag key and a tag value.
  /// <note>
  /// Tagging or untagging a KMS key can allow or deny permission to the KMS key.
  /// For details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/abac.html">ABAC
  /// for KMS</a> in the <i>Key Management Service Developer Guide</i>.
  /// </note>
  final List<Tag>? tags;

  /// A flag that indicates whether there are more items in the list. When this
  /// value is true, the list in this response is truncated. To get more items,
  /// pass the value of the <code>NextMarker</code> element in this response to
  /// the <code>Marker</code> parameter in a subsequent request.
  final bool? truncated;

  ListResourceTagsResponse({
    this.nextMarker,
    this.tags,
    this.truncated,
  });

  factory ListResourceTagsResponse.fromJson(Map<String, dynamic> json) {
    return ListResourceTagsResponse(
      nextMarker: json['NextMarker'] as String?,
      tags: (json['Tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
      truncated: json['Truncated'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final nextMarker = this.nextMarker;
    final tags = this.tags;
    final truncated = this.truncated;
    return {
      if (nextMarker != null) 'NextMarker': nextMarker,
      if (tags != null) 'Tags': tags,
      if (truncated != null) 'Truncated': truncated,
    };
  }
}

/// @nodoc
class ReEncryptResponse {
  /// The reencrypted data. When you use the HTTP API or the Amazon Web Services
  /// CLI, the value is Base64-encoded. Otherwise, it is not Base64-encoded.
  final Uint8List? ciphertextBlob;

  /// The encryption algorithm that was used to reencrypt the data.
  final EncryptionAlgorithmSpec? destinationEncryptionAlgorithm;

  /// The identifier of the key material used to reencrypt the data. This field is
  /// present only when data is reencrypted using a symmetric encryption KMS key.
  final String? destinationKeyMaterialId;

  /// The Amazon Resource Name (<a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN">key
  /// ARN</a>) of the KMS key that was used to reencrypt the data.
  final String? keyId;

  /// The encryption algorithm that was used to decrypt the ciphertext before it
  /// was reencrypted.
  final EncryptionAlgorithmSpec? sourceEncryptionAlgorithm;

  /// Unique identifier of the KMS key used to originally encrypt the data.
  final String? sourceKeyId;

  /// The identifier of the key material used to originally encrypt the data. This
  /// field is present only when the original encryption used a symmetric
  /// encryption KMS key.
  final String? sourceKeyMaterialId;

  ReEncryptResponse({
    this.ciphertextBlob,
    this.destinationEncryptionAlgorithm,
    this.destinationKeyMaterialId,
    this.keyId,
    this.sourceEncryptionAlgorithm,
    this.sourceKeyId,
    this.sourceKeyMaterialId,
  });

  factory ReEncryptResponse.fromJson(Map<String, dynamic> json) {
    return ReEncryptResponse(
      ciphertextBlob:
          _s.decodeNullableUint8List(json['CiphertextBlob'] as String?),
      destinationEncryptionAlgorithm:
          (json['DestinationEncryptionAlgorithm'] as String?)
              ?.let(EncryptionAlgorithmSpec.fromString),
      destinationKeyMaterialId: json['DestinationKeyMaterialId'] as String?,
      keyId: json['KeyId'] as String?,
      sourceEncryptionAlgorithm: (json['SourceEncryptionAlgorithm'] as String?)
          ?.let(EncryptionAlgorithmSpec.fromString),
      sourceKeyId: json['SourceKeyId'] as String?,
      sourceKeyMaterialId: json['SourceKeyMaterialId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final ciphertextBlob = this.ciphertextBlob;
    final destinationEncryptionAlgorithm = this.destinationEncryptionAlgorithm;
    final destinationKeyMaterialId = this.destinationKeyMaterialId;
    final keyId = this.keyId;
    final sourceEncryptionAlgorithm = this.sourceEncryptionAlgorithm;
    final sourceKeyId = this.sourceKeyId;
    final sourceKeyMaterialId = this.sourceKeyMaterialId;
    return {
      if (ciphertextBlob != null)
        'CiphertextBlob': base64Encode(ciphertextBlob),
      if (destinationEncryptionAlgorithm != null)
        'DestinationEncryptionAlgorithm': destinationEncryptionAlgorithm.value,
      if (destinationKeyMaterialId != null)
        'DestinationKeyMaterialId': destinationKeyMaterialId,
      if (keyId != null) 'KeyId': keyId,
      if (sourceEncryptionAlgorithm != null)
        'SourceEncryptionAlgorithm': sourceEncryptionAlgorithm.value,
      if (sourceKeyId != null) 'SourceKeyId': sourceKeyId,
      if (sourceKeyMaterialId != null)
        'SourceKeyMaterialId': sourceKeyMaterialId,
    };
  }
}

/// @nodoc
class ReplicateKeyResponse {
  /// Displays details about the new replica key, including its Amazon Resource
  /// Name (<a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN">key
  /// ARN</a>) and <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a>. It also includes the ARN and Amazon Web Services
  /// Region of its primary key and other replica keys.
  final KeyMetadata? replicaKeyMetadata;

  /// The key policy of the new replica key. The value is a key policy document in
  /// JSON format.
  final String? replicaPolicy;

  /// The tags on the new replica key. The value is a list of tag key and tag
  /// value pairs.
  final List<Tag>? replicaTags;

  ReplicateKeyResponse({
    this.replicaKeyMetadata,
    this.replicaPolicy,
    this.replicaTags,
  });

  factory ReplicateKeyResponse.fromJson(Map<String, dynamic> json) {
    return ReplicateKeyResponse(
      replicaKeyMetadata: json['ReplicaKeyMetadata'] != null
          ? KeyMetadata.fromJson(
              json['ReplicaKeyMetadata'] as Map<String, dynamic>)
          : null,
      replicaPolicy: json['ReplicaPolicy'] as String?,
      replicaTags: (json['ReplicaTags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final replicaKeyMetadata = this.replicaKeyMetadata;
    final replicaPolicy = this.replicaPolicy;
    final replicaTags = this.replicaTags;
    return {
      if (replicaKeyMetadata != null) 'ReplicaKeyMetadata': replicaKeyMetadata,
      if (replicaPolicy != null) 'ReplicaPolicy': replicaPolicy,
      if (replicaTags != null) 'ReplicaTags': replicaTags,
    };
  }
}

/// @nodoc
class RotateKeyOnDemandResponse {
  /// Identifies the symmetric encryption KMS key that you initiated on-demand
  /// rotation on.
  final String? keyId;

  RotateKeyOnDemandResponse({
    this.keyId,
  });

  factory RotateKeyOnDemandResponse.fromJson(Map<String, dynamic> json) {
    return RotateKeyOnDemandResponse(
      keyId: json['KeyId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final keyId = this.keyId;
    return {
      if (keyId != null) 'KeyId': keyId,
    };
  }
}

/// @nodoc
class ScheduleKeyDeletionResponse {
  /// The date and time after which KMS deletes the KMS key.
  ///
  /// If the KMS key is a multi-Region primary key with replica keys, this field
  /// does not appear. The deletion date for the primary key isn't known until its
  /// last replica key is deleted.
  final DateTime? deletionDate;

  /// The Amazon Resource Name (<a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN">key
  /// ARN</a>) of the KMS key whose deletion is scheduled.
  final String? keyId;

  /// The current status of the KMS key.
  ///
  /// For more information about how key state affects the use of a KMS key, see
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer Guide</i>.
  final KeyState? keyState;

  /// The waiting period before the KMS key is deleted.
  ///
  /// If the KMS key is a multi-Region primary key with replicas, the waiting
  /// period begins when the last of its replica keys is deleted. Otherwise, the
  /// waiting period begins immediately.
  final int? pendingWindowInDays;

  ScheduleKeyDeletionResponse({
    this.deletionDate,
    this.keyId,
    this.keyState,
    this.pendingWindowInDays,
  });

  factory ScheduleKeyDeletionResponse.fromJson(Map<String, dynamic> json) {
    return ScheduleKeyDeletionResponse(
      deletionDate: timeStampFromJson(json['DeletionDate']),
      keyId: json['KeyId'] as String?,
      keyState: (json['KeyState'] as String?)?.let(KeyState.fromString),
      pendingWindowInDays: json['PendingWindowInDays'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final deletionDate = this.deletionDate;
    final keyId = this.keyId;
    final keyState = this.keyState;
    final pendingWindowInDays = this.pendingWindowInDays;
    return {
      if (deletionDate != null)
        'DeletionDate': unixTimestampToJson(deletionDate),
      if (keyId != null) 'KeyId': keyId,
      if (keyState != null) 'KeyState': keyState.value,
      if (pendingWindowInDays != null)
        'PendingWindowInDays': pendingWindowInDays,
    };
  }
}

/// @nodoc
class SignResponse {
  /// The Amazon Resource Name (<a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN">key
  /// ARN</a>) of the asymmetric KMS key that was used to sign the message.
  final String? keyId;

  /// The cryptographic signature that was generated for the message.
  ///
  /// <ul>
  /// <li>
  /// When used with the supported RSA signing algorithms, the encoding of this
  /// value is defined by <a href="https://tools.ietf.org/html/rfc8017">PKCS #1 in
  /// RFC 8017</a>.
  /// </li>
  /// <li>
  /// When used with the <code>ECDSA_SHA_256</code>, <code>ECDSA_SHA_384</code>,
  /// or <code>ECDSA_SHA_512</code> signing algorithms, this value is a
  /// DER-encoded object as defined by ANSI X9.62–2005 and <a
  /// href="https://tools.ietf.org/html/rfc3279#section-2.2.3">RFC 3279 Section
  /// 2.2.3</a>. This is the most commonly used signature format and is
  /// appropriate for most uses.
  /// </li>
  /// </ul>
  /// When you use the HTTP API or the Amazon Web Services CLI, the value is
  /// Base64-encoded. Otherwise, it is not Base64-encoded.
  final Uint8List? signature;

  /// The signing algorithm that was used to sign the message.
  final SigningAlgorithmSpec? signingAlgorithm;

  SignResponse({
    this.keyId,
    this.signature,
    this.signingAlgorithm,
  });

  factory SignResponse.fromJson(Map<String, dynamic> json) {
    return SignResponse(
      keyId: json['KeyId'] as String?,
      signature: _s.decodeNullableUint8List(json['Signature'] as String?),
      signingAlgorithm: (json['SigningAlgorithm'] as String?)
          ?.let(SigningAlgorithmSpec.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final keyId = this.keyId;
    final signature = this.signature;
    final signingAlgorithm = this.signingAlgorithm;
    return {
      if (keyId != null) 'KeyId': keyId,
      if (signature != null) 'Signature': base64Encode(signature),
      if (signingAlgorithm != null) 'SigningAlgorithm': signingAlgorithm.value,
    };
  }
}

/// @nodoc
class UpdateCustomKeyStoreResponse {
  UpdateCustomKeyStoreResponse();

  factory UpdateCustomKeyStoreResponse.fromJson(Map<String, dynamic> _) {
    return UpdateCustomKeyStoreResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class VerifyResponse {
  /// The Amazon Resource Name (<a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN">key
  /// ARN</a>) of the asymmetric KMS key that was used to verify the signature.
  final String? keyId;

  /// A Boolean value that indicates whether the signature was verified. A value
  /// of <code>True</code> indicates that the <code>Signature</code> was produced
  /// by signing the <code>Message</code> with the specified <code>KeyID</code>
  /// and <code>SigningAlgorithm.</code> If the signature is not verified, the
  /// <code>Verify</code> operation fails with a
  /// <code>KMSInvalidSignatureException</code> exception.
  final bool? signatureValid;

  /// The signing algorithm that was used to verify the signature.
  final SigningAlgorithmSpec? signingAlgorithm;

  VerifyResponse({
    this.keyId,
    this.signatureValid,
    this.signingAlgorithm,
  });

  factory VerifyResponse.fromJson(Map<String, dynamic> json) {
    return VerifyResponse(
      keyId: json['KeyId'] as String?,
      signatureValid: json['SignatureValid'] as bool?,
      signingAlgorithm: (json['SigningAlgorithm'] as String?)
          ?.let(SigningAlgorithmSpec.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final keyId = this.keyId;
    final signatureValid = this.signatureValid;
    final signingAlgorithm = this.signingAlgorithm;
    return {
      if (keyId != null) 'KeyId': keyId,
      if (signatureValid != null) 'SignatureValid': signatureValid,
      if (signingAlgorithm != null) 'SigningAlgorithm': signingAlgorithm.value,
    };
  }
}

/// @nodoc
class VerifyMacResponse {
  /// The HMAC KMS key used in the verification.
  final String? keyId;

  /// The MAC algorithm used in the verification.
  final MacAlgorithmSpec? macAlgorithm;

  /// A Boolean value that indicates whether the HMAC was verified. A value of
  /// <code>True</code> indicates that the HMAC (<code>Mac</code>) was generated
  /// with the specified <code>Message</code>, HMAC KMS key (<code>KeyID</code>)
  /// and <code>MacAlgorithm.</code>.
  ///
  /// If the HMAC is not verified, the <code>VerifyMac</code> operation fails with
  /// a <code>KMSInvalidMacException</code> exception. This exception indicates
  /// that one or more of the inputs changed since the HMAC was computed.
  final bool? macValid;

  VerifyMacResponse({
    this.keyId,
    this.macAlgorithm,
    this.macValid,
  });

  factory VerifyMacResponse.fromJson(Map<String, dynamic> json) {
    return VerifyMacResponse(
      keyId: json['KeyId'] as String?,
      macAlgorithm:
          (json['MacAlgorithm'] as String?)?.let(MacAlgorithmSpec.fromString),
      macValid: json['MacValid'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final keyId = this.keyId;
    final macAlgorithm = this.macAlgorithm;
    final macValid = this.macValid;
    return {
      if (keyId != null) 'KeyId': keyId,
      if (macAlgorithm != null) 'MacAlgorithm': macAlgorithm.value,
      if (macValid != null) 'MacValid': macValid,
    };
  }
}

/// @nodoc
class MacAlgorithmSpec {
  static const hmacSha_224 = MacAlgorithmSpec._('HMAC_SHA_224');
  static const hmacSha_256 = MacAlgorithmSpec._('HMAC_SHA_256');
  static const hmacSha_384 = MacAlgorithmSpec._('HMAC_SHA_384');
  static const hmacSha_512 = MacAlgorithmSpec._('HMAC_SHA_512');

  final String value;

  const MacAlgorithmSpec._(this.value);

  static const values = [hmacSha_224, hmacSha_256, hmacSha_384, hmacSha_512];

  static MacAlgorithmSpec fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => MacAlgorithmSpec._(value));

  @override
  bool operator ==(other) => other is MacAlgorithmSpec && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class SigningAlgorithmSpec {
  static const rsassaPssSha_256 = SigningAlgorithmSpec._('RSASSA_PSS_SHA_256');
  static const rsassaPssSha_384 = SigningAlgorithmSpec._('RSASSA_PSS_SHA_384');
  static const rsassaPssSha_512 = SigningAlgorithmSpec._('RSASSA_PSS_SHA_512');
  static const rsassaPkcs1V1_5Sha_256 =
      SigningAlgorithmSpec._('RSASSA_PKCS1_V1_5_SHA_256');
  static const rsassaPkcs1V1_5Sha_384 =
      SigningAlgorithmSpec._('RSASSA_PKCS1_V1_5_SHA_384');
  static const rsassaPkcs1V1_5Sha_512 =
      SigningAlgorithmSpec._('RSASSA_PKCS1_V1_5_SHA_512');
  static const ecdsaSha_256 = SigningAlgorithmSpec._('ECDSA_SHA_256');
  static const ecdsaSha_384 = SigningAlgorithmSpec._('ECDSA_SHA_384');
  static const ecdsaSha_512 = SigningAlgorithmSpec._('ECDSA_SHA_512');
  static const sm2dsa = SigningAlgorithmSpec._('SM2DSA');
  static const mlDsaShake_256 = SigningAlgorithmSpec._('ML_DSA_SHAKE_256');
  static const ed25519Sha_512 = SigningAlgorithmSpec._('ED25519_SHA_512');
  static const ed25519PhSha_512 = SigningAlgorithmSpec._('ED25519_PH_SHA_512');

  final String value;

  const SigningAlgorithmSpec._(this.value);

  static const values = [
    rsassaPssSha_256,
    rsassaPssSha_384,
    rsassaPssSha_512,
    rsassaPkcs1V1_5Sha_256,
    rsassaPkcs1V1_5Sha_384,
    rsassaPkcs1V1_5Sha_512,
    ecdsaSha_256,
    ecdsaSha_384,
    ecdsaSha_512,
    sm2dsa,
    mlDsaShake_256,
    ed25519Sha_512,
    ed25519PhSha_512
  ];

  static SigningAlgorithmSpec fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => SigningAlgorithmSpec._(value));

  @override
  bool operator ==(other) =>
      other is SigningAlgorithmSpec && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class MessageType {
  static const raw = MessageType._('RAW');
  static const digest = MessageType._('DIGEST');
  static const externalMu = MessageType._('EXTERNAL_MU');

  final String value;

  const MessageType._(this.value);

  static const values = [raw, digest, externalMu];

  static MessageType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => MessageType._(value));

  @override
  bool operator ==(other) => other is MessageType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// KMS uses the authentication credential to sign requests that it sends to the
/// external key store proxy (XKS proxy) on your behalf. You establish these
/// credentials on your external key store proxy and report them to KMS.
///
/// The <code>XksProxyAuthenticationCredential</code> includes two required
/// elements.
///
/// @nodoc
class XksProxyAuthenticationCredentialType {
  /// A unique identifier for the raw secret access key.
  final String accessKeyId;

  /// A secret string of 43-64 characters. Valid characters are a-z, A-Z, 0-9, /,
  /// +, and =.
  final String rawSecretAccessKey;

  XksProxyAuthenticationCredentialType({
    required this.accessKeyId,
    required this.rawSecretAccessKey,
  });

  Map<String, dynamic> toJson() {
    final accessKeyId = this.accessKeyId;
    final rawSecretAccessKey = this.rawSecretAccessKey;
    return {
      'AccessKeyId': accessKeyId,
      'RawSecretAccessKey': rawSecretAccessKey,
    };
  }
}

/// @nodoc
class XksProxyConnectivityType {
  static const publicEndpoint = XksProxyConnectivityType._('PUBLIC_ENDPOINT');
  static const vpcEndpointService =
      XksProxyConnectivityType._('VPC_ENDPOINT_SERVICE');

  final String value;

  const XksProxyConnectivityType._(this.value);

  static const values = [publicEndpoint, vpcEndpointService];

  static XksProxyConnectivityType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => XksProxyConnectivityType._(value));

  @override
  bool operator ==(other) =>
      other is XksProxyConnectivityType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A key-value pair. A tag consists of a tag key and a tag value. Tag keys and
/// tag values are both required, but tag values can be empty (null) strings.
/// <important>
/// Do not include confidential or sensitive information in this field. This
/// field may be displayed in plaintext in CloudTrail logs and other output.
/// </important>
/// For information about the rules that apply to tag keys and tag values, see
/// <a
/// href="https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/allocation-tag-restrictions.html">User-Defined
/// Tag Restrictions</a> in the <i>Amazon Web Services Billing and Cost
/// Management User Guide</i>.
///
/// @nodoc
class Tag {
  /// The key of the tag.
  final String tagKey;

  /// The value of the tag.
  final String tagValue;

  Tag({
    required this.tagKey,
    required this.tagValue,
  });

  factory Tag.fromJson(Map<String, dynamic> json) {
    return Tag(
      tagKey: (json['TagKey'] as String?) ?? '',
      tagValue: (json['TagValue'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final tagKey = this.tagKey;
    final tagValue = this.tagValue;
    return {
      'TagKey': tagKey,
      'TagValue': tagValue,
    };
  }
}

/// @nodoc
class KeyState {
  static const creating = KeyState._('Creating');
  static const enabled = KeyState._('Enabled');
  static const disabled = KeyState._('Disabled');
  static const pendingDeletion = KeyState._('PendingDeletion');
  static const pendingImport = KeyState._('PendingImport');
  static const pendingReplicaDeletion = KeyState._('PendingReplicaDeletion');
  static const unavailable = KeyState._('Unavailable');
  static const updating = KeyState._('Updating');

  final String value;

  const KeyState._(this.value);

  static const values = [
    creating,
    enabled,
    disabled,
    pendingDeletion,
    pendingImport,
    pendingReplicaDeletion,
    unavailable,
    updating
  ];

  static KeyState fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => KeyState._(value));

  @override
  bool operator ==(other) => other is KeyState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains metadata about a KMS key.
///
/// This data type is used as a response element for the <a>CreateKey</a>,
/// <a>DescribeKey</a>, and <a>ReplicateKey</a> operations.
///
/// @nodoc
class KeyMetadata {
  /// The globally unique identifier for the KMS key.
  final String keyId;

  /// The twelve-digit account ID of the Amazon Web Services account that owns the
  /// KMS key.
  final String? awsAccountId;

  /// The Amazon Resource Name (ARN) of the KMS key. For examples, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#arn-syntax-kms">Key
  /// Management Service (KMS)</a> in the Example ARNs section of the <i>Amazon
  /// Web Services General Reference</i>.
  final String? arn;

  /// The cluster ID of the CloudHSM cluster that contains the key material for
  /// the KMS key. When you create a KMS key in an CloudHSM <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html">custom
  /// key store</a>, KMS creates the key material for the KMS key in the
  /// associated CloudHSM cluster. This field is present only when the KMS key is
  /// created in an CloudHSM key store.
  final String? cloudHsmClusterId;

  /// The date and time when the KMS key was created.
  final DateTime? creationDate;

  /// Identifies the current key material. This value is present for symmetric
  /// encryption keys with <code>AWS_KMS</code> or <code>EXTERNAL</code> origin.
  /// These KMS keys support automatic or on-demand key rotation and can have
  /// multiple key materials associated with them. KMS uses the current key
  /// material for both encryption and decryption, and the non-current key
  /// material for decryption operations only.
  final String? currentKeyMaterialId;

  /// A unique identifier for the <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-store-overview.html">custom
  /// key store</a> that contains the KMS key. This field is present only when the
  /// KMS key is created in a custom key store.
  final String? customKeyStoreId;

  /// Instead, use the <code>KeySpec</code> field.
  ///
  /// The <code>KeySpec</code> and <code>CustomerMasterKeySpec</code> fields have
  /// the same value. We recommend that you use the <code>KeySpec</code> field in
  /// your code. However, to avoid breaking changes, KMS supports both fields.
  final CustomerMasterKeySpec? customerMasterKeySpec;

  /// The date and time after which KMS deletes this KMS key. This value is
  /// present only when the KMS key is scheduled for deletion, that is, when its
  /// <code>KeyState</code> is <code>PendingDeletion</code>.
  ///
  /// When the primary key in a multi-Region key is scheduled for deletion but
  /// still has replica keys, its key state is <code>PendingReplicaDeletion</code>
  /// and the length of its waiting period is displayed in the
  /// <code>PendingDeletionWindowInDays</code> field.
  final DateTime? deletionDate;

  /// The description of the KMS key.
  final String? description;

  /// Specifies whether the KMS key is enabled. When <code>KeyState</code> is
  /// <code>Enabled</code> this value is true, otherwise it is false.
  final bool? enabled;

  /// The encryption algorithms that the KMS key supports. You cannot use the KMS
  /// key with other encryption algorithms within KMS.
  ///
  /// This value is present only when the <code>KeyUsage</code> of the KMS key is
  /// <code>ENCRYPT_DECRYPT</code>.
  final List<EncryptionAlgorithmSpec>? encryptionAlgorithms;

  /// Specifies whether the KMS key's key material expires. This value is present
  /// only when <code>Origin</code> is <code>EXTERNAL</code>, otherwise this value
  /// is omitted.
  final ExpirationModelType? expirationModel;

  /// The key agreement algorithm used to derive a shared secret.
  final List<KeyAgreementAlgorithmSpec>? keyAgreementAlgorithms;

  /// The manager of the KMS key. KMS keys in your Amazon Web Services account are
  /// either customer managed or Amazon Web Services managed. For more information
  /// about the difference, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#kms_keys">KMS
  /// keys</a> in the <i>Key Management Service Developer Guide</i>.
  final KeyManagerType? keyManager;

  /// Describes the type of key material in the KMS key.
  final KeySpec? keySpec;

  /// The current status of the KMS key.
  ///
  /// For more information about how key state affects the use of a KMS key, see
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/key-state.html">Key
  /// states of KMS keys</a> in the <i>Key Management Service Developer Guide</i>.
  final KeyState? keyState;

  /// The <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-cryptography.html#cryptographic-operations">cryptographic
  /// operations</a> for which you can use the KMS key.
  final KeyUsageType? keyUsage;

  /// The message authentication code (MAC) algorithm that the HMAC KMS key
  /// supports.
  ///
  /// This value is present only when the <code>KeyUsage</code> of the KMS key is
  /// <code>GENERATE_VERIFY_MAC</code>.
  final List<MacAlgorithmSpec>? macAlgorithms;

  /// Indicates whether the KMS key is a multi-Region (<code>True</code>) or
  /// regional (<code>False</code>) key. This value is <code>True</code> for
  /// multi-Region primary and replica keys and <code>False</code> for regional
  /// KMS keys.
  ///
  /// For more information about multi-Region keys, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-overview.html">Multi-Region
  /// keys in KMS</a> in the <i>Key Management Service Developer Guide</i>.
  final bool? multiRegion;

  /// Lists the primary and replica keys in same multi-Region key. This field is
  /// present only when the value of the <code>MultiRegion</code> field is
  /// <code>True</code>.
  ///
  /// For more information about any listed KMS key, use the <a>DescribeKey</a>
  /// operation.
  ///
  /// <ul>
  /// <li>
  /// <code>MultiRegionKeyType</code> indicates whether the KMS key is a
  /// <code>PRIMARY</code> or <code>REPLICA</code> key.
  /// </li>
  /// <li>
  /// <code>PrimaryKey</code> displays the key ARN and Region of the primary key.
  /// This field displays the current KMS key if it is the primary key.
  /// </li>
  /// <li>
  /// <code>ReplicaKeys</code> displays the key ARNs and Regions of all replica
  /// keys. This field includes the current KMS key if it is a replica key.
  /// </li>
  /// </ul>
  final MultiRegionConfiguration? multiRegionConfiguration;

  /// The source of the key material for the KMS key. When this value is
  /// <code>AWS_KMS</code>, KMS created the key material. When this value is
  /// <code>EXTERNAL</code>, the key material was imported or the KMS key doesn't
  /// have any key material. When this value is <code>AWS_CLOUDHSM</code>, the key
  /// material was created in the CloudHSM cluster associated with a custom key
  /// store.
  final OriginType? origin;

  /// The waiting period before the primary key in a multi-Region key is deleted.
  /// This waiting period begins when the last of its replica keys is deleted.
  /// This value is present only when the <code>KeyState</code> of the KMS key is
  /// <code>PendingReplicaDeletion</code>. That indicates that the KMS key is the
  /// primary key in a multi-Region key, it is scheduled for deletion, and it
  /// still has existing replica keys.
  ///
  /// When a single-Region KMS key or a multi-Region replica key is scheduled for
  /// deletion, its deletion date is displayed in the <code>DeletionDate</code>
  /// field. However, when the primary key in a multi-Region key is scheduled for
  /// deletion, its waiting period doesn't begin until all of its replica keys are
  /// deleted. This value displays that waiting period. When the last replica key
  /// in the multi-Region key is deleted, the <code>KeyState</code> of the
  /// scheduled primary key changes from <code>PendingReplicaDeletion</code> to
  /// <code>PendingDeletion</code> and the deletion date appears in the
  /// <code>DeletionDate</code> field.
  final int? pendingDeletionWindowInDays;

  /// The signing algorithms that the KMS key supports. You cannot use the KMS key
  /// with other signing algorithms within KMS.
  ///
  /// This field appears only when the <code>KeyUsage</code> of the KMS key is
  /// <code>SIGN_VERIFY</code>.
  final List<SigningAlgorithmSpec>? signingAlgorithms;

  /// The earliest time at which any imported key material permanently associated
  /// with this KMS key expires. When a key material expires, KMS deletes the key
  /// material and the KMS key becomes unusable. This value is present only for
  /// KMS keys whose <code>Origin</code> is <code>EXTERNAL</code> and the
  /// <code>ExpirationModel</code> is <code>KEY_MATERIAL_EXPIRES</code>, otherwise
  /// this value is omitted.
  final DateTime? validTo;

  /// Information about the external key that is associated with a KMS key in an
  /// external key store.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/keystore-external.html#concept-external-key">External
  /// key</a> in the <i>Key Management Service Developer Guide</i>.
  final XksKeyConfigurationType? xksKeyConfiguration;

  KeyMetadata({
    required this.keyId,
    this.awsAccountId,
    this.arn,
    this.cloudHsmClusterId,
    this.creationDate,
    this.currentKeyMaterialId,
    this.customKeyStoreId,
    this.customerMasterKeySpec,
    this.deletionDate,
    this.description,
    this.enabled,
    this.encryptionAlgorithms,
    this.expirationModel,
    this.keyAgreementAlgorithms,
    this.keyManager,
    this.keySpec,
    this.keyState,
    this.keyUsage,
    this.macAlgorithms,
    this.multiRegion,
    this.multiRegionConfiguration,
    this.origin,
    this.pendingDeletionWindowInDays,
    this.signingAlgorithms,
    this.validTo,
    this.xksKeyConfiguration,
  });

  factory KeyMetadata.fromJson(Map<String, dynamic> json) {
    return KeyMetadata(
      keyId: (json['KeyId'] as String?) ?? '',
      awsAccountId: json['AWSAccountId'] as String?,
      arn: json['Arn'] as String?,
      cloudHsmClusterId: json['CloudHsmClusterId'] as String?,
      creationDate: timeStampFromJson(json['CreationDate']),
      currentKeyMaterialId: json['CurrentKeyMaterialId'] as String?,
      customKeyStoreId: json['CustomKeyStoreId'] as String?,
      customerMasterKeySpec: (json['CustomerMasterKeySpec'] as String?)
          ?.let(CustomerMasterKeySpec.fromString),
      deletionDate: timeStampFromJson(json['DeletionDate']),
      description: json['Description'] as String?,
      enabled: json['Enabled'] as bool?,
      encryptionAlgorithms: (json['EncryptionAlgorithms'] as List?)
          ?.nonNulls
          .map((e) => EncryptionAlgorithmSpec.fromString((e as String)))
          .toList(),
      expirationModel: (json['ExpirationModel'] as String?)
          ?.let(ExpirationModelType.fromString),
      keyAgreementAlgorithms: (json['KeyAgreementAlgorithms'] as List?)
          ?.nonNulls
          .map((e) => KeyAgreementAlgorithmSpec.fromString((e as String)))
          .toList(),
      keyManager:
          (json['KeyManager'] as String?)?.let(KeyManagerType.fromString),
      keySpec: (json['KeySpec'] as String?)?.let(KeySpec.fromString),
      keyState: (json['KeyState'] as String?)?.let(KeyState.fromString),
      keyUsage: (json['KeyUsage'] as String?)?.let(KeyUsageType.fromString),
      macAlgorithms: (json['MacAlgorithms'] as List?)
          ?.nonNulls
          .map((e) => MacAlgorithmSpec.fromString((e as String)))
          .toList(),
      multiRegion: json['MultiRegion'] as bool?,
      multiRegionConfiguration: json['MultiRegionConfiguration'] != null
          ? MultiRegionConfiguration.fromJson(
              json['MultiRegionConfiguration'] as Map<String, dynamic>)
          : null,
      origin: (json['Origin'] as String?)?.let(OriginType.fromString),
      pendingDeletionWindowInDays: json['PendingDeletionWindowInDays'] as int?,
      signingAlgorithms: (json['SigningAlgorithms'] as List?)
          ?.nonNulls
          .map((e) => SigningAlgorithmSpec.fromString((e as String)))
          .toList(),
      validTo: timeStampFromJson(json['ValidTo']),
      xksKeyConfiguration: json['XksKeyConfiguration'] != null
          ? XksKeyConfigurationType.fromJson(
              json['XksKeyConfiguration'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final keyId = this.keyId;
    final awsAccountId = this.awsAccountId;
    final arn = this.arn;
    final cloudHsmClusterId = this.cloudHsmClusterId;
    final creationDate = this.creationDate;
    final currentKeyMaterialId = this.currentKeyMaterialId;
    final customKeyStoreId = this.customKeyStoreId;
    final customerMasterKeySpec = this.customerMasterKeySpec;
    final deletionDate = this.deletionDate;
    final description = this.description;
    final enabled = this.enabled;
    final encryptionAlgorithms = this.encryptionAlgorithms;
    final expirationModel = this.expirationModel;
    final keyAgreementAlgorithms = this.keyAgreementAlgorithms;
    final keyManager = this.keyManager;
    final keySpec = this.keySpec;
    final keyState = this.keyState;
    final keyUsage = this.keyUsage;
    final macAlgorithms = this.macAlgorithms;
    final multiRegion = this.multiRegion;
    final multiRegionConfiguration = this.multiRegionConfiguration;
    final origin = this.origin;
    final pendingDeletionWindowInDays = this.pendingDeletionWindowInDays;
    final signingAlgorithms = this.signingAlgorithms;
    final validTo = this.validTo;
    final xksKeyConfiguration = this.xksKeyConfiguration;
    return {
      'KeyId': keyId,
      if (awsAccountId != null) 'AWSAccountId': awsAccountId,
      if (arn != null) 'Arn': arn,
      if (cloudHsmClusterId != null) 'CloudHsmClusterId': cloudHsmClusterId,
      if (creationDate != null)
        'CreationDate': unixTimestampToJson(creationDate),
      if (currentKeyMaterialId != null)
        'CurrentKeyMaterialId': currentKeyMaterialId,
      if (customKeyStoreId != null) 'CustomKeyStoreId': customKeyStoreId,
      if (customerMasterKeySpec != null)
        'CustomerMasterKeySpec': customerMasterKeySpec.value,
      if (deletionDate != null)
        'DeletionDate': unixTimestampToJson(deletionDate),
      if (description != null) 'Description': description,
      if (enabled != null) 'Enabled': enabled,
      if (encryptionAlgorithms != null)
        'EncryptionAlgorithms':
            encryptionAlgorithms.map((e) => e.value).toList(),
      if (expirationModel != null) 'ExpirationModel': expirationModel.value,
      if (keyAgreementAlgorithms != null)
        'KeyAgreementAlgorithms':
            keyAgreementAlgorithms.map((e) => e.value).toList(),
      if (keyManager != null) 'KeyManager': keyManager.value,
      if (keySpec != null) 'KeySpec': keySpec.value,
      if (keyState != null) 'KeyState': keyState.value,
      if (keyUsage != null) 'KeyUsage': keyUsage.value,
      if (macAlgorithms != null)
        'MacAlgorithms': macAlgorithms.map((e) => e.value).toList(),
      if (multiRegion != null) 'MultiRegion': multiRegion,
      if (multiRegionConfiguration != null)
        'MultiRegionConfiguration': multiRegionConfiguration,
      if (origin != null) 'Origin': origin.value,
      if (pendingDeletionWindowInDays != null)
        'PendingDeletionWindowInDays': pendingDeletionWindowInDays,
      if (signingAlgorithms != null)
        'SigningAlgorithms': signingAlgorithms.map((e) => e.value).toList(),
      if (validTo != null) 'ValidTo': unixTimestampToJson(validTo),
      if (xksKeyConfiguration != null)
        'XksKeyConfiguration': xksKeyConfiguration,
    };
  }
}

/// @nodoc
class KeyUsageType {
  static const signVerify = KeyUsageType._('SIGN_VERIFY');
  static const encryptDecrypt = KeyUsageType._('ENCRYPT_DECRYPT');
  static const generateVerifyMac = KeyUsageType._('GENERATE_VERIFY_MAC');
  static const keyAgreement = KeyUsageType._('KEY_AGREEMENT');

  final String value;

  const KeyUsageType._(this.value);

  static const values = [
    signVerify,
    encryptDecrypt,
    generateVerifyMac,
    keyAgreement
  ];

  static KeyUsageType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => KeyUsageType._(value));

  @override
  bool operator ==(other) => other is KeyUsageType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class OriginType {
  static const awsKms = OriginType._('AWS_KMS');
  static const external = OriginType._('EXTERNAL');
  static const awsCloudhsm = OriginType._('AWS_CLOUDHSM');
  static const externalKeyStore = OriginType._('EXTERNAL_KEY_STORE');

  final String value;

  const OriginType._(this.value);

  static const values = [awsKms, external, awsCloudhsm, externalKeyStore];

  static OriginType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => OriginType._(value));

  @override
  bool operator ==(other) => other is OriginType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ExpirationModelType {
  static const keyMaterialExpires =
      ExpirationModelType._('KEY_MATERIAL_EXPIRES');
  static const keyMaterialDoesNotExpire =
      ExpirationModelType._('KEY_MATERIAL_DOES_NOT_EXPIRE');

  final String value;

  const ExpirationModelType._(this.value);

  static const values = [keyMaterialExpires, keyMaterialDoesNotExpire];

  static ExpirationModelType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ExpirationModelType._(value));

  @override
  bool operator ==(other) =>
      other is ExpirationModelType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class KeyManagerType {
  static const aws = KeyManagerType._('AWS');
  static const customer = KeyManagerType._('CUSTOMER');

  final String value;

  const KeyManagerType._(this.value);

  static const values = [aws, customer];

  static KeyManagerType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => KeyManagerType._(value));

  @override
  bool operator ==(other) => other is KeyManagerType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class CustomerMasterKeySpec {
  static const rsa_2048 = CustomerMasterKeySpec._('RSA_2048');
  static const rsa_3072 = CustomerMasterKeySpec._('RSA_3072');
  static const rsa_4096 = CustomerMasterKeySpec._('RSA_4096');
  static const eccNistP256 = CustomerMasterKeySpec._('ECC_NIST_P256');
  static const eccNistP384 = CustomerMasterKeySpec._('ECC_NIST_P384');
  static const eccNistP521 = CustomerMasterKeySpec._('ECC_NIST_P521');
  static const eccSecgP256k1 = CustomerMasterKeySpec._('ECC_SECG_P256K1');
  static const symmetricDefault = CustomerMasterKeySpec._('SYMMETRIC_DEFAULT');
  static const hmac_224 = CustomerMasterKeySpec._('HMAC_224');
  static const hmac_256 = CustomerMasterKeySpec._('HMAC_256');
  static const hmac_384 = CustomerMasterKeySpec._('HMAC_384');
  static const hmac_512 = CustomerMasterKeySpec._('HMAC_512');
  static const sm2 = CustomerMasterKeySpec._('SM2');

  final String value;

  const CustomerMasterKeySpec._(this.value);

  static const values = [
    rsa_2048,
    rsa_3072,
    rsa_4096,
    eccNistP256,
    eccNistP384,
    eccNistP521,
    eccSecgP256k1,
    symmetricDefault,
    hmac_224,
    hmac_256,
    hmac_384,
    hmac_512,
    sm2
  ];

  static CustomerMasterKeySpec fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => CustomerMasterKeySpec._(value));

  @override
  bool operator ==(other) =>
      other is CustomerMasterKeySpec && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class KeySpec {
  static const rsa_2048 = KeySpec._('RSA_2048');
  static const rsa_3072 = KeySpec._('RSA_3072');
  static const rsa_4096 = KeySpec._('RSA_4096');
  static const eccNistP256 = KeySpec._('ECC_NIST_P256');
  static const eccNistP384 = KeySpec._('ECC_NIST_P384');
  static const eccNistP521 = KeySpec._('ECC_NIST_P521');
  static const eccSecgP256k1 = KeySpec._('ECC_SECG_P256K1');
  static const symmetricDefault = KeySpec._('SYMMETRIC_DEFAULT');
  static const hmac_224 = KeySpec._('HMAC_224');
  static const hmac_256 = KeySpec._('HMAC_256');
  static const hmac_384 = KeySpec._('HMAC_384');
  static const hmac_512 = KeySpec._('HMAC_512');
  static const sm2 = KeySpec._('SM2');
  static const mlDsa_44 = KeySpec._('ML_DSA_44');
  static const mlDsa_65 = KeySpec._('ML_DSA_65');
  static const mlDsa_87 = KeySpec._('ML_DSA_87');
  static const eccNistEdwards25519 = KeySpec._('ECC_NIST_EDWARDS25519');

  final String value;

  const KeySpec._(this.value);

  static const values = [
    rsa_2048,
    rsa_3072,
    rsa_4096,
    eccNistP256,
    eccNistP384,
    eccNistP521,
    eccSecgP256k1,
    symmetricDefault,
    hmac_224,
    hmac_256,
    hmac_384,
    hmac_512,
    sm2,
    mlDsa_44,
    mlDsa_65,
    mlDsa_87,
    eccNistEdwards25519
  ];

  static KeySpec fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => KeySpec._(value));

  @override
  bool operator ==(other) => other is KeySpec && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the configuration of this multi-Region key. This field appears
/// only when the KMS key is a primary or replica of a multi-Region key.
///
/// For more information about any listed KMS key, use the <a>DescribeKey</a>
/// operation.
///
/// @nodoc
class MultiRegionConfiguration {
  /// Indicates whether the KMS key is a <code>PRIMARY</code> or
  /// <code>REPLICA</code> key.
  final MultiRegionKeyType? multiRegionKeyType;

  /// Displays the key ARN and Region of the primary key. This field includes the
  /// current KMS key if it is the primary key.
  final MultiRegionKey? primaryKey;

  /// displays the key ARNs and Regions of all replica keys. This field includes
  /// the current KMS key if it is a replica key.
  final List<MultiRegionKey>? replicaKeys;

  MultiRegionConfiguration({
    this.multiRegionKeyType,
    this.primaryKey,
    this.replicaKeys,
  });

  factory MultiRegionConfiguration.fromJson(Map<String, dynamic> json) {
    return MultiRegionConfiguration(
      multiRegionKeyType: (json['MultiRegionKeyType'] as String?)
          ?.let(MultiRegionKeyType.fromString),
      primaryKey: json['PrimaryKey'] != null
          ? MultiRegionKey.fromJson(json['PrimaryKey'] as Map<String, dynamic>)
          : null,
      replicaKeys: (json['ReplicaKeys'] as List?)
          ?.nonNulls
          .map((e) => MultiRegionKey.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final multiRegionKeyType = this.multiRegionKeyType;
    final primaryKey = this.primaryKey;
    final replicaKeys = this.replicaKeys;
    return {
      if (multiRegionKeyType != null)
        'MultiRegionKeyType': multiRegionKeyType.value,
      if (primaryKey != null) 'PrimaryKey': primaryKey,
      if (replicaKeys != null) 'ReplicaKeys': replicaKeys,
    };
  }
}

/// Information about the <a
/// href="https://docs.aws.amazon.com/kms/latest/developerguide/keystore-external.html#concept-external-key">external
/// key </a>that is associated with a KMS key in an external key store.
///
/// This element appears in a <a>CreateKey</a> or <a>DescribeKey</a> response
/// only for a KMS key in an external key store.
///
/// The <i>external key</i> is a symmetric encryption key that is hosted by an
/// external key manager outside of Amazon Web Services. When you use the KMS
/// key in an external key store in a cryptographic operation, the cryptographic
/// operation is performed in the external key manager using the specified
/// external key. For more information, see <a
/// href="https://docs.aws.amazon.com/kms/latest/developerguide/keystore-external.html#concept-external-key">External
/// key</a> in the <i>Key Management Service Developer Guide</i>.
///
/// @nodoc
class XksKeyConfigurationType {
  /// The ID of the external key in its external key manager. This is the ID that
  /// the external key store proxy uses to identify the external key.
  final String? id;

  XksKeyConfigurationType({
    this.id,
  });

  factory XksKeyConfigurationType.fromJson(Map<String, dynamic> json) {
    return XksKeyConfigurationType(
      id: json['Id'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    return {
      if (id != null) 'Id': id,
    };
  }
}

/// @nodoc
class MultiRegionKeyType {
  static const primary = MultiRegionKeyType._('PRIMARY');
  static const replica = MultiRegionKeyType._('REPLICA');

  final String value;

  const MultiRegionKeyType._(this.value);

  static const values = [primary, replica];

  static MultiRegionKeyType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => MultiRegionKeyType._(value));

  @override
  bool operator ==(other) =>
      other is MultiRegionKeyType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Describes the primary or replica key in a multi-Region key.
///
/// @nodoc
class MultiRegionKey {
  /// Displays the key ARN of a primary or replica key of a multi-Region key.
  final String? arn;

  /// Displays the Amazon Web Services Region of a primary or replica key in a
  /// multi-Region key.
  final String? region;

  MultiRegionKey({
    this.arn,
    this.region,
  });

  factory MultiRegionKey.fromJson(Map<String, dynamic> json) {
    return MultiRegionKey(
      arn: json['Arn'] as String?,
      region: json['Region'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final region = this.region;
    return {
      if (arn != null) 'Arn': arn,
      if (region != null) 'Region': region,
    };
  }
}

/// @nodoc
class KeyAgreementAlgorithmSpec {
  static const ecdh = KeyAgreementAlgorithmSpec._('ECDH');

  final String value;

  const KeyAgreementAlgorithmSpec._(this.value);

  static const values = [ecdh];

  static KeyAgreementAlgorithmSpec fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => KeyAgreementAlgorithmSpec._(value));

  @override
  bool operator ==(other) =>
      other is KeyAgreementAlgorithmSpec && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class EncryptionAlgorithmSpec {
  static const symmetricDefault =
      EncryptionAlgorithmSpec._('SYMMETRIC_DEFAULT');
  static const rsaesOaepSha_1 = EncryptionAlgorithmSpec._('RSAES_OAEP_SHA_1');
  static const rsaesOaepSha_256 =
      EncryptionAlgorithmSpec._('RSAES_OAEP_SHA_256');
  static const sm2pke = EncryptionAlgorithmSpec._('SM2PKE');

  final String value;

  const EncryptionAlgorithmSpec._(this.value);

  static const values = [
    symmetricDefault,
    rsaesOaepSha_1,
    rsaesOaepSha_256,
    sm2pke
  ];

  static EncryptionAlgorithmSpec fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => EncryptionAlgorithmSpec._(value));

  @override
  bool operator ==(other) =>
      other is EncryptionAlgorithmSpec && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class DryRunModifierType {
  static const ignoreCiphertext = DryRunModifierType._('IGNORE_CIPHERTEXT');

  final String value;

  const DryRunModifierType._(this.value);

  static const values = [ignoreCiphertext];

  static DryRunModifierType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DryRunModifierType._(value));

  @override
  bool operator ==(other) =>
      other is DryRunModifierType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about each entry in the key list.
///
/// @nodoc
class KeyListEntry {
  /// ARN of the key.
  final String? keyArn;

  /// Unique identifier of the key.
  final String? keyId;

  KeyListEntry({
    this.keyArn,
    this.keyId,
  });

  factory KeyListEntry.fromJson(Map<String, dynamic> json) {
    return KeyListEntry(
      keyArn: json['KeyArn'] as String?,
      keyId: json['KeyId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final keyArn = this.keyArn;
    final keyId = this.keyId;
    return {
      if (keyArn != null) 'KeyArn': keyArn,
      if (keyId != null) 'KeyId': keyId,
    };
  }
}

/// Each entry contains information about one of the key materials associated
/// with a KMS key.
///
/// @nodoc
class RotationsListEntry {
  /// Indicates if the key material is configured to automatically expire. There
  /// are two possible values for this field: <code>KEY_MATERIAL_EXPIRES</code>
  /// and <code>KEY_MATERIAL_DOES_NOT_EXPIRE</code>. For any key material that
  /// expires, the expiration date and time is indicated in <code>ValidTo</code>.
  /// This field is only present for symmetric encryption KMS keys with
  /// <code>EXTERNAL</code> origin.
  final ExpirationModelType? expirationModel;

  /// Indicates if the key material is currently imported into KMS. It has two
  /// possible values: <code>IMPORTED</code> or <code>PENDING_IMPORT</code>. This
  /// field is only present for symmetric encryption KMS keys with
  /// <code>EXTERNAL</code> origin.
  final ImportState? importState;

  /// Unique identifier of the key.
  final String? keyId;

  /// User-specified description of the key material. This field is only present
  /// for symmetric encryption KMS keys with <code>EXTERNAL</code> origin.
  final String? keyMaterialDescription;

  /// Unique identifier of the key material.
  final String? keyMaterialId;

  /// There are four possible values for this field: <code>CURRENT</code>,
  /// <code>NON_CURRENT</code>,
  /// <code>PENDING_MULTI_REGION_IMPORT_AND_ROTATION</code> and
  /// <code>PENDING_ROTATION</code>. KMS uses <code>CURRENT</code> key material
  /// for both encryption and decryption and <code>NON_CURRENT</code> key material
  /// only for decryption. <code>PENDING_ROTATION</code> identifies key material
  /// that has been imported for on-demand key rotation but the rotation hasn't
  /// completed. The key material state
  /// <code>PENDING_MULTI_REGION_IMPORT_AND_ROTATION</code> is unique to
  /// multi-region, symmetric encryption keys with imported key material. It
  /// indicates key material that has been imported into the primary Region key
  /// but not all of the replica Region keys. When this key material is imported
  /// in to all of the replica Region keys, the key material state will change to
  /// <code>PENDING_ROTATION</code>. Key material in
  /// <code>PENDING_MULTI_REGION_IMPORT_AND_ROTATION</code> or
  /// <code>PENDING_ROTATION</code> state is not permanently associated with the
  /// KMS key. You can delete this key material and import different key material
  /// in its place. The <code>PENDING_MULTI_REGION_IMPORT_AND_ROTATION</code> and
  /// <code>PENDING_ROTATION</code> values are only used in symmetric encryption
  /// keys with imported key material. The other values, <code>CURRENT</code> and
  /// <code>NON_CURRENT</code>, are used for all KMS keys that support automatic
  /// or on-demand key rotation.
  final KeyMaterialState? keyMaterialState;

  /// Date and time that the key material rotation completed. Formatted as Unix
  /// time. This field is not present for the first key material or an imported
  /// key material in <code>PENDING_ROTATION</code> state.
  final DateTime? rotationDate;

  /// Identifies whether the key material rotation was a scheduled <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/rotating-keys-enable-disable.html">automatic
  /// rotation</a> or an <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/rotating-keys-on-demand.html">on-demand
  /// rotation</a>. This field is not present for the first key material or an
  /// imported key material in <code>PENDING_ROTATION</code> state.
  final RotationType? rotationType;

  /// Date and time at which the key material expires. This field is only present
  /// for symmetric encryption KMS keys with <code>EXTERNAL</code> origin in
  /// rotation list entries with an <code>ExpirationModel</code> value of
  /// <code>KEY_MATERIAL_EXPIRES</code>.
  final DateTime? validTo;

  RotationsListEntry({
    this.expirationModel,
    this.importState,
    this.keyId,
    this.keyMaterialDescription,
    this.keyMaterialId,
    this.keyMaterialState,
    this.rotationDate,
    this.rotationType,
    this.validTo,
  });

  factory RotationsListEntry.fromJson(Map<String, dynamic> json) {
    return RotationsListEntry(
      expirationModel: (json['ExpirationModel'] as String?)
          ?.let(ExpirationModelType.fromString),
      importState:
          (json['ImportState'] as String?)?.let(ImportState.fromString),
      keyId: json['KeyId'] as String?,
      keyMaterialDescription: json['KeyMaterialDescription'] as String?,
      keyMaterialId: json['KeyMaterialId'] as String?,
      keyMaterialState: (json['KeyMaterialState'] as String?)
          ?.let(KeyMaterialState.fromString),
      rotationDate: timeStampFromJson(json['RotationDate']),
      rotationType:
          (json['RotationType'] as String?)?.let(RotationType.fromString),
      validTo: timeStampFromJson(json['ValidTo']),
    );
  }

  Map<String, dynamic> toJson() {
    final expirationModel = this.expirationModel;
    final importState = this.importState;
    final keyId = this.keyId;
    final keyMaterialDescription = this.keyMaterialDescription;
    final keyMaterialId = this.keyMaterialId;
    final keyMaterialState = this.keyMaterialState;
    final rotationDate = this.rotationDate;
    final rotationType = this.rotationType;
    final validTo = this.validTo;
    return {
      if (expirationModel != null) 'ExpirationModel': expirationModel.value,
      if (importState != null) 'ImportState': importState.value,
      if (keyId != null) 'KeyId': keyId,
      if (keyMaterialDescription != null)
        'KeyMaterialDescription': keyMaterialDescription,
      if (keyMaterialId != null) 'KeyMaterialId': keyMaterialId,
      if (keyMaterialState != null) 'KeyMaterialState': keyMaterialState.value,
      if (rotationDate != null)
        'RotationDate': unixTimestampToJson(rotationDate),
      if (rotationType != null) 'RotationType': rotationType.value,
      if (validTo != null) 'ValidTo': unixTimestampToJson(validTo),
    };
  }
}

/// @nodoc
class ImportState {
  static const imported = ImportState._('IMPORTED');
  static const pendingImport = ImportState._('PENDING_IMPORT');

  final String value;

  const ImportState._(this.value);

  static const values = [imported, pendingImport];

  static ImportState fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ImportState._(value));

  @override
  bool operator ==(other) => other is ImportState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class KeyMaterialState {
  static const nonCurrent = KeyMaterialState._('NON_CURRENT');
  static const current = KeyMaterialState._('CURRENT');
  static const pendingRotation = KeyMaterialState._('PENDING_ROTATION');
  static const pendingMultiRegionImportAndRotation =
      KeyMaterialState._('PENDING_MULTI_REGION_IMPORT_AND_ROTATION');

  final String value;

  const KeyMaterialState._(this.value);

  static const values = [
    nonCurrent,
    current,
    pendingRotation,
    pendingMultiRegionImportAndRotation
  ];

  static KeyMaterialState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => KeyMaterialState._(value));

  @override
  bool operator ==(other) => other is KeyMaterialState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class RotationType {
  static const automatic = RotationType._('AUTOMATIC');
  static const onDemand = RotationType._('ON_DEMAND');

  final String value;

  const RotationType._(this.value);

  static const values = [automatic, onDemand];

  static RotationType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => RotationType._(value));

  @override
  bool operator ==(other) => other is RotationType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class IncludeKeyMaterial {
  static const allKeyMaterial = IncludeKeyMaterial._('ALL_KEY_MATERIAL');
  static const rotationsOnly = IncludeKeyMaterial._('ROTATIONS_ONLY');

  final String value;

  const IncludeKeyMaterial._(this.value);

  static const values = [allKeyMaterial, rotationsOnly];

  static IncludeKeyMaterial fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => IncludeKeyMaterial._(value));

  @override
  bool operator ==(other) =>
      other is IncludeKeyMaterial && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about a grant.
///
/// @nodoc
class GrantListEntry {
  /// The constraints on the grant, such as encryption context pairs or a
  /// SourceArn, that restrict the subsequent operations the grant allows.
  final GrantConstraints? constraints;

  /// The date and time when the grant was created.
  final DateTime? creationDate;

  /// The unique identifier for the grant.
  final String? grantId;

  /// The identity that gets the permissions in the grant.
  ///
  /// When a grant is created with the <code>GranteePrincipal</code> field, the
  /// <code>ListGrants</code> response usually contains the user or role
  /// designated as the grantee principal in the grant. However, if the grantee
  /// principal is an Amazon Web Services service, the
  /// <code>GranteePrincipal</code> field contains an Amazon Web Services <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_principal.html#principal-services">service
  /// principal</a>, which might correspond to several different grantee
  /// principals, such as an IAM user, IAM role, or Amazon Web Services account.
  final String? granteePrincipal;

  /// The Amazon Web Services <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_principal.html#principal-services">service
  /// principal</a> that gets the permissions in the grant.
  final String? granteeServicePrincipal;

  /// The Amazon Web Services account under which the grant was issued.
  final String? issuingAccount;

  /// The unique identifier for the KMS key to which the grant applies.
  final String? keyId;

  /// The friendly name that identifies the grant. If a name was provided in the
  /// <a>CreateGrant</a> request, that name is returned. Otherwise this value is
  /// null.
  final String? name;

  /// The list of operations permitted by the grant.
  final List<GrantOperation>? operations;

  /// The principal that can retire the grant.
  final String? retiringPrincipal;

  /// The Amazon Web Services <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_principal.html#principal-services">service
  /// principal</a> that can retire the grant.
  final String? retiringServicePrincipal;

  GrantListEntry({
    this.constraints,
    this.creationDate,
    this.grantId,
    this.granteePrincipal,
    this.granteeServicePrincipal,
    this.issuingAccount,
    this.keyId,
    this.name,
    this.operations,
    this.retiringPrincipal,
    this.retiringServicePrincipal,
  });

  factory GrantListEntry.fromJson(Map<String, dynamic> json) {
    return GrantListEntry(
      constraints: json['Constraints'] != null
          ? GrantConstraints.fromJson(
              json['Constraints'] as Map<String, dynamic>)
          : null,
      creationDate: timeStampFromJson(json['CreationDate']),
      grantId: json['GrantId'] as String?,
      granteePrincipal: json['GranteePrincipal'] as String?,
      granteeServicePrincipal: json['GranteeServicePrincipal'] as String?,
      issuingAccount: json['IssuingAccount'] as String?,
      keyId: json['KeyId'] as String?,
      name: json['Name'] as String?,
      operations: (json['Operations'] as List?)
          ?.nonNulls
          .map((e) => GrantOperation.fromString((e as String)))
          .toList(),
      retiringPrincipal: json['RetiringPrincipal'] as String?,
      retiringServicePrincipal: json['RetiringServicePrincipal'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final constraints = this.constraints;
    final creationDate = this.creationDate;
    final grantId = this.grantId;
    final granteePrincipal = this.granteePrincipal;
    final granteeServicePrincipal = this.granteeServicePrincipal;
    final issuingAccount = this.issuingAccount;
    final keyId = this.keyId;
    final name = this.name;
    final operations = this.operations;
    final retiringPrincipal = this.retiringPrincipal;
    final retiringServicePrincipal = this.retiringServicePrincipal;
    return {
      if (constraints != null) 'Constraints': constraints,
      if (creationDate != null)
        'CreationDate': unixTimestampToJson(creationDate),
      if (grantId != null) 'GrantId': grantId,
      if (granteePrincipal != null) 'GranteePrincipal': granteePrincipal,
      if (granteeServicePrincipal != null)
        'GranteeServicePrincipal': granteeServicePrincipal,
      if (issuingAccount != null) 'IssuingAccount': issuingAccount,
      if (keyId != null) 'KeyId': keyId,
      if (name != null) 'Name': name,
      if (operations != null)
        'Operations': operations.map((e) => e.value).toList(),
      if (retiringPrincipal != null) 'RetiringPrincipal': retiringPrincipal,
      if (retiringServicePrincipal != null)
        'RetiringServicePrincipal': retiringServicePrincipal,
    };
  }
}

/// Use this structure to allow <a
/// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-cryptography.html#cryptographic-operations">cryptographic
/// operations</a> in the grant only when the operation request meets the
/// specified constraints.
///
/// KMS supports the following grant constraints:
///
/// <ul>
/// <li>
/// <code>EncryptionContextEquals</code> and
/// <code>EncryptionContextSubset</code> — These encryption context constraints
/// apply only to cryptographic operations that support an encryption context,
/// that is, all cryptographic operations with a symmetric KMS key. Encryption
/// context grant constraints are not applied to operations that do not support
/// an encryption context, such as cryptographic operations with asymmetric KMS
/// keys and management operations, such as <a>DescribeKey</a> or
/// <a>RetireGrant</a>.
/// <important>
/// In a cryptographic operation, the encryption context in the decryption
/// operation must be an exact, case-sensitive match for the keys and values in
/// the encryption context of the encryption operation. Only the order of the
/// pairs can vary.
///
/// However, in a grant constraint, the key in each key-value pair is not case
/// sensitive, but the value is case sensitive.
///
/// To avoid confusion, do not use multiple encryption context pairs that differ
/// only by case. To require a fully case-sensitive encryption context, use the
/// <code>kms:EncryptionContext:</code> and
/// <code>kms:EncryptionContextKeys</code> conditions in an IAM or key policy.
/// For details, see <a
/// href="https://docs.aws.amazon.com/kms/latest/developerguide/conditions-kms.html#conditions-kms-encryption-context">kms:EncryptionContext:context-key</a>
/// in the <i> <i>Key Management Service Developer Guide</i> </i>.
/// </important> </li>
/// <li>
/// <code>SourceArn</code> — This grant constraint allows the permissions in the
/// grant only when the request is made on behalf of a specific Amazon Web
/// Services resource, identified by its <a
/// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">Amazon
/// Resource Name (ARN)</a>. This is effectively the same as having the <a
/// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_condition-keys.html#condition-keys-sourcearn">aws:SourceArn</a>
/// global condition key in the grant. The SourceArn constraint is supported on
/// grants for all types of KMS keys and can also be applied to the
/// <a>DescribeKey</a> operation when specified in the request. However, it does
/// not apply to <a>RetireGrant</a> operation.
/// </li>
/// </ul>
///
/// @nodoc
class GrantConstraints {
  /// A list of key-value pairs that must match the encryption context in the <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-cryptography.html#cryptographic-operations">cryptographic
  /// operation</a> request. The grant allows the operation only when the
  /// encryption context in the request is the same as the encryption context
  /// specified in this constraint.
  final Map<String, String>? encryptionContextEquals;

  /// A list of key-value pairs that must be included in the encryption context of
  /// the <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/kms-cryptography.html#cryptographic-operations">cryptographic
  /// operation</a> request. The grant allows the cryptographic operation only
  /// when the encryption context in the request includes the key-value pairs
  /// specified in this constraint, although it can include additional key-value
  /// pairs.
  final Map<String, String>? encryptionContextSubset;

  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">
  /// Amazon Resource Name (ARN)</a> of an Amazon Web Services resource on behalf
  /// of which the request is made. This is effectively the same as having the <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_condition-keys.html#condition-keys-sourcearn">aws:SourceArn</a>
  /// global condition key in the grant. The SourceArn constraint ensures that the
  /// principal can use the KMS key only when the request is made on behalf of the
  /// specified resource.
  final String? sourceArn;

  GrantConstraints({
    this.encryptionContextEquals,
    this.encryptionContextSubset,
    this.sourceArn,
  });

  factory GrantConstraints.fromJson(Map<String, dynamic> json) {
    return GrantConstraints(
      encryptionContextEquals:
          (json['EncryptionContextEquals'] as Map<String, dynamic>?)
              ?.map((k, e) => MapEntry(k, e as String)),
      encryptionContextSubset:
          (json['EncryptionContextSubset'] as Map<String, dynamic>?)
              ?.map((k, e) => MapEntry(k, e as String)),
      sourceArn: json['SourceArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final encryptionContextEquals = this.encryptionContextEquals;
    final encryptionContextSubset = this.encryptionContextSubset;
    final sourceArn = this.sourceArn;
    return {
      if (encryptionContextEquals != null)
        'EncryptionContextEquals': encryptionContextEquals,
      if (encryptionContextSubset != null)
        'EncryptionContextSubset': encryptionContextSubset,
      if (sourceArn != null) 'SourceArn': sourceArn,
    };
  }
}

/// @nodoc
class GrantOperation {
  static const decrypt = GrantOperation._('Decrypt');
  static const encrypt = GrantOperation._('Encrypt');
  static const generateDataKey = GrantOperation._('GenerateDataKey');
  static const generateDataKeyWithoutPlaintext =
      GrantOperation._('GenerateDataKeyWithoutPlaintext');
  static const reEncryptFrom = GrantOperation._('ReEncryptFrom');
  static const reEncryptTo = GrantOperation._('ReEncryptTo');
  static const sign = GrantOperation._('Sign');
  static const verify = GrantOperation._('Verify');
  static const getPublicKey = GrantOperation._('GetPublicKey');
  static const createGrant = GrantOperation._('CreateGrant');
  static const retireGrant = GrantOperation._('RetireGrant');
  static const describeKey = GrantOperation._('DescribeKey');
  static const generateDataKeyPair = GrantOperation._('GenerateDataKeyPair');
  static const generateDataKeyPairWithoutPlaintext =
      GrantOperation._('GenerateDataKeyPairWithoutPlaintext');
  static const generateMac = GrantOperation._('GenerateMac');
  static const verifyMac = GrantOperation._('VerifyMac');
  static const deriveSharedSecret = GrantOperation._('DeriveSharedSecret');

  final String value;

  const GrantOperation._(this.value);

  static const values = [
    decrypt,
    encrypt,
    generateDataKey,
    generateDataKeyWithoutPlaintext,
    reEncryptFrom,
    reEncryptTo,
    sign,
    verify,
    getPublicKey,
    createGrant,
    retireGrant,
    describeKey,
    generateDataKeyPair,
    generateDataKeyPairWithoutPlaintext,
    generateMac,
    verifyMac,
    deriveSharedSecret
  ];

  static GrantOperation fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => GrantOperation._(value));

  @override
  bool operator ==(other) => other is GrantOperation && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about an alias.
///
/// @nodoc
class AliasListEntry {
  /// String that contains the key ARN.
  final String? aliasArn;

  /// String that contains the alias. This value begins with <code>alias/</code>.
  final String? aliasName;

  /// Date and time that the alias was most recently created in the account and
  /// Region. Formatted as Unix time.
  final DateTime? creationDate;

  /// Date and time that the alias was most recently associated with a KMS key in
  /// the account and Region. Formatted as Unix time.
  final DateTime? lastUpdatedDate;

  /// String that contains the key identifier of the KMS key associated with the
  /// alias.
  final String? targetKeyId;

  AliasListEntry({
    this.aliasArn,
    this.aliasName,
    this.creationDate,
    this.lastUpdatedDate,
    this.targetKeyId,
  });

  factory AliasListEntry.fromJson(Map<String, dynamic> json) {
    return AliasListEntry(
      aliasArn: json['AliasArn'] as String?,
      aliasName: json['AliasName'] as String?,
      creationDate: timeStampFromJson(json['CreationDate']),
      lastUpdatedDate: timeStampFromJson(json['LastUpdatedDate']),
      targetKeyId: json['TargetKeyId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final aliasArn = this.aliasArn;
    final aliasName = this.aliasName;
    final creationDate = this.creationDate;
    final lastUpdatedDate = this.lastUpdatedDate;
    final targetKeyId = this.targetKeyId;
    return {
      if (aliasArn != null) 'AliasArn': aliasArn,
      if (aliasName != null) 'AliasName': aliasName,
      if (creationDate != null)
        'CreationDate': unixTimestampToJson(creationDate),
      if (lastUpdatedDate != null)
        'LastUpdatedDate': unixTimestampToJson(lastUpdatedDate),
      if (targetKeyId != null) 'TargetKeyId': targetKeyId,
    };
  }
}

/// @nodoc
class ImportType {
  static const newKeyMaterial = ImportType._('NEW_KEY_MATERIAL');
  static const existingKeyMaterial = ImportType._('EXISTING_KEY_MATERIAL');

  final String value;

  const ImportType._(this.value);

  static const values = [newKeyMaterial, existingKeyMaterial];

  static ImportType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ImportType._(value));

  @override
  bool operator ==(other) => other is ImportType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class AlgorithmSpec {
  static const rsaesPkcs1V1_5 = AlgorithmSpec._('RSAES_PKCS1_V1_5');
  static const rsaesOaepSha_1 = AlgorithmSpec._('RSAES_OAEP_SHA_1');
  static const rsaesOaepSha_256 = AlgorithmSpec._('RSAES_OAEP_SHA_256');
  static const rsaAesKeyWrapSha_1 = AlgorithmSpec._('RSA_AES_KEY_WRAP_SHA_1');
  static const rsaAesKeyWrapSha_256 =
      AlgorithmSpec._('RSA_AES_KEY_WRAP_SHA_256');
  static const sm2pke = AlgorithmSpec._('SM2PKE');

  final String value;

  const AlgorithmSpec._(this.value);

  static const values = [
    rsaesPkcs1V1_5,
    rsaesOaepSha_1,
    rsaesOaepSha_256,
    rsaAesKeyWrapSha_1,
    rsaAesKeyWrapSha_256,
    sm2pke
  ];

  static AlgorithmSpec fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AlgorithmSpec._(value));

  @override
  bool operator ==(other) => other is AlgorithmSpec && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class WrappingKeySpec {
  static const rsa_2048 = WrappingKeySpec._('RSA_2048');
  static const rsa_3072 = WrappingKeySpec._('RSA_3072');
  static const rsa_4096 = WrappingKeySpec._('RSA_4096');
  static const sm2 = WrappingKeySpec._('SM2');

  final String value;

  const WrappingKeySpec._(this.value);

  static const values = [rsa_2048, rsa_3072, rsa_4096, sm2];

  static WrappingKeySpec fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => WrappingKeySpec._(value));

  @override
  bool operator ==(other) => other is WrappingKeySpec && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains usage information about the last time the KMS key was used for a
/// successful cryptographic operation.
///
/// @nodoc
class KeyLastUsageData {
  /// The CloudTrail <code>eventId</code> associated with the last successful
  /// cryptographic operation. Absent if the key has not been used since KMS began
  /// tracking.
  final String? cloudTrailEventId;

  /// The KMS request ID associated with the last successful cryptographic
  /// operation. Absent if the key has not been used since KMS began tracking.
  final String? kmsRequestId;

  /// The last successful cryptographic operation the KMS key was used for. Absent
  /// if the key has not been used since KMS began tracking.
  final KeyLastUsageTrackingOperation? operation;

  /// The date and time when the KMS key was most recently used for a successful
  /// cryptographic operation. Absent if the key has not been used since KMS began
  /// tracking.
  final DateTime? timestamp;

  KeyLastUsageData({
    this.cloudTrailEventId,
    this.kmsRequestId,
    this.operation,
    this.timestamp,
  });

  factory KeyLastUsageData.fromJson(Map<String, dynamic> json) {
    return KeyLastUsageData(
      cloudTrailEventId: json['CloudTrailEventId'] as String?,
      kmsRequestId: json['KmsRequestId'] as String?,
      operation: (json['Operation'] as String?)
          ?.let(KeyLastUsageTrackingOperation.fromString),
      timestamp: timeStampFromJson(json['Timestamp']),
    );
  }

  Map<String, dynamic> toJson() {
    final cloudTrailEventId = this.cloudTrailEventId;
    final kmsRequestId = this.kmsRequestId;
    final operation = this.operation;
    final timestamp = this.timestamp;
    return {
      if (cloudTrailEventId != null) 'CloudTrailEventId': cloudTrailEventId,
      if (kmsRequestId != null) 'KmsRequestId': kmsRequestId,
      if (operation != null) 'Operation': operation.value,
      if (timestamp != null) 'Timestamp': unixTimestampToJson(timestamp),
    };
  }
}

/// @nodoc
class KeyLastUsageTrackingOperation {
  static const decrypt = KeyLastUsageTrackingOperation._('Decrypt');
  static const deriveSharedSecret =
      KeyLastUsageTrackingOperation._('DeriveSharedSecret');
  static const encrypt = KeyLastUsageTrackingOperation._('Encrypt');
  static const generateDataKey =
      KeyLastUsageTrackingOperation._('GenerateDataKey');
  static const generateDataKeyPair =
      KeyLastUsageTrackingOperation._('GenerateDataKeyPair');
  static const generateDataKeyPairWithoutPlaintext =
      KeyLastUsageTrackingOperation._('GenerateDataKeyPairWithoutPlaintext');
  static const generateDataKeyWithoutPlaintext =
      KeyLastUsageTrackingOperation._('GenerateDataKeyWithoutPlaintext');
  static const generateMac = KeyLastUsageTrackingOperation._('GenerateMac');
  static const reEncrypt = KeyLastUsageTrackingOperation._('ReEncrypt');
  static const sign = KeyLastUsageTrackingOperation._('Sign');
  static const verify = KeyLastUsageTrackingOperation._('Verify');
  static const verifyMac = KeyLastUsageTrackingOperation._('VerifyMac');

  final String value;

  const KeyLastUsageTrackingOperation._(this.value);

  static const values = [
    decrypt,
    deriveSharedSecret,
    encrypt,
    generateDataKey,
    generateDataKeyPair,
    generateDataKeyPairWithoutPlaintext,
    generateDataKeyWithoutPlaintext,
    generateMac,
    reEncrypt,
    sign,
    verify,
    verifyMac
  ];

  static KeyLastUsageTrackingOperation fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => KeyLastUsageTrackingOperation._(value));

  @override
  bool operator ==(other) =>
      other is KeyLastUsageTrackingOperation && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the party that receives the response from the API
/// operation.
///
/// This data type is designed to support Amazon Web Services Nitro Enclaves and
/// Amazon Web Services NitroTPM, which lets you create an attested environment
/// in Amazon EC2. For information about the interaction between KMS and Amazon
/// Web Services Nitro Enclaves or Amazon Web Services NitroTPM, see <a
/// href="https://docs.aws.amazon.com/kms/latest/developerguide/cryptographic-attestation.html">Cryptographic
/// attestation support in KMS</a> in the <i>Key Management Service Developer
/// Guide</i>.
///
/// @nodoc
class RecipientInfo {
  /// The attestation document for an Amazon Web Services Nitro Enclave or a
  /// NitroTPM. This document includes the enclave's public key.
  final Uint8List? attestationDocument;

  /// The encryption algorithm that KMS should use with the public key for an
  /// Amazon Web Services Nitro Enclave or NitroTPM to encrypt plaintext values
  /// for the response. The only valid value is <code>RSAES_OAEP_SHA_256</code>.
  final KeyEncryptionMechanism? keyEncryptionAlgorithm;

  RecipientInfo({
    this.attestationDocument,
    this.keyEncryptionAlgorithm,
  });

  Map<String, dynamic> toJson() {
    final attestationDocument = this.attestationDocument;
    final keyEncryptionAlgorithm = this.keyEncryptionAlgorithm;
    return {
      if (attestationDocument != null)
        'AttestationDocument': base64Encode(attestationDocument),
      if (keyEncryptionAlgorithm != null)
        'KeyEncryptionAlgorithm': keyEncryptionAlgorithm.value,
    };
  }
}

/// @nodoc
class KeyEncryptionMechanism {
  static const rsaesOaepSha_256 =
      KeyEncryptionMechanism._('RSAES_OAEP_SHA_256');

  final String value;

  const KeyEncryptionMechanism._(this.value);

  static const values = [rsaesOaepSha_256];

  static KeyEncryptionMechanism fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => KeyEncryptionMechanism._(value));

  @override
  bool operator ==(other) =>
      other is KeyEncryptionMechanism && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class DataKeySpec {
  static const aes_256 = DataKeySpec._('AES_256');
  static const aes_128 = DataKeySpec._('AES_128');

  final String value;

  const DataKeySpec._(this.value);

  static const values = [aes_256, aes_128];

  static DataKeySpec fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => DataKeySpec._(value));

  @override
  bool operator ==(other) => other is DataKeySpec && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class DataKeyPairSpec {
  static const rsa_2048 = DataKeyPairSpec._('RSA_2048');
  static const rsa_3072 = DataKeyPairSpec._('RSA_3072');
  static const rsa_4096 = DataKeyPairSpec._('RSA_4096');
  static const eccNistP256 = DataKeyPairSpec._('ECC_NIST_P256');
  static const eccNistP384 = DataKeyPairSpec._('ECC_NIST_P384');
  static const eccNistP521 = DataKeyPairSpec._('ECC_NIST_P521');
  static const eccSecgP256k1 = DataKeyPairSpec._('ECC_SECG_P256K1');
  static const sm2 = DataKeyPairSpec._('SM2');
  static const eccNistEdwards25519 = DataKeyPairSpec._('ECC_NIST_EDWARDS25519');

  final String value;

  const DataKeyPairSpec._(this.value);

  static const values = [
    rsa_2048,
    rsa_3072,
    rsa_4096,
    eccNistP256,
    eccNistP384,
    eccNistP521,
    eccSecgP256k1,
    sm2,
    eccNistEdwards25519
  ];

  static DataKeyPairSpec fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DataKeyPairSpec._(value));

  @override
  bool operator ==(other) => other is DataKeyPairSpec && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about each custom key store in the custom key store
/// list.
///
/// @nodoc
class CustomKeyStoresListEntry {
  /// A unique identifier for the CloudHSM cluster that is associated with an
  /// CloudHSM key store. This field appears only when the
  /// <code>CustomKeyStoreType</code> is <code>AWS_CLOUDHSM</code>.
  final String? cloudHsmClusterId;

  /// Describes the connection error. This field appears in the response only when
  /// the <code>ConnectionState</code> is <code>FAILED</code>.
  ///
  /// Many failures can be resolved by updating the properties of the custom key
  /// store. To update a custom key store, disconnect it
  /// (<a>DisconnectCustomKeyStore</a>), correct the errors
  /// (<a>UpdateCustomKeyStore</a>), and try to connect again
  /// (<a>ConnectCustomKeyStore</a>). For additional help resolving these errors,
  /// see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/fix-keystore.html#fix-keystore-failed">How
  /// to Fix a Connection Failure</a> in <i>Key Management Service Developer
  /// Guide</i>.
  ///
  /// <b>All custom key stores:</b>
  ///
  /// <ul>
  /// <li>
  /// <code>INTERNAL_ERROR</code> — KMS could not complete the request due to an
  /// internal error. Retry the request. For <code>ConnectCustomKeyStore</code>
  /// requests, disconnect the custom key store before trying to connect again.
  /// </li>
  /// <li>
  /// <code>NETWORK_ERRORS</code> — Network errors are preventing KMS from
  /// connecting the custom key store to its backing key store.
  /// </li>
  /// </ul>
  /// <b>CloudHSM key stores:</b>
  ///
  /// <ul>
  /// <li>
  /// <code>CLUSTER_NOT_FOUND</code> — KMS cannot find the CloudHSM cluster with
  /// the specified cluster ID.
  /// </li>
  /// <li>
  /// <code>INSUFFICIENT_CLOUDHSM_HSMS</code> — The associated CloudHSM cluster
  /// does not contain any active HSMs. To connect a custom key store to its
  /// CloudHSM cluster, the cluster must contain at least one active HSM.
  /// </li>
  /// <li>
  /// <code>INSUFFICIENT_FREE_ADDRESSES_IN_SUBNET</code> — At least one private
  /// subnet associated with the CloudHSM cluster doesn't have any available IP
  /// addresses. A CloudHSM key store connection requires one free IP address in
  /// each of the associated private subnets, although two are preferable. For
  /// details, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/fix-keystore.html#fix-keystore-failed">How
  /// to Fix a Connection Failure</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  /// </li>
  /// <li>
  /// <code>INVALID_CREDENTIALS</code> — The <code>KeyStorePassword</code> for the
  /// custom key store doesn't match the current password of the
  /// <code>kmsuser</code> crypto user in the CloudHSM cluster. Before you can
  /// connect your custom key store to its CloudHSM cluster, you must change the
  /// <code>kmsuser</code> account password and update the
  /// <code>KeyStorePassword</code> value for the custom key store.
  /// </li>
  /// <li>
  /// <code>SUBNET_NOT_FOUND</code> — A subnet in the CloudHSM cluster
  /// configuration was deleted. If KMS cannot find all of the subnets in the
  /// cluster configuration, attempts to connect the custom key store to the
  /// CloudHSM cluster fail. To fix this error, create a cluster from a recent
  /// backup and associate it with your custom key store. (This process creates a
  /// new cluster configuration with a VPC and private subnets.) For details, see
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/fix-keystore.html#fix-keystore-failed">How
  /// to Fix a Connection Failure</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  /// </li>
  /// <li>
  /// <code>USER_LOCKED_OUT</code> — The <code>kmsuser</code> CU account is locked
  /// out of the associated CloudHSM cluster due to too many failed password
  /// attempts. Before you can connect your custom key store to its CloudHSM
  /// cluster, you must change the <code>kmsuser</code> account password and
  /// update the key store password value for the custom key store.
  /// </li>
  /// <li>
  /// <code>USER_LOGGED_IN</code> — The <code>kmsuser</code> CU account is logged
  /// into the associated CloudHSM cluster. This prevents KMS from rotating the
  /// <code>kmsuser</code> account password and logging into the cluster. Before
  /// you can connect your custom key store to its CloudHSM cluster, you must log
  /// the <code>kmsuser</code> CU out of the cluster. If you changed the
  /// <code>kmsuser</code> password to log into the cluster, you must also and
  /// update the key store password value for the custom key store. For help, see
  /// <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/fix-keystore.html#login-kmsuser-2">How
  /// to Log Out and Reconnect</a> in the <i>Key Management Service Developer
  /// Guide</i>.
  /// </li>
  /// <li>
  /// <code>USER_NOT_FOUND</code> — KMS cannot find a <code>kmsuser</code> CU
  /// account in the associated CloudHSM cluster. Before you can connect your
  /// custom key store to its CloudHSM cluster, you must create a
  /// <code>kmsuser</code> CU account in the cluster, and then update the key
  /// store password value for the custom key store.
  /// </li>
  /// </ul>
  /// <b>External key stores:</b>
  ///
  /// <ul>
  /// <li>
  /// <code>INVALID_CREDENTIALS</code> — One or both of the
  /// <code>XksProxyAuthenticationCredential</code> values is not valid on the
  /// specified external key store proxy.
  /// </li>
  /// <li>
  /// <code>XKS_PROXY_ACCESS_DENIED</code> — KMS requests are denied access to the
  /// external key store proxy. If the external key store proxy has authorization
  /// rules, verify that they permit KMS to communicate with the proxy on your
  /// behalf.
  /// </li>
  /// <li>
  /// <code>XKS_PROXY_INVALID_CONFIGURATION</code> — A configuration error is
  /// preventing the external key store from connecting to its proxy. Verify the
  /// value of the <code>XksProxyUriPath</code>.
  /// </li>
  /// <li>
  /// <code>XKS_PROXY_INVALID_RESPONSE</code> — KMS cannot interpret the response
  /// from the external key store proxy. If you see this connection error code
  /// repeatedly, notify your external key store proxy vendor.
  /// </li>
  /// <li>
  /// <code>XKS_PROXY_INVALID_TLS_CONFIGURATION</code> — KMS cannot connect to the
  /// external key store proxy because the TLS configuration is invalid. Verify
  /// that the XKS proxy supports TLS 1.2 or 1.3. Also, verify that the TLS
  /// certificate is not expired, and that it matches the hostname in the
  /// <code>XksProxyUriEndpoint</code> value, and that it is signed by a
  /// certificate authority included in the <a
  /// href="https://github.com/aws/aws-kms-xksproxy-api-spec/blob/main/TrustedCertificateAuthorities">Trusted
  /// Certificate Authorities</a> list.
  /// </li>
  /// <li>
  /// <code>XKS_PROXY_NOT_REACHABLE</code> — KMS can't communicate with your
  /// external key store proxy. Verify that the <code>XksProxyUriEndpoint</code>
  /// and <code>XksProxyUriPath</code> are correct. Use the tools for your
  /// external key store proxy to verify that the proxy is active and available on
  /// its network. Also, verify that your external key manager instances are
  /// operating properly. Connection attempts fail with this connection error code
  /// if the proxy reports that all external key manager instances are
  /// unavailable.
  /// </li>
  /// <li>
  /// <code>XKS_PROXY_TIMED_OUT</code> — KMS can connect to the external key store
  /// proxy, but the proxy does not respond to KMS in the time allotted. If you
  /// see this connection error code repeatedly, notify your external key store
  /// proxy vendor.
  /// </li>
  /// <li>
  /// <code>XKS_VPC_ENDPOINT_SERVICE_INVALID_CONFIGURATION</code> — The Amazon VPC
  /// endpoint service configuration doesn't conform to the requirements for an
  /// KMS external key store.
  ///
  /// <ul>
  /// <li>
  /// The VPC endpoint service must be an endpoint service for interface endpoints
  /// in the caller's Amazon Web Services account.
  /// </li>
  /// <li>
  /// It must have a network load balancer (NLB) connected to at least two
  /// subnets, each in a different Availability Zone.
  /// </li>
  /// <li>
  /// The <code>Allow principals</code> list must include the KMS service
  /// principal for the Region, <code>cks.kms.<region>.amazonaws.com</code>, such
  /// as <code>cks.kms.us-east-1.amazonaws.com</code>.
  /// </li>
  /// <li>
  /// It must <i>not</i> require <a
  /// href="https://docs.aws.amazon.com/vpc/latest/privatelink/create-endpoint-service.html">acceptance</a>
  /// of connection requests.
  /// </li>
  /// <li>
  /// It must have a private DNS name. The private DNS name for an external key
  /// store with <code>VPC_ENDPOINT_SERVICE</code> connectivity must be unique in
  /// its Amazon Web Services Region.
  /// </li>
  /// <li>
  /// The domain of the private DNS name must have a <a
  /// href="https://docs.aws.amazon.com/vpc/latest/privatelink/verify-domains.html">verification
  /// status</a> of <code>verified</code>.
  /// </li>
  /// <li>
  /// The <a
  /// href="https://docs.aws.amazon.com/elasticloadbalancing/latest/network/create-tls-listener.html">TLS
  /// certificate</a> specifies the private DNS hostname at which the endpoint is
  /// reachable.
  /// </li>
  /// </ul> </li>
  /// <li>
  /// <code>XKS_VPC_ENDPOINT_SERVICE_NOT_FOUND</code> — KMS can't find the VPC
  /// endpoint service that it uses to communicate with the external key store
  /// proxy. Verify that the <code>XksProxyVpcEndpointServiceName</code> is
  /// correct and the KMS service principal has service consumer permissions on
  /// the Amazon VPC endpoint service.
  /// </li>
  /// </ul>
  final ConnectionErrorCodeType? connectionErrorCode;

  /// Indicates whether the custom key store is connected to its backing key
  /// store. For an CloudHSM key store, the <code>ConnectionState</code> indicates
  /// whether it is connected to its CloudHSM cluster. For an external key store,
  /// the <code>ConnectionState</code> indicates whether it is connected to the
  /// external key store proxy that communicates with your external key manager.
  ///
  /// You can create and use KMS keys in your custom key stores only when its
  /// <code>ConnectionState</code> is <code>CONNECTED</code>.
  ///
  /// The <code>ConnectionState</code> value is <code>DISCONNECTED</code> only if
  /// the key store has never been connected or you use the
  /// <a>DisconnectCustomKeyStore</a> operation to disconnect it. If the value is
  /// <code>CONNECTED</code> but you are having trouble using the custom key
  /// store, make sure that the backing key store is reachable and active. For an
  /// CloudHSM key store, verify that its associated CloudHSM cluster is active
  /// and contains at least one active HSM. For an external key store, verify that
  /// the external key store proxy and external key manager are connected and
  /// enabled.
  ///
  /// A value of <code>FAILED</code> indicates that an attempt to connect was
  /// unsuccessful. The <code>ConnectionErrorCode</code> field in the response
  /// indicates the cause of the failure. For help resolving a connection failure,
  /// see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/fix-keystore.html">Troubleshooting
  /// a custom key store</a> in the <i>Key Management Service Developer Guide</i>.
  final ConnectionStateType? connectionState;

  /// The date and time when the custom key store was created.
  final DateTime? creationDate;

  /// A unique identifier for the custom key store.
  final String? customKeyStoreId;

  /// The user-specified friendly name for the custom key store.
  final String? customKeyStoreName;

  /// Indicates the type of the custom key store. <code>AWS_CLOUDHSM</code>
  /// indicates a custom key store backed by an CloudHSM cluster.
  /// <code>EXTERNAL_KEY_STORE</code> indicates a custom key store backed by an
  /// external key store proxy and external key manager outside of Amazon Web
  /// Services.
  final CustomKeyStoreType? customKeyStoreType;

  /// The trust anchor certificate of the CloudHSM cluster associated with an
  /// CloudHSM key store. When you <a
  /// href="https://docs.aws.amazon.com/cloudhsm/latest/userguide/initialize-cluster.html#sign-csr">initialize
  /// the cluster</a>, you create this certificate and save it in the
  /// <code>customerCA.crt</code> file.
  ///
  /// This field appears only when the <code>CustomKeyStoreType</code> is
  /// <code>AWS_CLOUDHSM</code>.
  final String? trustAnchorCertificate;

  /// Configuration settings for the external key store proxy (XKS proxy). The
  /// external key store proxy translates KMS requests into a format that your
  /// external key manager can understand. The proxy configuration includes
  /// connection information that KMS requires.
  ///
  /// This field appears only when the <code>CustomKeyStoreType</code> is
  /// <code>EXTERNAL_KEY_STORE</code>.
  final XksProxyConfigurationType? xksProxyConfiguration;

  CustomKeyStoresListEntry({
    this.cloudHsmClusterId,
    this.connectionErrorCode,
    this.connectionState,
    this.creationDate,
    this.customKeyStoreId,
    this.customKeyStoreName,
    this.customKeyStoreType,
    this.trustAnchorCertificate,
    this.xksProxyConfiguration,
  });

  factory CustomKeyStoresListEntry.fromJson(Map<String, dynamic> json) {
    return CustomKeyStoresListEntry(
      cloudHsmClusterId: json['CloudHsmClusterId'] as String?,
      connectionErrorCode: (json['ConnectionErrorCode'] as String?)
          ?.let(ConnectionErrorCodeType.fromString),
      connectionState: (json['ConnectionState'] as String?)
          ?.let(ConnectionStateType.fromString),
      creationDate: timeStampFromJson(json['CreationDate']),
      customKeyStoreId: json['CustomKeyStoreId'] as String?,
      customKeyStoreName: json['CustomKeyStoreName'] as String?,
      customKeyStoreType: (json['CustomKeyStoreType'] as String?)
          ?.let(CustomKeyStoreType.fromString),
      trustAnchorCertificate: json['TrustAnchorCertificate'] as String?,
      xksProxyConfiguration: json['XksProxyConfiguration'] != null
          ? XksProxyConfigurationType.fromJson(
              json['XksProxyConfiguration'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final cloudHsmClusterId = this.cloudHsmClusterId;
    final connectionErrorCode = this.connectionErrorCode;
    final connectionState = this.connectionState;
    final creationDate = this.creationDate;
    final customKeyStoreId = this.customKeyStoreId;
    final customKeyStoreName = this.customKeyStoreName;
    final customKeyStoreType = this.customKeyStoreType;
    final trustAnchorCertificate = this.trustAnchorCertificate;
    final xksProxyConfiguration = this.xksProxyConfiguration;
    return {
      if (cloudHsmClusterId != null) 'CloudHsmClusterId': cloudHsmClusterId,
      if (connectionErrorCode != null)
        'ConnectionErrorCode': connectionErrorCode.value,
      if (connectionState != null) 'ConnectionState': connectionState.value,
      if (creationDate != null)
        'CreationDate': unixTimestampToJson(creationDate),
      if (customKeyStoreId != null) 'CustomKeyStoreId': customKeyStoreId,
      if (customKeyStoreName != null) 'CustomKeyStoreName': customKeyStoreName,
      if (customKeyStoreType != null)
        'CustomKeyStoreType': customKeyStoreType.value,
      if (trustAnchorCertificate != null)
        'TrustAnchorCertificate': trustAnchorCertificate,
      if (xksProxyConfiguration != null)
        'XksProxyConfiguration': xksProxyConfiguration,
    };
  }
}

/// @nodoc
class ConnectionStateType {
  static const connected = ConnectionStateType._('CONNECTED');
  static const connecting = ConnectionStateType._('CONNECTING');
  static const failed = ConnectionStateType._('FAILED');
  static const disconnected = ConnectionStateType._('DISCONNECTED');
  static const disconnecting = ConnectionStateType._('DISCONNECTING');

  final String value;

  const ConnectionStateType._(this.value);

  static const values = [
    connected,
    connecting,
    failed,
    disconnected,
    disconnecting
  ];

  static ConnectionStateType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ConnectionStateType._(value));

  @override
  bool operator ==(other) =>
      other is ConnectionStateType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ConnectionErrorCodeType {
  static const invalidCredentials =
      ConnectionErrorCodeType._('INVALID_CREDENTIALS');
  static const clusterNotFound = ConnectionErrorCodeType._('CLUSTER_NOT_FOUND');
  static const networkErrors = ConnectionErrorCodeType._('NETWORK_ERRORS');
  static const internalError = ConnectionErrorCodeType._('INTERNAL_ERROR');
  static const insufficientCloudhsmHsms =
      ConnectionErrorCodeType._('INSUFFICIENT_CLOUDHSM_HSMS');
  static const userLockedOut = ConnectionErrorCodeType._('USER_LOCKED_OUT');
  static const userNotFound = ConnectionErrorCodeType._('USER_NOT_FOUND');
  static const userLoggedIn = ConnectionErrorCodeType._('USER_LOGGED_IN');
  static const subnetNotFound = ConnectionErrorCodeType._('SUBNET_NOT_FOUND');
  static const insufficientFreeAddressesInSubnet =
      ConnectionErrorCodeType._('INSUFFICIENT_FREE_ADDRESSES_IN_SUBNET');
  static const xksProxyAccessDenied =
      ConnectionErrorCodeType._('XKS_PROXY_ACCESS_DENIED');
  static const xksProxyNotReachable =
      ConnectionErrorCodeType._('XKS_PROXY_NOT_REACHABLE');
  static const xksVpcEndpointServiceNotFound =
      ConnectionErrorCodeType._('XKS_VPC_ENDPOINT_SERVICE_NOT_FOUND');
  static const xksProxyInvalidResponse =
      ConnectionErrorCodeType._('XKS_PROXY_INVALID_RESPONSE');
  static const xksProxyInvalidConfiguration =
      ConnectionErrorCodeType._('XKS_PROXY_INVALID_CONFIGURATION');
  static const xksVpcEndpointServiceInvalidConfiguration =
      ConnectionErrorCodeType._(
          'XKS_VPC_ENDPOINT_SERVICE_INVALID_CONFIGURATION');
  static const xksProxyTimedOut =
      ConnectionErrorCodeType._('XKS_PROXY_TIMED_OUT');
  static const xksProxyInvalidTlsConfiguration =
      ConnectionErrorCodeType._('XKS_PROXY_INVALID_TLS_CONFIGURATION');

  final String value;

  const ConnectionErrorCodeType._(this.value);

  static const values = [
    invalidCredentials,
    clusterNotFound,
    networkErrors,
    internalError,
    insufficientCloudhsmHsms,
    userLockedOut,
    userNotFound,
    userLoggedIn,
    subnetNotFound,
    insufficientFreeAddressesInSubnet,
    xksProxyAccessDenied,
    xksProxyNotReachable,
    xksVpcEndpointServiceNotFound,
    xksProxyInvalidResponse,
    xksProxyInvalidConfiguration,
    xksVpcEndpointServiceInvalidConfiguration,
    xksProxyTimedOut,
    xksProxyInvalidTlsConfiguration
  ];

  static ConnectionErrorCodeType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ConnectionErrorCodeType._(value));

  @override
  bool operator ==(other) =>
      other is ConnectionErrorCodeType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class CustomKeyStoreType {
  static const awsCloudhsm = CustomKeyStoreType._('AWS_CLOUDHSM');
  static const externalKeyStore = CustomKeyStoreType._('EXTERNAL_KEY_STORE');

  final String value;

  const CustomKeyStoreType._(this.value);

  static const values = [awsCloudhsm, externalKeyStore];

  static CustomKeyStoreType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => CustomKeyStoreType._(value));

  @override
  bool operator ==(other) =>
      other is CustomKeyStoreType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Detailed information about the external key store proxy (XKS proxy). Your
/// external key store proxy translates KMS requests into a format that your
/// external key manager can understand. These fields appear in a
/// <a>DescribeCustomKeyStores</a> response only when the
/// <code>CustomKeyStoreType</code> is <code>EXTERNAL_KEY_STORE</code>.
///
/// @nodoc
class XksProxyConfigurationType {
  /// The part of the external key store <a
  /// href="https://docs.aws.amazon.com/kms/latest/APIReference/API_CreateCustomKeyStore.html#KMS-CreateCustomKeyStore-request-XksProxyAuthenticationCredential">proxy
  /// authentication credential</a> that uniquely identifies the secret access
  /// key.
  final String? accessKeyId;

  /// Indicates whether the external key store proxy uses a public endpoint or an
  /// Amazon VPC endpoint service to communicate with KMS.
  final XksProxyConnectivityType? connectivity;

  /// The URI endpoint for the external key store proxy.
  ///
  /// If the external key store proxy has a public endpoint, it is displayed here.
  ///
  /// If the external key store proxy uses an Amazon VPC endpoint service name,
  /// this field displays the private DNS name associated with the VPC endpoint
  /// service.
  final String? uriEndpoint;

  /// The path to the external key store proxy APIs.
  final String? uriPath;

  /// The Amazon VPC endpoint service used to communicate with the external key
  /// store proxy. This field appears only when the external key store proxy uses
  /// an Amazon VPC endpoint service to communicate with KMS.
  final String? vpcEndpointServiceName;

  /// The Amazon Web Services account ID that owns the Amazon VPC endpoint service
  /// used to communicate with the external key store proxy (XKS). This field
  /// appears only when the XKS uses an VPC endpoint service to communicate with
  /// KMS.
  final String? vpcEndpointServiceOwner;

  XksProxyConfigurationType({
    this.accessKeyId,
    this.connectivity,
    this.uriEndpoint,
    this.uriPath,
    this.vpcEndpointServiceName,
    this.vpcEndpointServiceOwner,
  });

  factory XksProxyConfigurationType.fromJson(Map<String, dynamic> json) {
    return XksProxyConfigurationType(
      accessKeyId: json['AccessKeyId'] as String?,
      connectivity: (json['Connectivity'] as String?)
          ?.let(XksProxyConnectivityType.fromString),
      uriEndpoint: json['UriEndpoint'] as String?,
      uriPath: json['UriPath'] as String?,
      vpcEndpointServiceName: json['VpcEndpointServiceName'] as String?,
      vpcEndpointServiceOwner: json['VpcEndpointServiceOwner'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accessKeyId = this.accessKeyId;
    final connectivity = this.connectivity;
    final uriEndpoint = this.uriEndpoint;
    final uriPath = this.uriPath;
    final vpcEndpointServiceName = this.vpcEndpointServiceName;
    final vpcEndpointServiceOwner = this.vpcEndpointServiceOwner;
    return {
      if (accessKeyId != null) 'AccessKeyId': accessKeyId,
      if (connectivity != null) 'Connectivity': connectivity.value,
      if (uriEndpoint != null) 'UriEndpoint': uriEndpoint,
      if (uriPath != null) 'UriPath': uriPath,
      if (vpcEndpointServiceName != null)
        'VpcEndpointServiceName': vpcEndpointServiceName,
      if (vpcEndpointServiceOwner != null)
        'VpcEndpointServiceOwner': vpcEndpointServiceOwner,
    };
  }
}

/// @nodoc
class AlreadyExistsException extends _s.GenericAwsException {
  AlreadyExistsException({String? type, String? message})
      : super(type: type, code: 'AlreadyExistsException', message: message);
}

/// @nodoc
class CloudHsmClusterInUseException extends _s.GenericAwsException {
  CloudHsmClusterInUseException({String? type, String? message})
      : super(
            type: type,
            code: 'CloudHsmClusterInUseException',
            message: message);
}

/// @nodoc
class CloudHsmClusterInvalidConfigurationException
    extends _s.GenericAwsException {
  CloudHsmClusterInvalidConfigurationException({String? type, String? message})
      : super(
            type: type,
            code: 'CloudHsmClusterInvalidConfigurationException',
            message: message);
}

/// @nodoc
class CloudHsmClusterNotActiveException extends _s.GenericAwsException {
  CloudHsmClusterNotActiveException({String? type, String? message})
      : super(
            type: type,
            code: 'CloudHsmClusterNotActiveException',
            message: message);
}

/// @nodoc
class CloudHsmClusterNotFoundException extends _s.GenericAwsException {
  CloudHsmClusterNotFoundException({String? type, String? message})
      : super(
            type: type,
            code: 'CloudHsmClusterNotFoundException',
            message: message);
}

/// @nodoc
class CloudHsmClusterNotRelatedException extends _s.GenericAwsException {
  CloudHsmClusterNotRelatedException({String? type, String? message})
      : super(
            type: type,
            code: 'CloudHsmClusterNotRelatedException',
            message: message);
}

/// @nodoc
class ConflictException extends _s.GenericAwsException {
  ConflictException({String? type, String? message})
      : super(type: type, code: 'ConflictException', message: message);
}

/// @nodoc
class CustomKeyStoreHasCMKsException extends _s.GenericAwsException {
  CustomKeyStoreHasCMKsException({String? type, String? message})
      : super(
            type: type,
            code: 'CustomKeyStoreHasCMKsException',
            message: message);
}

/// @nodoc
class CustomKeyStoreInvalidStateException extends _s.GenericAwsException {
  CustomKeyStoreInvalidStateException({String? type, String? message})
      : super(
            type: type,
            code: 'CustomKeyStoreInvalidStateException',
            message: message);
}

/// @nodoc
class CustomKeyStoreNameInUseException extends _s.GenericAwsException {
  CustomKeyStoreNameInUseException({String? type, String? message})
      : super(
            type: type,
            code: 'CustomKeyStoreNameInUseException',
            message: message);
}

/// @nodoc
class CustomKeyStoreNotFoundException extends _s.GenericAwsException {
  CustomKeyStoreNotFoundException({String? type, String? message})
      : super(
            type: type,
            code: 'CustomKeyStoreNotFoundException',
            message: message);
}

/// @nodoc
class DependencyTimeoutException extends _s.GenericAwsException {
  DependencyTimeoutException({String? type, String? message})
      : super(type: type, code: 'DependencyTimeoutException', message: message);
}

/// @nodoc
class DisabledException extends _s.GenericAwsException {
  DisabledException({String? type, String? message})
      : super(type: type, code: 'DisabledException', message: message);
}

/// @nodoc
class DryRunOperationException extends _s.GenericAwsException {
  DryRunOperationException({String? type, String? message})
      : super(type: type, code: 'DryRunOperationException', message: message);
}

/// @nodoc
class ExpiredImportTokenException extends _s.GenericAwsException {
  ExpiredImportTokenException({String? type, String? message})
      : super(
            type: type, code: 'ExpiredImportTokenException', message: message);
}

/// @nodoc
class IncorrectKeyException extends _s.GenericAwsException {
  IncorrectKeyException({String? type, String? message})
      : super(type: type, code: 'IncorrectKeyException', message: message);
}

/// @nodoc
class IncorrectKeyMaterialException extends _s.GenericAwsException {
  IncorrectKeyMaterialException({String? type, String? message})
      : super(
            type: type,
            code: 'IncorrectKeyMaterialException',
            message: message);
}

/// @nodoc
class IncorrectTrustAnchorException extends _s.GenericAwsException {
  IncorrectTrustAnchorException({String? type, String? message})
      : super(
            type: type,
            code: 'IncorrectTrustAnchorException',
            message: message);
}

/// @nodoc
class InvalidAliasNameException extends _s.GenericAwsException {
  InvalidAliasNameException({String? type, String? message})
      : super(type: type, code: 'InvalidAliasNameException', message: message);
}

/// @nodoc
class InvalidArnException extends _s.GenericAwsException {
  InvalidArnException({String? type, String? message})
      : super(type: type, code: 'InvalidArnException', message: message);
}

/// @nodoc
class InvalidCiphertextException extends _s.GenericAwsException {
  InvalidCiphertextException({String? type, String? message})
      : super(type: type, code: 'InvalidCiphertextException', message: message);
}

/// @nodoc
class InvalidGrantIdException extends _s.GenericAwsException {
  InvalidGrantIdException({String? type, String? message})
      : super(type: type, code: 'InvalidGrantIdException', message: message);
}

/// @nodoc
class InvalidGrantTokenException extends _s.GenericAwsException {
  InvalidGrantTokenException({String? type, String? message})
      : super(type: type, code: 'InvalidGrantTokenException', message: message);
}

/// @nodoc
class InvalidImportTokenException extends _s.GenericAwsException {
  InvalidImportTokenException({String? type, String? message})
      : super(
            type: type, code: 'InvalidImportTokenException', message: message);
}

/// @nodoc
class InvalidKeyUsageException extends _s.GenericAwsException {
  InvalidKeyUsageException({String? type, String? message})
      : super(type: type, code: 'InvalidKeyUsageException', message: message);
}

/// @nodoc
class InvalidMarkerException extends _s.GenericAwsException {
  InvalidMarkerException({String? type, String? message})
      : super(type: type, code: 'InvalidMarkerException', message: message);
}

/// @nodoc
class KMSInternalException extends _s.GenericAwsException {
  KMSInternalException({String? type, String? message})
      : super(type: type, code: 'KMSInternalException', message: message);
}

/// @nodoc
class KMSInvalidMacException extends _s.GenericAwsException {
  KMSInvalidMacException({String? type, String? message})
      : super(type: type, code: 'KMSInvalidMacException', message: message);
}

/// @nodoc
class KMSInvalidSignatureException extends _s.GenericAwsException {
  KMSInvalidSignatureException({String? type, String? message})
      : super(
            type: type, code: 'KMSInvalidSignatureException', message: message);
}

/// @nodoc
class KMSInvalidStateException extends _s.GenericAwsException {
  KMSInvalidStateException({String? type, String? message})
      : super(type: type, code: 'KMSInvalidStateException', message: message);
}

/// @nodoc
class KeyUnavailableException extends _s.GenericAwsException {
  KeyUnavailableException({String? type, String? message})
      : super(type: type, code: 'KeyUnavailableException', message: message);
}

/// @nodoc
class LimitExceededException extends _s.GenericAwsException {
  LimitExceededException({String? type, String? message})
      : super(type: type, code: 'LimitExceededException', message: message);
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
class NotFoundException extends _s.GenericAwsException {
  NotFoundException({String? type, String? message})
      : super(type: type, code: 'NotFoundException', message: message);
}

/// @nodoc
class TagException extends _s.GenericAwsException {
  TagException({String? type, String? message})
      : super(type: type, code: 'TagException', message: message);
}

/// @nodoc
class UnsupportedOperationException extends _s.GenericAwsException {
  UnsupportedOperationException({String? type, String? message})
      : super(
            type: type,
            code: 'UnsupportedOperationException',
            message: message);
}

/// @nodoc
class XksKeyAlreadyInUseException extends _s.GenericAwsException {
  XksKeyAlreadyInUseException({String? type, String? message})
      : super(
            type: type, code: 'XksKeyAlreadyInUseException', message: message);
}

/// @nodoc
class XksKeyInvalidConfigurationException extends _s.GenericAwsException {
  XksKeyInvalidConfigurationException({String? type, String? message})
      : super(
            type: type,
            code: 'XksKeyInvalidConfigurationException',
            message: message);
}

/// @nodoc
class XksKeyNotFoundException extends _s.GenericAwsException {
  XksKeyNotFoundException({String? type, String? message})
      : super(type: type, code: 'XksKeyNotFoundException', message: message);
}

/// @nodoc
class XksProxyIncorrectAuthenticationCredentialException
    extends _s.GenericAwsException {
  XksProxyIncorrectAuthenticationCredentialException(
      {String? type, String? message})
      : super(
            type: type,
            code: 'XksProxyIncorrectAuthenticationCredentialException',
            message: message);
}

/// @nodoc
class XksProxyInvalidConfigurationException extends _s.GenericAwsException {
  XksProxyInvalidConfigurationException({String? type, String? message})
      : super(
            type: type,
            code: 'XksProxyInvalidConfigurationException',
            message: message);
}

/// @nodoc
class XksProxyInvalidResponseException extends _s.GenericAwsException {
  XksProxyInvalidResponseException({String? type, String? message})
      : super(
            type: type,
            code: 'XksProxyInvalidResponseException',
            message: message);
}

/// @nodoc
class XksProxyUriEndpointInUseException extends _s.GenericAwsException {
  XksProxyUriEndpointInUseException({String? type, String? message})
      : super(
            type: type,
            code: 'XksProxyUriEndpointInUseException',
            message: message);
}

/// @nodoc
class XksProxyUriInUseException extends _s.GenericAwsException {
  XksProxyUriInUseException({String? type, String? message})
      : super(type: type, code: 'XksProxyUriInUseException', message: message);
}

/// @nodoc
class XksProxyUriUnreachableException extends _s.GenericAwsException {
  XksProxyUriUnreachableException({String? type, String? message})
      : super(
            type: type,
            code: 'XksProxyUriUnreachableException',
            message: message);
}

/// @nodoc
class XksProxyVpcEndpointServiceInUseException extends _s.GenericAwsException {
  XksProxyVpcEndpointServiceInUseException({String? type, String? message})
      : super(
            type: type,
            code: 'XksProxyVpcEndpointServiceInUseException',
            message: message);
}

/// @nodoc
class XksProxyVpcEndpointServiceInvalidConfigurationException
    extends _s.GenericAwsException {
  XksProxyVpcEndpointServiceInvalidConfigurationException(
      {String? type, String? message})
      : super(
            type: type,
            code: 'XksProxyVpcEndpointServiceInvalidConfigurationException',
            message: message);
}

/// @nodoc
class XksProxyVpcEndpointServiceNotFoundException
    extends _s.GenericAwsException {
  XksProxyVpcEndpointServiceNotFoundException({String? type, String? message})
      : super(
            type: type,
            code: 'XksProxyVpcEndpointServiceNotFoundException',
            message: message);
}

final _exceptionFns = <String, _s.AwsExceptionFn>{
  'AlreadyExistsException': (type, message) =>
      AlreadyExistsException(type: type, message: message),
  'CloudHsmClusterInUseException': (type, message) =>
      CloudHsmClusterInUseException(type: type, message: message),
  'CloudHsmClusterInvalidConfigurationException': (type, message) =>
      CloudHsmClusterInvalidConfigurationException(
          type: type, message: message),
  'CloudHsmClusterNotActiveException': (type, message) =>
      CloudHsmClusterNotActiveException(type: type, message: message),
  'CloudHsmClusterNotFoundException': (type, message) =>
      CloudHsmClusterNotFoundException(type: type, message: message),
  'CloudHsmClusterNotRelatedException': (type, message) =>
      CloudHsmClusterNotRelatedException(type: type, message: message),
  'ConflictException': (type, message) =>
      ConflictException(type: type, message: message),
  'CustomKeyStoreHasCMKsException': (type, message) =>
      CustomKeyStoreHasCMKsException(type: type, message: message),
  'CustomKeyStoreInvalidStateException': (type, message) =>
      CustomKeyStoreInvalidStateException(type: type, message: message),
  'CustomKeyStoreNameInUseException': (type, message) =>
      CustomKeyStoreNameInUseException(type: type, message: message),
  'CustomKeyStoreNotFoundException': (type, message) =>
      CustomKeyStoreNotFoundException(type: type, message: message),
  'DependencyTimeoutException': (type, message) =>
      DependencyTimeoutException(type: type, message: message),
  'DisabledException': (type, message) =>
      DisabledException(type: type, message: message),
  'DryRunOperationException': (type, message) =>
      DryRunOperationException(type: type, message: message),
  'ExpiredImportTokenException': (type, message) =>
      ExpiredImportTokenException(type: type, message: message),
  'IncorrectKeyException': (type, message) =>
      IncorrectKeyException(type: type, message: message),
  'IncorrectKeyMaterialException': (type, message) =>
      IncorrectKeyMaterialException(type: type, message: message),
  'IncorrectTrustAnchorException': (type, message) =>
      IncorrectTrustAnchorException(type: type, message: message),
  'InvalidAliasNameException': (type, message) =>
      InvalidAliasNameException(type: type, message: message),
  'InvalidArnException': (type, message) =>
      InvalidArnException(type: type, message: message),
  'InvalidCiphertextException': (type, message) =>
      InvalidCiphertextException(type: type, message: message),
  'InvalidGrantIdException': (type, message) =>
      InvalidGrantIdException(type: type, message: message),
  'InvalidGrantTokenException': (type, message) =>
      InvalidGrantTokenException(type: type, message: message),
  'InvalidImportTokenException': (type, message) =>
      InvalidImportTokenException(type: type, message: message),
  'InvalidKeyUsageException': (type, message) =>
      InvalidKeyUsageException(type: type, message: message),
  'InvalidMarkerException': (type, message) =>
      InvalidMarkerException(type: type, message: message),
  'KMSInternalException': (type, message) =>
      KMSInternalException(type: type, message: message),
  'KMSInvalidMacException': (type, message) =>
      KMSInvalidMacException(type: type, message: message),
  'KMSInvalidSignatureException': (type, message) =>
      KMSInvalidSignatureException(type: type, message: message),
  'KMSInvalidStateException': (type, message) =>
      KMSInvalidStateException(type: type, message: message),
  'KeyUnavailableException': (type, message) =>
      KeyUnavailableException(type: type, message: message),
  'LimitExceededException': (type, message) =>
      LimitExceededException(type: type, message: message),
  'MalformedPolicyDocumentException': (type, message) =>
      MalformedPolicyDocumentException(type: type, message: message),
  'NotFoundException': (type, message) =>
      NotFoundException(type: type, message: message),
  'TagException': (type, message) => TagException(type: type, message: message),
  'UnsupportedOperationException': (type, message) =>
      UnsupportedOperationException(type: type, message: message),
  'XksKeyAlreadyInUseException': (type, message) =>
      XksKeyAlreadyInUseException(type: type, message: message),
  'XksKeyInvalidConfigurationException': (type, message) =>
      XksKeyInvalidConfigurationException(type: type, message: message),
  'XksKeyNotFoundException': (type, message) =>
      XksKeyNotFoundException(type: type, message: message),
  'XksProxyIncorrectAuthenticationCredentialException': (type, message) =>
      XksProxyIncorrectAuthenticationCredentialException(
          type: type, message: message),
  'XksProxyInvalidConfigurationException': (type, message) =>
      XksProxyInvalidConfigurationException(type: type, message: message),
  'XksProxyInvalidResponseException': (type, message) =>
      XksProxyInvalidResponseException(type: type, message: message),
  'XksProxyUriEndpointInUseException': (type, message) =>
      XksProxyUriEndpointInUseException(type: type, message: message),
  'XksProxyUriInUseException': (type, message) =>
      XksProxyUriInUseException(type: type, message: message),
  'XksProxyUriUnreachableException': (type, message) =>
      XksProxyUriUnreachableException(type: type, message: message),
  'XksProxyVpcEndpointServiceInUseException': (type, message) =>
      XksProxyVpcEndpointServiceInUseException(type: type, message: message),
  'XksProxyVpcEndpointServiceInvalidConfigurationException': (type, message) =>
      XksProxyVpcEndpointServiceInvalidConfigurationException(
          type: type, message: message),
  'XksProxyVpcEndpointServiceNotFoundException': (type, message) =>
      XksProxyVpcEndpointServiceNotFoundException(type: type, message: message),
};
