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

import 'v2010_08_01.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// Amazon CloudWatch enables you to publish, monitor, and manage various
/// metrics, as well as configure alarm actions based on data from metrics. This
/// guide provides detailed information about CloudWatch actions, data types,
/// parameters, and errors. For more information about CloudWatch features, see
/// <a href="https://aws.amazon.com/cloudwatch">Amazon CloudWatch</a> and the
/// <i>Amazon CloudWatch User Guide</i>.
///
/// For information about the metrics that other Amazon Web Services products
/// send to CloudWatch, see the <a
/// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/aws-services-cloudwatch-metrics.html">Amazon
/// CloudWatch Metrics and Dimensions Reference</a> in the <i>Amazon CloudWatch
/// User Guide</i>.
///
/// Use the following links to get started using the CloudWatch Query API:
///
/// : An alphabetical list of all CloudWatch actions.
///
/// : An alphabetical list of all CloudWatch data types.
///
/// <a>CommonParameters</a>: Parameters that all Query actions can use.
///
/// <a>CommonErrors</a>: Client and server errors that all actions can return.
///
/// <a
/// href="https://docs.aws.amazon.com/general/latest/gr/rande.html#cw_region">Regions
/// and Endpoints</a>: Supported regions and endpoints for all Amazon Web
/// Services products.
///
/// Alternatively, you can use one of the <a
/// href="https://aws.amazon.com/tools/#sdk">Amazon Web Services SDKs</a> to
/// access CloudWatch using an API tailored to your programming language or
/// platform.
///
/// Developers in the Amazon Web Services developer community also provide their
/// own libraries, which you can find at the following Amazon Web Services
/// developer centers:
///
/// <a href="http://aws.amazon.com/java/">Java Developer Center</a>
///
/// <a href="http://aws.amazon.com/javascript/">JavaScript Developer Center</a>
///
/// <a href="http://aws.amazon.com/mobile/">Amazon Web Services Mobile
/// Services</a>
///
/// <a href="http://aws.amazon.com/php/">PHP Developer Center</a>
///
/// <a href="http://aws.amazon.com/python/">Python Developer Center</a>
///
/// <a href="http://aws.amazon.com/ruby/">Ruby Developer Center</a>
///
/// <a href="http://aws.amazon.com/net/">Windows and .NET Developer Center</a>
class CloudWatch {
  final _s.JsonProtocol _protocol;
  factory CloudWatch({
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
      endpointPrefix: 'monitoring',
    );
    return CloudWatch._(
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
  CloudWatch._({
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

  /// Associates an Amazon Web Services Key Management Service (Amazon Web
  /// Services KMS) customer managed key with the specified dataset. After this
  /// operation completes, all data published to the dataset is encrypted at
  /// rest using the specified KMS key. Callers must have
  /// <code>kms:Decrypt</code> permission on the key to read the encrypted data.
  ///
  /// Only the <code>default</code> dataset is supported. The
  /// <code>default</code> dataset is implicit for every account in every Region
  /// — you do not need to create it before calling this operation.
  ///
  /// You can call <code>AssociateDatasetKmsKey</code> on a dataset that is
  /// already associated with a KMS key to replace the existing key with a
  /// different one. To replace a key, the caller must have
  /// <code>kms:Decrypt</code> permission on both the current key and the new
  /// key.
  ///
  /// The KMS key that you specify must meet all of the following requirements:
  ///
  /// <ul>
  /// <li>
  /// It must be a symmetric encryption KMS key (key spec
  /// <code>SYMMETRIC_DEFAULT</code>, key usage <code>ENCRYPT_DECRYPT</code>).
  /// Asymmetric keys, HMAC keys, and key material types other than
  /// <code>SYMMETRIC_DEFAULT</code> are not supported.
  /// </li>
  /// <li>
  /// It must be enabled and not pending deletion.
  /// </li>
  /// <li>
  /// Its key policy must grant the CloudWatch service principal
  /// (<code>cloudwatch.amazonaws.com</code>) these permissions:
  /// <code>kms:DescribeKey</code>, <code>kms:GenerateDataKey</code>,
  /// <code>kms:Encrypt</code>, <code>kms:Decrypt</code>, and
  /// <code>kms:ReEncrypt*</code>. Amazon CloudWatch requires these permissions
  /// to manage the data on your behalf.
  /// </li>
  /// <li>
  /// The calling principal must have <code>kms:Decrypt</code> permission on the
  /// key.
  /// </li>
  /// <li>
  /// It must be specified as a fully qualified key ARN. Key IDs, aliases, and
  /// alias ARNs are not accepted.
  /// </li>
  /// <li>
  /// It must be in the same Amazon Web Services Region as the dataset.
  /// </li>
  /// </ul>
  /// Before completing the association, Amazon CloudWatch validates the key by
  /// performing a series of dry-run KMS operations. Service-principal checks
  /// run first to verify that the key policy grants the required access to
  /// Amazon CloudWatch. These checks include <code>kms:DescribeKey</code>,
  /// <code>kms:GenerateDataKey</code>, <code>kms:Encrypt</code>,
  /// <code>kms:Decrypt</code>, and <code>kms:ReEncrypt*</code>. After those
  /// succeed, a <code>kms:Decrypt</code> dry-run is run with the caller's
  /// credentials to verify that the calling principal can use the key. When you
  /// are replacing an existing key, the caller's <code>kms:Decrypt</code>
  /// dry-run is run on the current key first, and only then on the new key.
  ///
  /// If any of these checks fails, the operation fails and the existing key
  /// association (if any) remains unchanged. Common failure causes include the
  /// key being disabled, the key policy not granting the required permissions
  /// to Amazon CloudWatch, or the caller lacking <code>kms:Decrypt</code>
  /// permission on the key.
  ///
  /// For more information about using customer managed keys with Amazon
  /// CloudWatch, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cmk-encryption.html">Encryption
  /// at rest with customer managed keys</a> in the <i>Amazon CloudWatch User
  /// Guide</i>.
  ///
  /// May throw [ConflictException].
  /// May throw [KmsAccessDeniedException].
  /// May throw [KmsKeyDisabledException].
  /// May throw [KmsKeyNotFoundException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [datasetIdentifier] :
  /// Specifies the identifier of the dataset that you want to associate the KMS
  /// key with. For the <code>default</code> dataset, you can specify either
  /// <code>default</code> or the full dataset Amazon Resource Name (ARN) in the
  /// format
  /// <code>arn:aws:cloudwatch:<i>Region</i>:<i>account-id</i>:dataset/default</code>.
  ///
  /// Parameter [kmsKeyArn] :
  /// Specifies the Amazon Resource Name (ARN) of the customer managed KMS key
  /// to associate with the dataset. The key must be a symmetric encryption KMS
  /// key (<code>SYMMETRIC_DEFAULT</code>) in the same Amazon Web Services
  /// Region as the dataset.
  ///
  /// The ARN must be in the format
  /// <code>arn:aws:kms:<i>Region</i>:<i>account-id</i>:key/<i>key-id</i>
  /// </code>. Key IDs, aliases, and alias ARNs are not accepted.
  ///
  /// For more information about KMS key ARNs, see <a
  /// href="https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN">Key
  /// ARN</a> in the <i>Amazon Web Services Key Management Service Developer
  /// Guide</i>.
  Future<void> associateDatasetKmsKey({
    required String datasetIdentifier,
    required String kmsKeyArn,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.AssociateDatasetKmsKey'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'DatasetIdentifier': datasetIdentifier,
        'KmsKeyArn': kmsKeyArn,
      },
    );
  }

  /// Deletes a specific alarm mute rule.
  ///
  /// When you delete a mute rule, any alarms that are currently being muted by
  /// that rule are immediately unmuted. If those alarms are in an ALARM state,
  /// their configured actions will trigger.
  ///
  /// This operation is idempotent. If you delete a mute rule that does not
  /// exist, the operation succeeds without returning an error.
  ///
  /// <b>Permissions</b>
  ///
  /// To delete a mute rule, you need the
  /// <code>cloudwatch:DeleteAlarmMuteRule</code> permission on the alarm mute
  /// rule resource.
  ///
  /// Parameter [alarmMuteRuleName] :
  /// The name of the alarm mute rule to delete.
  Future<void> deleteAlarmMuteRule({
    required String alarmMuteRuleName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.DeleteAlarmMuteRule'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AlarmMuteRuleName': alarmMuteRuleName,
      },
    );
  }

  /// Deletes the specified alarms. You can delete up to 100 alarms in one
  /// operation. However, this total can include no more than one composite
  /// alarm. For example, you could delete 99 metric alarms and one composite
  /// alarms with one operation, but you can't delete two composite alarms with
  /// one operation. Log alarms cannot be batch deleted.
  ///
  /// If you specify any incorrect alarm names, the alarms you specify with
  /// correct names are still deleted. Other syntax errors might result in no
  /// alarms being deleted. To confirm that alarms were deleted successfully,
  /// you can use the <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_DescribeAlarms.html">DescribeAlarms</a>
  /// operation after using <code>DeleteAlarms</code>.
  /// <note>
  /// It is possible to create a loop or cycle of composite alarms, where
  /// composite alarm A depends on composite alarm B, and composite alarm B also
  /// depends on composite alarm A. In this scenario, you can't delete any
  /// composite alarm that is part of the cycle because there is always still a
  /// composite alarm that depends on that alarm that you want to delete.
  ///
  /// To get out of such a situation, you must break the cycle by changing the
  /// rule of one of the composite alarms in the cycle to remove a dependency
  /// that creates the cycle. The simplest change to make to break a cycle is to
  /// change the <code>AlarmRule</code> of one of the alarms to
  /// <code>false</code>.
  ///
  /// Additionally, the evaluation of composite alarms stops if CloudWatch
  /// detects a cycle in the evaluation path.
  /// </note>
  ///
  /// May throw [ResourceConflict].
  /// May throw [ResourceNotFound].
  ///
  /// Parameter [alarmNames] :
  /// The alarms to be deleted. Do not enclose the alarm names in quote marks.
  Future<void> deleteAlarms({
    required List<String> alarmNames,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.DeleteAlarms'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AlarmNames': alarmNames,
      },
    );
  }

  /// Deletes the specified anomaly detection model from your account. For more
  /// information about how to delete an anomaly detection model, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Create_Anomaly_Detection_Alarm.html#Delete_Anomaly_Detection_Model">Deleting
  /// an anomaly detection model</a> in the <i>CloudWatch User Guide</i>.
  ///
  /// May throw [InternalServiceFault].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [InvalidParameterValueException].
  /// May throw [MissingRequiredParameterException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [anomalyDetectorId] :
  /// Specifies the unique identifier of the anomaly detector to delete. If you
  /// specify this parameter, you do not need to specify a metric to identify
  /// the detector.
  ///
  /// Parameter [dimensions] :
  /// The metric dimensions associated with the anomaly detection model to
  /// delete.
  ///
  /// Parameter [metricMathAnomalyDetector] :
  /// The metric math anomaly detector to be deleted.
  ///
  /// When using <code>MetricMathAnomalyDetector</code>, you cannot include
  /// following parameters in the same operation:
  ///
  /// <ul>
  /// <li>
  /// <code>Dimensions</code>,
  /// </li>
  /// <li>
  /// <code>MetricName</code>
  /// </li>
  /// <li>
  /// <code>Namespace</code>
  /// </li>
  /// <li>
  /// <code>Stat</code>
  /// </li>
  /// <li>
  /// the <code>SingleMetricAnomalyDetector</code> parameters of
  /// <code>DeleteAnomalyDetectorInput</code>
  /// </li>
  /// </ul>
  /// Instead, specify the metric math anomaly detector attributes as part of
  /// the <code>MetricMathAnomalyDetector</code> property.
  ///
  /// Parameter [metricName] :
  /// The metric name associated with the anomaly detection model to delete.
  ///
  /// Parameter [namespace] :
  /// The namespace associated with the anomaly detection model to delete.
  ///
  /// Parameter [singleMetricAnomalyDetector] :
  /// A single metric anomaly detector to be deleted.
  ///
  /// When using <code>SingleMetricAnomalyDetector</code>, you cannot include
  /// the following parameters in the same operation:
  ///
  /// <ul>
  /// <li>
  /// <code>Dimensions</code>,
  /// </li>
  /// <li>
  /// <code>MetricName</code>
  /// </li>
  /// <li>
  /// <code>Namespace</code>
  /// </li>
  /// <li>
  /// <code>Stat</code>
  /// </li>
  /// <li>
  /// the <code>MetricMathAnomalyDetector</code> parameters of
  /// <code>DeleteAnomalyDetectorInput</code>
  /// </li>
  /// </ul>
  /// Instead, specify the single metric anomaly detector attributes as part of
  /// the <code>SingleMetricAnomalyDetector</code> property.
  ///
  /// Parameter [stat] :
  /// The statistic associated with the anomaly detection model to delete.
  Future<void> deleteAnomalyDetector({
    String? anomalyDetectorId,
    List<Dimension>? dimensions,
    MetricMathAnomalyDetector? metricMathAnomalyDetector,
    String? metricName,
    String? namespace,
    SingleMetricAnomalyDetector? singleMetricAnomalyDetector,
    String? stat,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.DeleteAnomalyDetector'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (anomalyDetectorId != null) 'AnomalyDetectorId': anomalyDetectorId,
        if (dimensions != null) 'Dimensions': dimensions,
        if (metricMathAnomalyDetector != null)
          'MetricMathAnomalyDetector': metricMathAnomalyDetector,
        if (metricName != null) 'MetricName': metricName,
        if (namespace != null) 'Namespace': namespace,
        if (singleMetricAnomalyDetector != null)
          'SingleMetricAnomalyDetector': singleMetricAnomalyDetector,
        if (stat != null) 'Stat': stat,
      },
    );
  }

  /// Deletes all dashboards that you specify. You can specify up to 100
  /// dashboards to delete. If there is an error during this call, the operation
  /// attempts to delete as many dashboards as possible.
  ///
  /// May throw [ConflictException].
  /// May throw [InternalServiceFault].
  /// May throw [InvalidParameterValueException].
  ///
  /// Parameter [dashboardNames] :
  /// The dashboards to be deleted. This parameter is required.
  Future<void> deleteDashboards({
    required List<String> dashboardNames,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.DeleteDashboards'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'DashboardNames': dashboardNames,
      },
    );
  }

  /// Permanently deletes the specified Contributor Insights rules.
  ///
  /// If you create a rule, delete it, and then re-create it with the same name,
  /// historical data from the first time the rule was created might not be
  /// available.
  ///
  /// May throw [InvalidParameterValueException].
  /// May throw [MissingRequiredParameterException].
  ///
  /// Parameter [ruleNames] :
  /// An array of the rule names to delete. If you need to find out the names of
  /// your rules, use <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_DescribeInsightRules.html">DescribeInsightRules</a>.
  Future<DeleteInsightRulesOutput> deleteInsightRules({
    required List<String> ruleNames,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.DeleteInsightRules'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'RuleNames': ruleNames,
      },
    );

    return DeleteInsightRulesOutput.fromJson(jsonResponse.body);
  }

  /// Permanently deletes the metric stream that you specify.
  ///
  /// May throw [InternalServiceFault].
  /// May throw [InvalidParameterValueException].
  /// May throw [MissingRequiredParameterException].
  ///
  /// Parameter [name] :
  /// The name of the metric stream to delete.
  Future<void> deleteMetricStream({
    required String name,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.DeleteMetricStream'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
      },
    );
  }

  /// Returns the information of the current alarm contributors that are in
  /// <code>ALARM</code> state. This operation returns details about the
  /// individual time series that contribute to the alarm's state.
  ///
  /// May throw [InvalidNextToken].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [alarmName] :
  /// The name of the alarm for which to retrieve contributor information.
  ///
  /// Parameter [nextToken] :
  /// The token returned by a previous call to indicate that there is more data
  /// available.
  Future<DescribeAlarmContributorsOutput> describeAlarmContributors({
    required String alarmName,
    String? nextToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.DescribeAlarmContributors'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AlarmName': alarmName,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return DescribeAlarmContributorsOutput.fromJson(jsonResponse.body);
  }

  /// Retrieves the history for the specified alarm. You can filter the results
  /// by date range or item type. If an alarm name is not specified, the
  /// histories for either all metric alarms or all composite alarms are
  /// returned.
  ///
  /// CloudWatch retains the history of an alarm even if you delete the alarm.
  ///
  /// To use this operation and return information about a composite alarm, you
  /// must be signed on with the <code>cloudwatch:DescribeAlarmHistory</code>
  /// permission that is scoped to <code>*</code>. You can't return information
  /// about composite alarms if your
  /// <code>cloudwatch:DescribeAlarmHistory</code> permission has a narrower
  /// scope.
  ///
  /// May throw [InvalidNextToken].
  ///
  /// Parameter [alarmContributorId] :
  /// The unique identifier of a specific alarm contributor to filter the alarm
  /// history results.
  ///
  /// Parameter [alarmName] :
  /// The name of the alarm.
  ///
  /// Parameter [alarmTypes] :
  /// Use this parameter to specify whether you want the operation to return
  /// metric alarms, composite alarms, or log alarms. If you omit this
  /// parameter, only metric alarms are returned.
  ///
  /// Parameter [endDate] :
  /// The ending date to retrieve alarm history.
  ///
  /// Parameter [historyItemType] :
  /// The type of alarm histories to retrieve.
  ///
  /// Parameter [maxRecords] :
  /// The maximum number of alarm history records to retrieve.
  ///
  /// Parameter [nextToken] :
  /// The token returned by a previous call to indicate that there is more data
  /// available.
  ///
  /// Parameter [scanBy] :
  /// Specified whether to return the newest or oldest alarm history first.
  /// Specify <code>TimestampDescending</code> to have the newest event history
  /// returned first, and specify <code>TimestampAscending</code> to have the
  /// oldest history returned first.
  ///
  /// Parameter [startDate] :
  /// The starting date to retrieve alarm history.
  Future<DescribeAlarmHistoryOutput> describeAlarmHistory({
    String? alarmContributorId,
    String? alarmName,
    List<AlarmType>? alarmTypes,
    DateTime? endDate,
    HistoryItemType? historyItemType,
    int? maxRecords,
    String? nextToken,
    ScanBy? scanBy,
    DateTime? startDate,
  }) async {
    _s.validateNumRange(
      'maxRecords',
      maxRecords,
      1,
      100,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.DescribeAlarmHistory'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (alarmContributorId != null)
          'AlarmContributorId': alarmContributorId,
        if (alarmName != null) 'AlarmName': alarmName,
        if (alarmTypes != null)
          'AlarmTypes': alarmTypes.map((e) => e.value).toList(),
        if (endDate != null) 'EndDate': unixTimestampToJson(endDate),
        if (historyItemType != null) 'HistoryItemType': historyItemType.value,
        if (maxRecords != null) 'MaxRecords': maxRecords,
        if (nextToken != null) 'NextToken': nextToken,
        if (scanBy != null) 'ScanBy': scanBy.value,
        if (startDate != null) 'StartDate': unixTimestampToJson(startDate),
      },
    );

    return DescribeAlarmHistoryOutput.fromJson(jsonResponse.body);
  }

  /// Retrieves the specified alarms. You can filter the results by specifying a
  /// prefix for the alarm name, the alarm state, or a prefix for any action.
  ///
  /// To use this operation and return information about composite alarms, you
  /// must be signed on with the <code>cloudwatch:DescribeAlarms</code>
  /// permission that is scoped to <code>*</code>. You can't return information
  /// about composite alarms if your <code>cloudwatch:DescribeAlarms</code>
  /// permission has a narrower scope.
  ///
  /// May throw [InvalidNextToken].
  ///
  /// Parameter [actionPrefix] :
  /// Use this parameter to filter the results of the operation to only those
  /// alarms that use a certain alarm action. For example, you could specify the
  /// ARN of an SNS topic to find all alarms that send notifications to that
  /// topic.
  ///
  /// Parameter [alarmNamePrefix] :
  /// An alarm name prefix. If you specify this parameter, you receive
  /// information about all alarms that have names that start with this prefix.
  ///
  /// If this parameter is specified, you cannot specify
  /// <code>AlarmNames</code>.
  ///
  /// Parameter [alarmNames] :
  /// The names of the alarms to retrieve information about.
  ///
  /// Parameter [alarmTypes] :
  /// Use this parameter to specify whether you want the operation to return
  /// metric alarms, composite alarms, or log alarms. If you omit this
  /// parameter, only metric alarms are returned, even if composite alarms or
  /// log alarms exist in the account.
  ///
  /// For example, if you omit this parameter or specify
  /// <code>MetricAlarms</code>, the operation returns only a list of metric
  /// alarms. It does not return any composite alarms or log alarms, even if
  /// they exist in the account.
  ///
  /// If you specify <code>CompositeAlarms</code>, the operation returns only a
  /// list of composite alarms, and does not return any metric alarms or log
  /// alarms.
  ///
  /// If you specify <code>LogAlarms</code>, the operation returns only a list
  /// of log alarms, and does not return any metric alarms or composite alarms.
  ///
  /// Parameter [childrenOfAlarmName] :
  /// If you use this parameter and specify the name of a composite alarm, the
  /// operation returns information about the "children" alarms of the alarm you
  /// specify. These are the metric alarms and composite alarms referenced in
  /// the <code>AlarmRule</code> field of the composite alarm that you specify
  /// in <code>ChildrenOfAlarmName</code>. Information about the composite alarm
  /// that you name in <code>ChildrenOfAlarmName</code> is not returned.
  ///
  /// If you specify <code>ChildrenOfAlarmName</code>, you cannot specify any
  /// other parameters in the request except for <code>MaxRecords</code> and
  /// <code>NextToken</code>. If you do so, you receive a validation error.
  /// <note>
  /// Only the <code>Alarm Name</code>, <code>ARN</code>,
  /// <code>StateValue</code> (OK/ALARM/INSUFFICIENT_DATA), and
  /// <code>StateUpdatedTimestamp</code> information are returned by this
  /// operation when you use this parameter. To get complete information about
  /// these alarms, perform another <code>DescribeAlarms</code> operation and
  /// specify the parent alarm names in the <code>AlarmNames</code> parameter.
  /// </note>
  ///
  /// Parameter [maxRecords] :
  /// The maximum number of alarm descriptions to retrieve.
  ///
  /// Parameter [nextToken] :
  /// The token returned by a previous call to indicate that there is more data
  /// available.
  ///
  /// Parameter [parentsOfAlarmName] :
  /// If you use this parameter and specify the name of a metric or composite
  /// alarm, the operation returns information about the "parent" alarms of the
  /// alarm you specify. These are the composite alarms that have
  /// <code>AlarmRule</code> parameters that reference the alarm named in
  /// <code>ParentsOfAlarmName</code>. Information about the alarm that you
  /// specify in <code>ParentsOfAlarmName</code> is not returned.
  ///
  /// If you specify <code>ParentsOfAlarmName</code>, you cannot specify any
  /// other parameters in the request except for <code>MaxRecords</code> and
  /// <code>NextToken</code>. If you do so, you receive a validation error.
  /// <note>
  /// Only the Alarm Name and ARN are returned by this operation when you use
  /// this parameter. To get complete information about these alarms, perform
  /// another <code>DescribeAlarms</code> operation and specify the parent alarm
  /// names in the <code>AlarmNames</code> parameter.
  /// </note>
  ///
  /// Parameter [stateValue] :
  /// Specify this parameter to receive information only about alarms that are
  /// currently in the state that you specify.
  Future<DescribeAlarmsOutput> describeAlarms({
    String? actionPrefix,
    String? alarmNamePrefix,
    List<String>? alarmNames,
    List<AlarmType>? alarmTypes,
    String? childrenOfAlarmName,
    int? maxRecords,
    String? nextToken,
    String? parentsOfAlarmName,
    StateValue? stateValue,
  }) async {
    _s.validateNumRange(
      'maxRecords',
      maxRecords,
      1,
      100,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.DescribeAlarms'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (actionPrefix != null) 'ActionPrefix': actionPrefix,
        if (alarmNamePrefix != null) 'AlarmNamePrefix': alarmNamePrefix,
        if (alarmNames != null) 'AlarmNames': alarmNames,
        if (alarmTypes != null)
          'AlarmTypes': alarmTypes.map((e) => e.value).toList(),
        if (childrenOfAlarmName != null)
          'ChildrenOfAlarmName': childrenOfAlarmName,
        if (maxRecords != null) 'MaxRecords': maxRecords,
        if (nextToken != null) 'NextToken': nextToken,
        if (parentsOfAlarmName != null)
          'ParentsOfAlarmName': parentsOfAlarmName,
        if (stateValue != null) 'StateValue': stateValue.value,
      },
    );

    return DescribeAlarmsOutput.fromJson(jsonResponse.body);
  }

  /// Retrieves the alarms for the specified metric. To filter the results,
  /// specify a statistic, period, or unit.
  ///
  /// This operation retrieves only standard alarms that are based on the
  /// specified metric. It does not return alarms based on math expressions that
  /// use the specified metric, or composite alarms that use the specified
  /// metric.
  ///
  /// Parameter [metricName] :
  /// The name of the metric.
  ///
  /// Parameter [namespace] :
  /// The namespace of the metric.
  ///
  /// Parameter [dimensions] :
  /// The dimensions associated with the metric. If the metric has any
  /// associated dimensions, you must specify them in order for the call to
  /// succeed.
  ///
  /// Parameter [extendedStatistic] :
  /// The percentile statistic for the metric. Specify a value between p0.0 and
  /// p100.
  ///
  /// Parameter [period] :
  /// The period, in seconds, over which the statistic is applied.
  ///
  /// Parameter [statistic] :
  /// The statistic for the metric, other than percentiles. For percentile
  /// statistics, use <code>ExtendedStatistics</code>.
  ///
  /// Parameter [unit] :
  /// The unit for the metric.
  Future<DescribeAlarmsForMetricOutput> describeAlarmsForMetric({
    required String metricName,
    required String namespace,
    List<Dimension>? dimensions,
    String? extendedStatistic,
    int? period,
    Statistic? statistic,
    StandardUnit? unit,
  }) async {
    _s.validateNumRange(
      'period',
      period,
      1,
      1152921504606846976,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.DescribeAlarmsForMetric'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'MetricName': metricName,
        'Namespace': namespace,
        if (dimensions != null) 'Dimensions': dimensions,
        if (extendedStatistic != null) 'ExtendedStatistic': extendedStatistic,
        if (period != null) 'Period': period,
        if (statistic != null) 'Statistic': statistic.value,
        if (unit != null) 'Unit': unit.value,
      },
    );

    return DescribeAlarmsForMetricOutput.fromJson(jsonResponse.body);
  }

  /// Lists the anomaly detection models that you have created in your account.
  /// For single metric anomaly detectors, you can list all of the models in
  /// your account or filter the results to only the models that are related to
  /// a certain namespace, metric name, or metric dimension. For metric math
  /// anomaly detectors, you can list them by adding <code>METRIC_MATH</code> to
  /// the <code>AnomalyDetectorTypes</code> array. This will return all metric
  /// math anomaly detectors in your account.
  ///
  /// May throw [InternalServiceFault].
  /// May throw [InvalidNextToken].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [InvalidParameterValueException].
  ///
  /// Parameter [anomalyDetectorIds] :
  /// Specifies the unique identifiers of the anomaly detectors to describe. You
  /// can specify up to 50 identifiers. If you specify this parameter, you
  /// cannot also specify the <code>Namespace</code>, <code>MetricName</code>,
  /// <code>Dimensions</code>, or <code>AnomalyDetectorTypes</code> metric
  /// filters.
  ///
  /// Parameter [anomalyDetectorTypes] :
  /// The anomaly detector types to request when using
  /// <code>DescribeAnomalyDetectorsInput</code>. If empty, defaults to
  /// <code>SINGLE_METRIC</code>.
  ///
  /// Parameter [dimensions] :
  /// Limits the results to only the anomaly detection models that are
  /// associated with the specified metric dimensions. If there are multiple
  /// metrics that have these dimensions and have anomaly detection models
  /// associated, they're all returned.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return in one operation. The maximum
  /// value that you can specify is 100.
  ///
  /// To retrieve the remaining results, make another call with the returned
  /// <code>NextToken</code> value.
  ///
  /// Parameter [metricName] :
  /// Limits the results to only the anomaly detection models that are
  /// associated with the specified metric name. If there are multiple metrics
  /// with this name in different namespaces that have anomaly detection models,
  /// they're all returned.
  ///
  /// Parameter [namespace] :
  /// Limits the results to only the anomaly detection models that are
  /// associated with the specified namespace.
  ///
  /// Parameter [nextToken] :
  /// Use the token returned by the previous operation to request the next page
  /// of results.
  Future<DescribeAnomalyDetectorsOutput> describeAnomalyDetectors({
    List<String>? anomalyDetectorIds,
    List<AnomalyDetectorType>? anomalyDetectorTypes,
    List<Dimension>? dimensions,
    int? maxResults,
    String? metricName,
    String? namespace,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1152921504606846976,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.DescribeAnomalyDetectors'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (anomalyDetectorIds != null)
          'AnomalyDetectorIds': anomalyDetectorIds,
        if (anomalyDetectorTypes != null)
          'AnomalyDetectorTypes':
              anomalyDetectorTypes.map((e) => e.value).toList(),
        if (dimensions != null) 'Dimensions': dimensions,
        if (maxResults != null) 'MaxResults': maxResults,
        if (metricName != null) 'MetricName': metricName,
        if (namespace != null) 'Namespace': namespace,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return DescribeAnomalyDetectorsOutput.fromJson(jsonResponse.body);
  }

  /// Returns a list of all the Contributor Insights rules in your account.
  ///
  /// For more information about Contributor Insights, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/ContributorInsights.html">Using
  /// Contributor Insights to Analyze High-Cardinality Data</a>.
  ///
  /// May throw [InvalidNextToken].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return in one operation. If you omit this
  /// parameter, the default of 500 is used.
  ///
  /// Parameter [nextToken] :
  /// Include this value, if it was returned by the previous operation, to get
  /// the next set of rules.
  Future<DescribeInsightRulesOutput> describeInsightRules({
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      500,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.DescribeInsightRules'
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

    return DescribeInsightRulesOutput.fromJson(jsonResponse.body);
  }

  /// Disables the actions for the specified alarms. When an alarm's actions are
  /// disabled, the alarm actions do not execute when the alarm state changes.
  ///
  /// Parameter [alarmNames] :
  /// The names of the alarms.
  Future<void> disableAlarmActions({
    required List<String> alarmNames,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.DisableAlarmActions'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AlarmNames': alarmNames,
      },
    );
  }

  /// Disables the specified Contributor Insights rules. When rules are
  /// disabled, they do not analyze log groups and do not incur costs.
  ///
  /// May throw [InvalidParameterValueException].
  /// May throw [MissingRequiredParameterException].
  ///
  /// Parameter [ruleNames] :
  /// An array of the rule names to disable. If you need to find out the names
  /// of your rules, use <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_DescribeInsightRules.html">DescribeInsightRules</a>.
  Future<DisableInsightRulesOutput> disableInsightRules({
    required List<String> ruleNames,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.DisableInsightRules'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'RuleNames': ruleNames,
      },
    );

    return DisableInsightRulesOutput.fromJson(jsonResponse.body);
  }

  /// Removes the customer managed Amazon Web Services Key Management Service
  /// (Amazon Web Services KMS) key association from the specified dataset.
  /// After this operation completes, data that you publish to the dataset is
  /// encrypted at rest using an Amazon Web Services owned key managed by Amazon
  /// CloudWatch.
  ///
  /// Only the <code>default</code> dataset is supported. To call this
  /// operation, the dataset must currently have a customer managed KMS key
  /// associated with it. If the dataset has no associated KMS key, the
  /// operation fails with <code>ResourceNotFoundException</code>.
  ///
  /// Amazon CloudWatch performs a dry-run <code>kms:Decrypt</code> call on the
  /// key as part of this operation. This verifies that the caller is authorized
  /// to use the currently associated key. The caller must have
  /// <code>kms:Decrypt</code> permission on the currently associated key, and
  /// the key must be enabled and accessible. If the key has been disabled or
  /// scheduled for deletion, you must first re-enable or restore it before you
  /// can disassociate it from the dataset.
  /// <important>
  /// Disassociating a KMS key from a dataset does not immediately remove the
  /// <code>kms:Decrypt</code> requirement on data plane operations. For up to
  /// three hours after disassociation, callers must continue to have
  /// <code>kms:Decrypt</code> permission on the previously associated key. Some
  /// data may still be encrypted with that key during this window. After this
  /// enforcement window elapses, the <code>kms:Decrypt</code> requirement is
  /// lifted.
  /// </important>
  /// For more information about using customer managed keys with Amazon
  /// CloudWatch, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cmk-encryption.html">Encryption
  /// at rest with customer managed keys</a> in the <i>Amazon CloudWatch User
  /// Guide</i>.
  ///
  /// May throw [ConflictException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [datasetIdentifier] :
  /// Specifies the identifier of the dataset from which to remove the KMS key
  /// association. For the <code>default</code> dataset, you can specify either
  /// <code>default</code> or the full dataset Amazon Resource Name (ARN) in the
  /// format
  /// <code>arn:aws:cloudwatch:<i>Region</i>:<i>account-id</i>:dataset/default</code>.
  Future<void> disassociateDatasetKmsKey({
    required String datasetIdentifier,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.DisassociateDatasetKmsKey'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'DatasetIdentifier': datasetIdentifier,
      },
    );
  }

  /// Enables the actions for the specified alarms.
  ///
  /// Parameter [alarmNames] :
  /// The names of the alarms.
  Future<void> enableAlarmActions({
    required List<String> alarmNames,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.EnableAlarmActions'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AlarmNames': alarmNames,
      },
    );
  }

  /// Enables the specified Contributor Insights rules. When rules are enabled,
  /// they immediately begin analyzing log data.
  ///
  /// May throw [InvalidParameterValueException].
  /// May throw [LimitExceededException].
  /// May throw [MissingRequiredParameterException].
  ///
  /// Parameter [ruleNames] :
  /// An array of the rule names to enable. If you need to find out the names of
  /// your rules, use <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_DescribeInsightRules.html">DescribeInsightRules</a>.
  Future<EnableInsightRulesOutput> enableInsightRules({
    required List<String> ruleNames,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.EnableInsightRules'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'RuleNames': ruleNames,
      },
    );

    return EnableInsightRulesOutput.fromJson(jsonResponse.body);
  }

  /// Retrieves details for a specific alarm mute rule.
  ///
  /// This operation returns complete information about the mute rule, including
  /// its configuration, status, targeted alarms, and metadata.
  ///
  /// The returned status indicates the current state of the mute rule:
  ///
  /// <ul>
  /// <li>
  /// <b>SCHEDULED</b>: The mute rule is configured and will become active in
  /// the future
  /// </li>
  /// <li>
  /// <b>ACTIVE</b>: The mute rule is currently muting alarm actions
  /// </li>
  /// <li>
  /// <b>EXPIRED</b>: The mute rule has passed its expiration date and will no
  /// longer become active
  /// </li>
  /// </ul>
  /// <b>Permissions</b>
  ///
  /// To retrieve details for a mute rule, you need the
  /// <code>cloudwatch:GetAlarmMuteRule</code> permission on the alarm mute rule
  /// resource.
  ///
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [alarmMuteRuleName] :
  /// The name of the alarm mute rule to retrieve.
  Future<GetAlarmMuteRuleOutput> getAlarmMuteRule({
    required String alarmMuteRuleName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.GetAlarmMuteRule'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AlarmMuteRuleName': alarmMuteRuleName,
      },
    );

    return GetAlarmMuteRuleOutput.fromJson(jsonResponse.body);
  }

  /// Displays the details of the dashboard that you specify.
  ///
  /// To copy an existing dashboard, use <code>GetDashboard</code>, and then use
  /// the data returned within <code>DashboardBody</code> as the template for
  /// the new dashboard when you call <code>PutDashboard</code> to create the
  /// copy.
  ///
  /// May throw [DashboardNotFoundError].
  /// May throw [InternalServiceFault].
  /// May throw [InvalidParameterValueException].
  ///
  /// Parameter [dashboardName] :
  /// The name of the dashboard to be described.
  Future<GetDashboardOutput> getDashboard({
    required String dashboardName,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.GetDashboard'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'DashboardName': dashboardName,
      },
    );

    return GetDashboardOutput.fromJson(jsonResponse.body);
  }

  /// Returns information about the specified dataset. This includes its
  /// identifier, Amazon Resource Name (ARN), and any customer managed Amazon
  /// Web Services Key Management Service (Amazon Web Services KMS) key that is
  /// currently associated with it.
  ///
  /// Only the <code>default</code> dataset is supported. The
  /// <code>default</code> dataset is implicit for every account in every Region
  /// — you can call <code>GetDataset</code> for it without first creating it.
  /// If no customer managed KMS key has been associated with the dataset, the
  /// response omits the <code>KmsKeyArn</code> field, indicating that data is
  /// encrypted at rest using an Amazon Web Services owned key managed by Amazon
  /// CloudWatch.
  ///
  /// To associate a customer managed KMS key with a dataset, use <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_AssociateDatasetKmsKey.html">AssociateDatasetKmsKey</a>.
  /// To remove the association, use <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_DisassociateDatasetKmsKey.html">DisassociateDatasetKmsKey</a>.
  ///
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [datasetIdentifier] :
  /// Specifies the identifier of the dataset to retrieve. For the
  /// <code>default</code> dataset, you can specify either <code>default</code>
  /// or the full dataset Amazon Resource Name (ARN) in the format
  /// <code>arn:aws:cloudwatch:<i>Region</i>:<i>account-id</i>:dataset/default</code>.
  Future<GetDatasetOutput> getDataset({
    required String datasetIdentifier,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.GetDataset'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'DatasetIdentifier': datasetIdentifier,
      },
    );

    return GetDatasetOutput.fromJson(jsonResponse.body);
  }

  /// This operation returns the time series data collected by a Contributor
  /// Insights rule. The data includes the identity and number of contributors
  /// to the log group.
  ///
  /// You can also optionally return one or more statistics about each data
  /// point in the time series. These statistics can include the following:
  ///
  /// <ul>
  /// <li>
  /// <code>UniqueContributors</code> -- the number of unique contributors for
  /// each data point.
  /// </li>
  /// <li>
  /// <code>MaxContributorValue</code> -- the value of the top contributor for
  /// each data point. The identity of the contributor might change for each
  /// data point in the graph.
  ///
  /// If this rule aggregates by COUNT, the top contributor for each data point
  /// is the contributor with the most occurrences in that period. If the rule
  /// aggregates by SUM, the top contributor is the contributor with the highest
  /// sum in the log field specified by the rule's <code>Value</code>, during
  /// that period.
  /// </li>
  /// <li>
  /// <code>SampleCount</code> -- the number of data points matched by the rule.
  /// </li>
  /// <li>
  /// <code>Sum</code> -- the sum of the values from all contributors during the
  /// time period represented by that data point.
  /// </li>
  /// <li>
  /// <code>Minimum</code> -- the minimum value from a single observation during
  /// the time period represented by that data point.
  /// </li>
  /// <li>
  /// <code>Maximum</code> -- the maximum value from a single observation during
  /// the time period represented by that data point.
  /// </li>
  /// <li>
  /// <code>Average</code> -- the average value from all contributors during the
  /// time period represented by that data point.
  /// </li>
  /// </ul>
  ///
  /// May throw [InvalidParameterValueException].
  /// May throw [MissingRequiredParameterException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [endTime] :
  /// The end time of the data to use in the report. When used in a raw HTTP
  /// Query API, it is formatted as <code>yyyy-MM-dd'T'HH:mm:ss</code>. For
  /// example, <code>2019-07-01T23:59:59</code>.
  ///
  /// Parameter [period] :
  /// The period, in seconds, to use for the statistics in the
  /// <code>InsightRuleMetricDatapoint</code> results.
  ///
  /// Parameter [ruleName] :
  /// The name of the rule that you want to see data from.
  ///
  /// Parameter [startTime] :
  /// The start time of the data to use in the report. When used in a raw HTTP
  /// Query API, it is formatted as <code>yyyy-MM-dd'T'HH:mm:ss</code>. For
  /// example, <code>2019-07-01T23:59:59</code>.
  ///
  /// Parameter [maxContributorCount] :
  /// The maximum number of contributors to include in the report. The range is
  /// 1 to 100. If you omit this, the default of 10 is used.
  ///
  /// Parameter [metrics] :
  /// Specifies which metrics to use for aggregation of contributor values for
  /// the report. You can specify one or more of the following metrics:
  ///
  /// <ul>
  /// <li>
  /// <code>UniqueContributors</code> -- the number of unique contributors for
  /// each data point.
  /// </li>
  /// <li>
  /// <code>MaxContributorValue</code> -- the value of the top contributor for
  /// each data point. The identity of the contributor might change for each
  /// data point in the graph.
  ///
  /// If this rule aggregates by COUNT, the top contributor for each data point
  /// is the contributor with the most occurrences in that period. If the rule
  /// aggregates by SUM, the top contributor is the contributor with the highest
  /// sum in the log field specified by the rule's <code>Value</code>, during
  /// that period.
  /// </li>
  /// <li>
  /// <code>SampleCount</code> -- the number of data points matched by the rule.
  /// </li>
  /// <li>
  /// <code>Sum</code> -- the sum of the values from all contributors during the
  /// time period represented by that data point.
  /// </li>
  /// <li>
  /// <code>Minimum</code> -- the minimum value from a single observation during
  /// the time period represented by that data point.
  /// </li>
  /// <li>
  /// <code>Maximum</code> -- the maximum value from a single observation during
  /// the time period represented by that data point.
  /// </li>
  /// <li>
  /// <code>Average</code> -- the average value from all contributors during the
  /// time period represented by that data point.
  /// </li>
  /// </ul>
  ///
  /// Parameter [orderBy] :
  /// Determines what statistic to use to rank the contributors. Valid values
  /// are <code>Sum</code> and <code>Maximum</code>.
  Future<GetInsightRuleReportOutput> getInsightRuleReport({
    required DateTime endTime,
    required int period,
    required String ruleName,
    required DateTime startTime,
    int? maxContributorCount,
    List<String>? metrics,
    String? orderBy,
  }) async {
    _s.validateNumRange(
      'period',
      period,
      1,
      1152921504606846976,
      isRequired: true,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.GetInsightRuleReport'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'EndTime': unixTimestampToJson(endTime),
        'Period': period,
        'RuleName': ruleName,
        'StartTime': unixTimestampToJson(startTime),
        if (maxContributorCount != null)
          'MaxContributorCount': maxContributorCount,
        if (metrics != null) 'Metrics': metrics,
        if (orderBy != null) 'OrderBy': orderBy,
      },
    );

    return GetInsightRuleReportOutput.fromJson(jsonResponse.body);
  }

  /// You can use the <code>GetMetricData</code> API to retrieve CloudWatch
  /// metric values. The operation can also include a CloudWatch Metrics
  /// Insights query, and one or more metric math functions.
  ///
  /// A <code>GetMetricData</code> operation that does not include a query can
  /// retrieve as many as 500 different metrics in a single request, with a
  /// total of as many as 100,800 data points. You can also optionally perform
  /// metric math expressions on the values of the returned statistics, to
  /// create new time series that represent new insights into your data. For
  /// example, using Lambda metrics, you could divide the Errors metric by the
  /// Invocations metric to get an error rate time series. For more information
  /// about metric math expressions, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/using-metric-math.html#metric-math-syntax">Metric
  /// Math Syntax and Functions</a> in the <i>Amazon CloudWatch User Guide</i>.
  ///
  /// If you include a Metrics Insights query, each <code>GetMetricData</code>
  /// operation can include only one query. But the same
  /// <code>GetMetricData</code> operation can also retrieve other metrics.
  /// Metrics Insights queries can query only the most recent three hours of
  /// metric data. For more information about Metrics Insights, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/query_with_cloudwatch-metrics-insights.html">Query
  /// your metrics with CloudWatch Metrics Insights</a>.
  ///
  /// Calls to the <code>GetMetricData</code> API have a different pricing
  /// structure than calls to <code>GetMetricStatistics</code>. For more
  /// information about pricing, see <a
  /// href="https://aws.amazon.com/cloudwatch/pricing/">Amazon CloudWatch
  /// Pricing</a>.
  ///
  /// Amazon CloudWatch retains metric data as follows:
  ///
  /// <ul>
  /// <li>
  /// Data points with a period of less than 60 seconds are available for 3
  /// hours. These data points are high-resolution metrics and are available
  /// only for custom metrics that have been defined with a
  /// <code>StorageResolution</code> of 1.
  /// </li>
  /// <li>
  /// Data points with a period of 60 seconds (1-minute) are available for 15
  /// days.
  /// </li>
  /// <li>
  /// Data points with a period of 300 seconds (5-minute) are available for 63
  /// days.
  /// </li>
  /// <li>
  /// Data points with a period of 3600 seconds (1 hour) are available for 455
  /// days (15 months).
  /// </li>
  /// </ul>
  /// Data points that are initially published with a shorter period are
  /// aggregated together for long-term storage. For example, if you collect
  /// data using a period of 1 minute, the data remains available for 15 days
  /// with 1-minute resolution. After 15 days, this data is still available, but
  /// is aggregated and retrievable only with a resolution of 5 minutes. After
  /// 63 days, the data is further aggregated and is available with a resolution
  /// of 1 hour.
  ///
  /// If you omit <code>Unit</code> in your request, all data that was collected
  /// with any unit is returned, along with the corresponding units that were
  /// specified when the data was reported to CloudWatch. If you specify a unit,
  /// the operation returns only data that was collected with that unit
  /// specified. If you specify a unit that does not match the data collected,
  /// the results of the operation are null. CloudWatch does not perform unit
  /// conversions.
  ///
  /// <b>Using Metrics Insights queries with metric math</b>
  ///
  /// You can't mix a Metric Insights query and metric math syntax in the same
  /// expression, but you can reference results from a Metrics Insights query
  /// within other Metric math expressions. A Metrics Insights query without a
  /// <b>GROUP BY</b> clause returns a single time-series (TS), and can be used
  /// as input for a metric math expression that expects a single time series. A
  /// Metrics Insights query with a <b>GROUP BY</b> clause returns an array of
  /// time-series (TS\[\]), and can be used as input for a metric math
  /// expression that expects an array of time series.
  ///
  /// May throw [InvalidNextToken].
  ///
  /// Parameter [endTime] :
  /// The time stamp indicating the latest data to be returned.
  ///
  /// The value specified is exclusive; results include data points up to the
  /// specified time stamp.
  ///
  /// For better performance, specify <code>StartTime</code> and
  /// <code>EndTime</code> values that align with the value of the metric's
  /// <code>Period</code> and sync up with the beginning and end of an hour. For
  /// example, if the <code>Period</code> of a metric is 5 minutes, specifying
  /// 12:05 or 12:30 as <code>EndTime</code> can get a faster response from
  /// CloudWatch than setting 12:07 or 12:29 as the <code>EndTime</code>.
  ///
  /// Parameter [metricDataQueries] :
  /// The metric queries to be returned. A single <code>GetMetricData</code>
  /// call can include as many as 500 <code>MetricDataQuery</code> structures.
  /// Each of these structures can specify either a metric to retrieve, a
  /// Metrics Insights query, or a math expression to perform on retrieved data.
  ///
  /// Parameter [startTime] :
  /// The time stamp indicating the earliest data to be returned.
  ///
  /// The value specified is inclusive; results include data points with the
  /// specified time stamp.
  ///
  /// CloudWatch rounds the specified time stamp as follows:
  ///
  /// <ul>
  /// <li>
  /// Start time less than 15 days ago - Round down to the nearest whole minute.
  /// For example, 12:32:34 is rounded down to 12:32:00.
  /// </li>
  /// <li>
  /// Start time between 15 and 63 days ago - Round down to the nearest 5-minute
  /// clock interval. For example, 12:32:34 is rounded down to 12:30:00.
  /// </li>
  /// <li>
  /// Start time greater than 63 days ago - Round down to the nearest 1-hour
  /// clock interval. For example, 12:32:34 is rounded down to 12:00:00.
  /// </li>
  /// </ul>
  /// If you set <code>Period</code> to 5, 10, 20, or 30, the start time of your
  /// request is rounded down to the nearest time that corresponds to even 5-,
  /// 10-, 20-, or 30-second divisions of a minute. For example, if you make a
  /// query at (HH:mm:ss) 01:05:23 for the previous 10-second period, the start
  /// time of your request is rounded down and you receive data from 01:05:10 to
  /// 01:05:20. If you make a query at 15:07:17 for the previous 5 minutes of
  /// data, using a period of 5 seconds, you receive data timestamped between
  /// 15:02:15 and 15:07:15.
  ///
  /// For better performance, specify <code>StartTime</code> and
  /// <code>EndTime</code> values that align with the value of the metric's
  /// <code>Period</code> and sync up with the beginning and end of an hour. For
  /// example, if the <code>Period</code> of a metric is 5 minutes, specifying
  /// 12:05 or 12:30 as <code>StartTime</code> can get a faster response from
  /// CloudWatch than setting 12:07 or 12:29 as the <code>StartTime</code>.
  ///
  /// Parameter [labelOptions] :
  /// This structure includes the <code>Timezone</code> parameter, which you can
  /// use to specify your time zone so that the labels of returned data display
  /// the correct time for your time zone.
  ///
  /// Parameter [maxDatapoints] :
  /// The maximum number of data points the request should return before
  /// paginating. If you omit this, the default of 100,800 is used.
  ///
  /// Parameter [nextToken] :
  /// Include this value, if it was returned by the previous
  /// <code>GetMetricData</code> operation, to get the next set of data points.
  ///
  /// Parameter [scanBy] :
  /// The order in which data points should be returned.
  /// <code>TimestampDescending</code> returns the newest data first and
  /// paginates when the <code>MaxDatapoints</code> limit is reached.
  /// <code>TimestampAscending</code> returns the oldest data first and
  /// paginates when the <code>MaxDatapoints</code> limit is reached.
  ///
  /// If you omit this parameter, the default of
  /// <code>TimestampDescending</code> is used.
  Future<GetMetricDataOutput> getMetricData({
    required DateTime endTime,
    required List<MetricDataQuery> metricDataQueries,
    required DateTime startTime,
    LabelOptions? labelOptions,
    int? maxDatapoints,
    String? nextToken,
    ScanBy? scanBy,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.GetMetricData'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'EndTime': unixTimestampToJson(endTime),
        'MetricDataQueries': metricDataQueries,
        'StartTime': unixTimestampToJson(startTime),
        if (labelOptions != null) 'LabelOptions': labelOptions,
        if (maxDatapoints != null) 'MaxDatapoints': maxDatapoints,
        if (nextToken != null) 'NextToken': nextToken,
        if (scanBy != null) 'ScanBy': scanBy.value,
      },
    );

    return GetMetricDataOutput.fromJson(jsonResponse.body);
  }

  /// Gets statistics for the specified metric.
  ///
  /// The maximum number of data points returned from a single call is 1,440. If
  /// you request more than 1,440 data points, CloudWatch returns an error. To
  /// reduce the number of data points, you can narrow the specified time range
  /// and make multiple requests across adjacent time ranges, or you can
  /// increase the specified period. Data points are not returned in
  /// chronological order.
  ///
  /// CloudWatch aggregates data points based on the length of the period that
  /// you specify. For example, if you request statistics with a one-hour
  /// period, CloudWatch aggregates all data points with time stamps that fall
  /// within each one-hour period. Therefore, the number of values aggregated by
  /// CloudWatch is larger than the number of data points returned.
  ///
  /// CloudWatch needs raw data points to calculate percentile statistics. If
  /// you publish data using a statistic set instead, you can only retrieve
  /// percentile statistics for this data if one of the following conditions is
  /// true:
  ///
  /// <ul>
  /// <li>
  /// The SampleCount value of the statistic set is 1.
  /// </li>
  /// <li>
  /// The Min and the Max values of the statistic set are equal.
  /// </li>
  /// </ul>
  /// Percentile statistics are not available for metrics when any of the metric
  /// values are negative numbers.
  ///
  /// Amazon CloudWatch retains metric data as follows:
  ///
  /// <ul>
  /// <li>
  /// Data points with a period of less than 60 seconds are available for 3
  /// hours. These data points are high-resolution metrics and are available
  /// only for custom metrics that have been defined with a
  /// <code>StorageResolution</code> of 1.
  /// </li>
  /// <li>
  /// Data points with a period of 60 seconds (1-minute) are available for 15
  /// days.
  /// </li>
  /// <li>
  /// Data points with a period of 300 seconds (5-minute) are available for 63
  /// days.
  /// </li>
  /// <li>
  /// Data points with a period of 3600 seconds (1 hour) are available for 455
  /// days (15 months).
  /// </li>
  /// </ul>
  /// Data points that are initially published with a shorter period are
  /// aggregated together for long-term storage. For example, if you collect
  /// data using a period of 1 minute, the data remains available for 15 days
  /// with 1-minute resolution. After 15 days, this data is still available, but
  /// is aggregated and retrievable only with a resolution of 5 minutes. After
  /// 63 days, the data is further aggregated and is available with a resolution
  /// of 1 hour.
  ///
  /// CloudWatch started retaining 5-minute and 1-hour metric data as of July 9,
  /// 2016.
  ///
  /// For information about metrics and dimensions supported by Amazon Web
  /// Services services, see the <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CW_Support_For_AWS.html">Amazon
  /// CloudWatch Metrics and Dimensions Reference</a> in the <i>Amazon
  /// CloudWatch User Guide</i>.
  ///
  /// May throw [InternalServiceFault].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [InvalidParameterValueException].
  /// May throw [MissingRequiredParameterException].
  ///
  /// Parameter [endTime] :
  /// The time stamp that determines the last data point to return.
  ///
  /// The value specified is exclusive; results include data points up to the
  /// specified time stamp. In a raw HTTP query, the time stamp must be in ISO
  /// 8601 UTC format (for example, 2016-10-10T23:00:00Z).
  ///
  /// Parameter [metricName] :
  /// The name of the metric, with or without spaces.
  ///
  /// Parameter [namespace] :
  /// The namespace of the metric, with or without spaces.
  ///
  /// Parameter [period] :
  /// The granularity, in seconds, of the returned data points. For metrics with
  /// regular resolution, a period can be as short as one minute (60 seconds)
  /// and must be a multiple of 60. For high-resolution metrics that are
  /// collected at intervals of less than one minute, the period can be 1, 5,
  /// 10, 20, 30, 60, or any multiple of 60. High-resolution metrics are those
  /// metrics stored by a <code>PutMetricData</code> call that includes a
  /// <code>StorageResolution</code> of 1 second.
  ///
  /// If the <code>StartTime</code> parameter specifies a time stamp that is
  /// greater than 3 hours ago, you must specify the period as follows or no
  /// data points in that time range is returned:
  ///
  /// <ul>
  /// <li>
  /// Start time between 3 hours and 15 days ago - Use a multiple of 60 seconds
  /// (1 minute).
  /// </li>
  /// <li>
  /// Start time between 15 and 63 days ago - Use a multiple of 300 seconds (5
  /// minutes).
  /// </li>
  /// <li>
  /// Start time greater than 63 days ago - Use a multiple of 3600 seconds (1
  /// hour).
  /// </li>
  /// </ul>
  ///
  /// Parameter [startTime] :
  /// The time stamp that determines the first data point to return. Start times
  /// are evaluated relative to the time that CloudWatch receives the request.
  ///
  /// The value specified is inclusive; results include data points with the
  /// specified time stamp. In a raw HTTP query, the time stamp must be in ISO
  /// 8601 UTC format (for example, 2016-10-03T23:00:00Z).
  ///
  /// CloudWatch rounds the specified time stamp as follows:
  ///
  /// <ul>
  /// <li>
  /// Start time less than 15 days ago - Round down to the nearest whole minute.
  /// For example, 12:32:34 is rounded down to 12:32:00.
  /// </li>
  /// <li>
  /// Start time between 15 and 63 days ago - Round down to the nearest 5-minute
  /// clock interval. For example, 12:32:34 is rounded down to 12:30:00.
  /// </li>
  /// <li>
  /// Start time greater than 63 days ago - Round down to the nearest 1-hour
  /// clock interval. For example, 12:32:34 is rounded down to 12:00:00.
  /// </li>
  /// </ul>
  /// If you set <code>Period</code> to 5, 10, 20, or 30, the start time of your
  /// request is rounded down to the nearest time that corresponds to even 5-,
  /// 10-, 20-, or 30-second divisions of a minute. For example, if you make a
  /// query at (HH:mm:ss) 01:05:23 for the previous 10-second period, the start
  /// time of your request is rounded down and you receive data from 01:05:10 to
  /// 01:05:20. If you make a query at 15:07:17 for the previous 5 minutes of
  /// data, using a period of 5 seconds, you receive data timestamped between
  /// 15:02:15 and 15:07:15.
  ///
  /// Parameter [dimensions] :
  /// The dimensions. If the metric contains multiple dimensions, you must
  /// include a value for each dimension. CloudWatch treats each unique
  /// combination of dimensions as a separate metric. If a specific combination
  /// of dimensions was not published, you can't retrieve statistics for it. You
  /// must specify the same dimensions that were used when the metrics were
  /// created. For an example, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch_concepts.html#dimension-combinations">Dimension
  /// Combinations</a> in the <i>Amazon CloudWatch User Guide</i>. For more
  /// information about specifying dimensions, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/publishingMetrics.html">Publishing
  /// Metrics</a> in the <i>Amazon CloudWatch User Guide</i>.
  ///
  /// Parameter [extendedStatistics] :
  /// The percentile statistics. Specify values between p0.0 and p100. When
  /// calling <code>GetMetricStatistics</code>, you must specify either
  /// <code>Statistics</code> or <code>ExtendedStatistics</code>, but not both.
  /// Percentile statistics are not available for metrics when any of the metric
  /// values are negative numbers.
  ///
  /// Parameter [statistics] :
  /// The metric statistics, other than percentile. For percentile statistics,
  /// use <code>ExtendedStatistics</code>. When calling
  /// <code>GetMetricStatistics</code>, you must specify either
  /// <code>Statistics</code> or <code>ExtendedStatistics</code>, but not both.
  ///
  /// Parameter [unit] :
  /// The unit for a given metric. If you omit <code>Unit</code>, all data that
  /// was collected with any unit is returned, along with the corresponding
  /// units that were specified when the data was reported to CloudWatch. If you
  /// specify a unit, the operation returns only data that was collected with
  /// that unit specified. If you specify a unit that does not match the data
  /// collected, the results of the operation are null. CloudWatch does not
  /// perform unit conversions.
  Future<GetMetricStatisticsOutput> getMetricStatistics({
    required DateTime endTime,
    required String metricName,
    required String namespace,
    required int period,
    required DateTime startTime,
    List<Dimension>? dimensions,
    List<String>? extendedStatistics,
    List<Statistic>? statistics,
    StandardUnit? unit,
  }) async {
    _s.validateNumRange(
      'period',
      period,
      1,
      1152921504606846976,
      isRequired: true,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.GetMetricStatistics'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'EndTime': unixTimestampToJson(endTime),
        'MetricName': metricName,
        'Namespace': namespace,
        'Period': period,
        'StartTime': unixTimestampToJson(startTime),
        if (dimensions != null) 'Dimensions': dimensions,
        if (extendedStatistics != null)
          'ExtendedStatistics': extendedStatistics,
        if (statistics != null)
          'Statistics': statistics.map((e) => e.value).toList(),
        if (unit != null) 'Unit': unit.value,
      },
    );

    return GetMetricStatisticsOutput.fromJson(jsonResponse.body);
  }

  /// Returns information about the metric stream that you specify.
  ///
  /// May throw [InternalServiceFault].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [InvalidParameterValueException].
  /// May throw [MissingRequiredParameterException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [name] :
  /// The name of the metric stream to retrieve information about.
  Future<GetMetricStreamOutput> getMetricStream({
    required String name,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.GetMetricStream'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
      },
    );

    return GetMetricStreamOutput.fromJson(jsonResponse.body);
  }

  /// You can use the <code>GetMetricWidgetImage</code> API to retrieve a
  /// snapshot graph of one or more Amazon CloudWatch metrics as a bitmap image.
  /// You can then embed this image into your services and products, such as
  /// wiki pages, reports, and documents. You could also retrieve images
  /// regularly, such as every minute, and create your own custom live
  /// dashboard.
  ///
  /// The graph you retrieve can include all CloudWatch metric graph features,
  /// including metric math and horizontal and vertical annotations.
  ///
  /// There is a limit of 20 transactions per second for this API. Each
  /// <code>GetMetricWidgetImage</code> action has the following limits:
  ///
  /// <ul>
  /// <li>
  /// As many as 100 metrics in the graph.
  /// </li>
  /// <li>
  /// Up to 100 KB uncompressed payload.
  /// </li>
  /// </ul>
  ///
  /// Parameter [metricWidget] :
  /// A JSON string that defines the bitmap graph to be retrieved. The string
  /// includes the metrics to include in the graph, statistics, annotations,
  /// title, axis limits, and so on. You can include only one
  /// <code>MetricWidget</code> parameter in each
  /// <code>GetMetricWidgetImage</code> call.
  ///
  /// For more information about the syntax of <code>MetricWidget</code> see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Metric-Widget-Structure.html">GetMetricWidgetImage:
  /// Metric Widget Structure and Syntax</a>.
  ///
  /// If any metric on the graph could not load all the requested data points,
  /// an orange triangle with an exclamation point appears next to the graph
  /// legend.
  ///
  /// Parameter [outputFormat] :
  /// The format of the resulting image. Only PNG images are supported.
  ///
  /// The default is <code>png</code>. If you specify <code>png</code>, the API
  /// returns an HTTP response with the content-type set to
  /// <code>text/xml</code>. The image data is in a
  /// <code>MetricWidgetImage</code> field. For example:
  ///
  /// <code> <GetMetricWidgetImageResponse xmlns=<URLstring>></code>
  ///
  /// <code> <GetMetricWidgetImageResult></code>
  ///
  /// <code> <MetricWidgetImage></code>
  ///
  /// <code> iVBORw0KGgoAAAANSUhEUgAAAlgAAAGQEAYAAAAip...</code>
  ///
  /// <code> </MetricWidgetImage></code>
  ///
  /// <code> </GetMetricWidgetImageResult></code>
  ///
  /// <code> <ResponseMetadata></code>
  ///
  /// <code> <RequestId>6f0d4192-4d42-11e8-82c1-f539a07e0e3b</RequestId></code>
  ///
  /// <code> </ResponseMetadata></code>
  ///
  /// <code></GetMetricWidgetImageResponse></code>
  ///
  /// The <code>image/png</code> setting is intended only for custom HTTP
  /// requests. For most use cases, and all actions using an Amazon Web Services
  /// SDK, you should use <code>png</code>. If you specify
  /// <code>image/png</code>, the HTTP response has a content-type set to
  /// <code>image/png</code>, and the body of the response is a PNG image.
  Future<GetMetricWidgetImageOutput> getMetricWidgetImage({
    required String metricWidget,
    String? outputFormat,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.GetMetricWidgetImage'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'MetricWidget': metricWidget,
        if (outputFormat != null) 'OutputFormat': outputFormat,
      },
    );

    return GetMetricWidgetImageOutput.fromJson(jsonResponse.body);
  }

  /// Returns the current status of vended metric enrichment for the account,
  /// including whether CloudWatch vended metrics are enriched with resource ARN
  /// and resource tag labels and queryable using PromQL. For the list of
  /// supported resources, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/UsingResourceTagsForTelemetry.html">Supported
  /// Amazon Web Services infrastructure metrics</a>.
  Future<GetOTelEnrichmentOutput> getOTelEnrichment() async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.GetOTelEnrichment'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
    );

    return GetOTelEnrichmentOutput.fromJson(jsonResponse.body);
  }

  /// Lists alarm mute rules in your Amazon Web Services account and region.
  ///
  /// You can filter the results by alarm name to find all mute rules targeting
  /// a specific alarm, or by status to find rules that are scheduled, active,
  /// or expired.
  ///
  /// This operation supports pagination for accounts with many mute rules. Use
  /// the <code>MaxRecords</code> and <code>NextToken</code> parameters to
  /// retrieve results in multiple calls.
  ///
  /// <b>Permissions</b>
  ///
  /// To list mute rules, you need the
  /// <code>cloudwatch:ListAlarmMuteRules</code> permission.
  ///
  /// May throw [InvalidNextToken].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [alarmName] :
  /// Filter results to show only mute rules that target the specified alarm
  /// name.
  ///
  /// Parameter [maxRecords] :
  /// The maximum number of mute rules to return in one call. The default is 50.
  ///
  /// Parameter [nextToken] :
  /// The token returned from a previous call to indicate where to continue
  /// retrieving results.
  ///
  /// Parameter [statuses] :
  /// Filter results to show only mute rules with the specified statuses. Valid
  /// values are <code>SCHEDULED</code>, <code>ACTIVE</code>, or
  /// <code>EXPIRED</code>.
  Future<ListAlarmMuteRulesOutput> listAlarmMuteRules({
    String? alarmName,
    int? maxRecords,
    String? nextToken,
    List<AlarmMuteRuleStatus>? statuses,
  }) async {
    _s.validateNumRange(
      'maxRecords',
      maxRecords,
      1,
      100,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.ListAlarmMuteRules'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (alarmName != null) 'AlarmName': alarmName,
        if (maxRecords != null) 'MaxRecords': maxRecords,
        if (nextToken != null) 'NextToken': nextToken,
        if (statuses != null) 'Statuses': statuses.map((e) => e.value).toList(),
      },
    );

    return ListAlarmMuteRulesOutput.fromJson(jsonResponse.body);
  }

  /// Returns a list of the dashboards for your account. If you include
  /// <code>DashboardNamePrefix</code>, only those dashboards with names
  /// starting with the prefix are listed. Otherwise, all dashboards in your
  /// account are listed.
  ///
  /// <code>ListDashboards</code> returns up to 1000 results on one page. If
  /// there are more than 1000 dashboards, you can call
  /// <code>ListDashboards</code> again and include the value you received for
  /// <code>NextToken</code> in the first call, to receive the next 1000
  /// results.
  ///
  /// May throw [InternalServiceFault].
  /// May throw [InvalidParameterValueException].
  ///
  /// Parameter [dashboardNamePrefix] :
  /// If you specify this parameter, only the dashboards with names starting
  /// with the specified string are listed. The maximum length is 255, and valid
  /// characters are A-Z, a-z, 0-9, ".", "-", and "_".
  ///
  /// Parameter [nextToken] :
  /// The token returned by a previous call to indicate that there is more data
  /// available.
  Future<ListDashboardsOutput> listDashboards({
    String? dashboardNamePrefix,
    String? nextToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.ListDashboards'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (dashboardNamePrefix != null)
          'DashboardNamePrefix': dashboardNamePrefix,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListDashboardsOutput.fromJson(jsonResponse.body);
  }

  /// Returns a list that contains the number of managed Contributor Insights
  /// rules in your account.
  ///
  /// May throw [InvalidNextToken].
  /// May throw [InvalidParameterValueException].
  /// May throw [MissingRequiredParameterException].
  ///
  /// Parameter [resourceARN] :
  /// The ARN of an Amazon Web Services resource that has managed Contributor
  /// Insights rules.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return in one operation. If you omit this
  /// parameter, the default number is used. The default number is
  /// <code>100</code>.
  ///
  /// Parameter [nextToken] :
  /// Include this value to get the next set of rules if the value was returned
  /// by the previous operation.
  Future<ListManagedInsightRulesOutput> listManagedInsightRules({
    required String resourceARN,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      500,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.ListManagedInsightRules'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceARN': resourceARN,
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return ListManagedInsightRulesOutput.fromJson(jsonResponse.body);
  }

  /// List the specified metrics. You can use the returned metrics with <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetMetricData.html">GetMetricData</a>
  /// or <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetMetricStatistics.html">GetMetricStatistics</a>
  /// to get statistical data.
  ///
  /// Up to 500 results are returned for any one call. To retrieve additional
  /// results, use the returned token with subsequent calls.
  ///
  /// After you create a metric, allow up to 15 minutes for the metric to
  /// appear. To see metric statistics sooner, use <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetMetricData.html">GetMetricData</a>
  /// or <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetMetricStatistics.html">GetMetricStatistics</a>.
  ///
  /// If you are using CloudWatch cross-account observability, you can use this
  /// operation in a monitoring account and view metrics from the linked source
  /// accounts. For more information, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Unified-Cross-Account.html">CloudWatch
  /// cross-account observability</a>.
  ///
  /// <code>ListMetrics</code> doesn't return information about metrics if those
  /// metrics haven't reported data in the past two weeks. To retrieve those
  /// metrics, use <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetMetricData.html">GetMetricData</a>
  /// or <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetMetricStatistics.html">GetMetricStatistics</a>.
  ///
  /// May throw [InternalServiceFault].
  /// May throw [InvalidParameterValueException].
  ///
  /// Parameter [dimensions] :
  /// The dimensions to filter against. Only the dimension with names that match
  /// exactly will be returned. If you specify one dimension name and a metric
  /// has that dimension and also other dimensions, it will be returned.
  ///
  /// Parameter [includeLinkedAccounts] :
  /// If you are using this operation in a monitoring account, specify
  /// <code>true</code> to include metrics from source accounts in the returned
  /// data.
  ///
  /// The default is <code>false</code>.
  ///
  /// Parameter [metricName] :
  /// The name of the metric to filter against. Only the metrics with names that
  /// match exactly will be returned.
  ///
  /// Parameter [namespace] :
  /// The metric namespace to filter against. Only the namespace that matches
  /// exactly will be returned.
  ///
  /// Parameter [nextToken] :
  /// The token returned by a previous call to indicate that there is more data
  /// available.
  ///
  /// Parameter [owningAccount] :
  /// When you use this operation in a monitoring account, use this field to
  /// return metrics only from one source account. To do so, specify that source
  /// account ID in this field, and also specify <code>true</code> for
  /// <code>IncludeLinkedAccounts</code>.
  ///
  /// Parameter [recentlyActive] :
  /// To filter the results to show only metrics that have had data points
  /// published in the past three hours, specify this parameter with a value of
  /// <code>PT3H</code>. This is the only valid value for this parameter.
  ///
  /// The results that are returned are an approximation of the value you
  /// specify. There is a low probability that the returned results include
  /// metrics with last published data as much as 50 minutes more than the
  /// specified time interval.
  Future<ListMetricsOutput> listMetrics({
    List<DimensionFilter>? dimensions,
    bool? includeLinkedAccounts,
    String? metricName,
    String? namespace,
    String? nextToken,
    String? owningAccount,
    RecentlyActive? recentlyActive,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.ListMetrics'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (dimensions != null) 'Dimensions': dimensions,
        if (includeLinkedAccounts != null)
          'IncludeLinkedAccounts': includeLinkedAccounts,
        if (metricName != null) 'MetricName': metricName,
        if (namespace != null) 'Namespace': namespace,
        if (nextToken != null) 'NextToken': nextToken,
        if (owningAccount != null) 'OwningAccount': owningAccount,
        if (recentlyActive != null) 'RecentlyActive': recentlyActive.value,
      },
    );

    return ListMetricsOutput.fromJson(jsonResponse.body);
  }

  /// Returns a list of metric streams in this account.
  ///
  /// May throw [InternalServiceFault].
  /// May throw [InvalidNextToken].
  /// May throw [InvalidParameterValueException].
  /// May throw [MissingRequiredParameterException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return in one operation.
  ///
  /// Parameter [nextToken] :
  /// Include this value, if it was returned by the previous call, to get the
  /// next set of metric streams.
  Future<ListMetricStreamsOutput> listMetricStreams({
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      500,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.ListMetricStreams'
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

    return ListMetricStreamsOutput.fromJson(jsonResponse.body);
  }

  /// Displays the tags associated with a CloudWatch resource. Currently,
  /// alarms, dashboards, metric streams and Contributor Insights rules support
  /// tagging.
  ///
  /// May throw [InternalServiceFault].
  /// May throw [InvalidParameterValueException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [resourceARN] :
  /// The ARN of the CloudWatch resource that you want to view tags for.
  ///
  /// The ARN format of an alarm is
  /// <code>arn:aws:cloudwatch:<i>Region</i>:<i>account-id</i>:alarm:<i>alarm-name</i>
  /// </code>
  ///
  /// The ARN format of a Contributor Insights rule is
  /// <code>arn:aws:cloudwatch:<i>Region</i>:<i>account-id</i>:insight-rule/<i>insight-rule-name</i>
  /// </code>
  ///
  /// The ARN format of a dashboard is
  /// <code>arn:aws:cloudwatch::<i>account-id</i>:dashboard/<i>dashboard-name</i>
  /// </code>
  ///
  /// The ARN format of a metric stream is
  /// <code>arn:aws:cloudwatch:<i>Region</i>:<i>account-id</i>:metric-stream/<i>metric-stream-name</i>
  /// </code>
  ///
  /// For more information about ARN format, see <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/list_amazoncloudwatch.html#amazoncloudwatch-resources-for-iam-policies">
  /// Resource Types Defined by Amazon CloudWatch</a> in the <i>Amazon Web
  /// Services General Reference</i>.
  Future<ListTagsForResourceOutput> listTagsForResource({
    required String resourceARN,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.ListTagsForResource'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceARN': resourceARN,
      },
    );

    return ListTagsForResourceOutput.fromJson(jsonResponse.body);
  }

  /// Creates or updates an alarm mute rule.
  ///
  /// Alarm mute rules automatically mute alarm actions during predefined time
  /// windows. When a mute rule is active, targeted alarms continue to evaluate
  /// metrics and transition between states, but their configured actions (such
  /// as Amazon SNS notifications or Auto Scaling actions) are muted.
  ///
  /// You can create mute rules with recurring schedules using <code>cron</code>
  /// expressions or one-time mute windows using <code>at</code> expressions.
  /// Each mute rule can target up to 100 specific alarms by name.
  ///
  /// If you specify a rule name that already exists, this operation updates the
  /// existing rule with the new configuration.
  ///
  /// <b>Permissions</b>
  ///
  /// To create or update a mute rule, you must have the
  /// <code>cloudwatch:PutAlarmMuteRule</code> permission on two types of
  /// resources: the alarm mute rule resource itself, and each alarm that the
  /// rule targets.
  ///
  /// For example, If you want to allow a user to create mute rules that target
  /// only specific alarms named "WebServerCPUAlarm" and
  /// "DatabaseConnectionAlarm", you would create an IAM policy with one
  /// statement granting <code>cloudwatch:PutAlarmMuteRule</code> on the alarm
  /// mute rule resource
  /// (<code>arn:aws:cloudwatch:\[REGION\]:123456789012:alarm-mute-rule:*</code>),
  /// and another statement granting <code>cloudwatch:PutAlarmMuteRule</code> on
  /// the targeted alarm resources
  /// (<code>arn:aws:cloudwatch:\[REGION\]:123456789012:alarm:WebServerCPUAlarm</code>
  /// and
  /// <code>arn:aws:cloudwatch:\[REGION\]:123456789012:alarm:DatabaseConnectionAlarm</code>).
  ///
  /// You can also use IAM policy conditions to allow targeting alarms based on
  /// resource tags. For example, you can restrict users to create/update mute
  /// rules to only target alarms that have a specific tag key-value pair, such
  /// as <code>Team=TeamA</code>.
  ///
  /// May throw [LimitExceededFault].
  ///
  /// Parameter [name] :
  /// The name of the alarm mute rule. This name must be unique within your
  /// Amazon Web Services account and region.
  ///
  /// Parameter [rule] :
  /// The configuration that defines when and how long alarms should be muted.
  ///
  /// Parameter [description] :
  /// A description of the alarm mute rule that helps you identify its purpose.
  ///
  /// Parameter [expireDate] :
  /// The date and time when the mute rule expires and is no longer evaluated,
  /// specified as a timestamp in ISO 8601 format (for example,
  /// <code>2026-12-31T23:59:59Z</code>). After this time, the rule status
  /// becomes EXPIRED and will no longer mute the targeted alarms.
  ///
  /// Parameter [muteTargets] :
  /// Specifies which alarms this rule applies to.
  ///
  /// Parameter [startDate] :
  /// The date and time after which the mute rule takes effect, specified as a
  /// timestamp in ISO 8601 format (for example,
  /// <code>2026-04-15T08:00:00Z</code>). If not specified, the mute rule takes
  /// effect immediately upon creation and the mutes are applied as per the
  /// schedule expression.
  ///
  /// Parameter [tags] :
  /// A list of key-value pairs to associate with the alarm mute rule. You can
  /// use tags to categorize and manage your mute rules.
  Future<void> putAlarmMuteRule({
    required String name,
    required Rule rule,
    String? description,
    DateTime? expireDate,
    MuteTargets? muteTargets,
    DateTime? startDate,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.PutAlarmMuteRule'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Name': name,
        'Rule': rule,
        if (description != null) 'Description': description,
        if (expireDate != null) 'ExpireDate': unixTimestampToJson(expireDate),
        if (muteTargets != null) 'MuteTargets': muteTargets,
        if (startDate != null) 'StartDate': unixTimestampToJson(startDate),
        if (tags != null) 'Tags': tags,
      },
    );
  }

  /// Creates an anomaly detection model for a CloudWatch metric. You can use
  /// the model to display a band of expected normal values when the metric is
  /// graphed.
  ///
  /// If you have enabled unified cross-account observability, and this account
  /// is a monitoring account, the metric can be in the same account or a source
  /// account. You can specify the account ID in the object you specify in the
  /// <code>SingleMetricAnomalyDetector</code> parameter.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Anomaly_Detection.html">CloudWatch
  /// Anomaly Detection</a>.
  ///
  /// May throw [InternalServiceFault].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [InvalidParameterValueException].
  /// May throw [LimitExceededException].
  /// May throw [MissingRequiredParameterException].
  ///
  /// Parameter [configuration] :
  /// The configuration specifies details about how the anomaly detection model
  /// is to be trained, including time ranges to exclude when training and
  /// updating the model. You can specify as many as 10 time ranges.
  ///
  /// The configuration can also include the time zone to use for the metric.
  ///
  /// Parameter [dimensions] :
  /// The metric dimensions to create the anomaly detection model for.
  ///
  /// Parameter [metricCharacteristics] :
  /// Use this object to include parameters to provide information about your
  /// metric to CloudWatch to help it build more accurate anomaly detection
  /// models. Currently, it includes the <code>PeriodicSpikes</code> parameter.
  ///
  /// Parameter [metricMathAnomalyDetector] :
  /// The metric math anomaly detector to be created.
  ///
  /// When using <code>MetricMathAnomalyDetector</code>, you cannot include the
  /// following parameters in the same operation:
  ///
  /// <ul>
  /// <li>
  /// <code>Dimensions</code>
  /// </li>
  /// <li>
  /// <code>MetricName</code>
  /// </li>
  /// <li>
  /// <code>Namespace</code>
  /// </li>
  /// <li>
  /// <code>Stat</code>
  /// </li>
  /// <li>
  /// the <code>SingleMetricAnomalyDetector</code> parameters of
  /// <code>PutAnomalyDetectorInput</code>
  /// </li>
  /// </ul>
  /// Instead, specify the metric math anomaly detector attributes as part of
  /// the property <code>MetricMathAnomalyDetector</code>.
  ///
  /// Parameter [metricName] :
  /// The name of the metric to create the anomaly detection model for.
  ///
  /// Parameter [namespace] :
  /// The namespace of the metric to create the anomaly detection model for.
  ///
  /// Parameter [singleMetricAnomalyDetector] :
  /// A single metric anomaly detector to be created.
  ///
  /// When using <code>SingleMetricAnomalyDetector</code>, you cannot include
  /// the following parameters in the same operation:
  ///
  /// <ul>
  /// <li>
  /// <code>Dimensions</code>
  /// </li>
  /// <li>
  /// <code>MetricName</code>
  /// </li>
  /// <li>
  /// <code>Namespace</code>
  /// </li>
  /// <li>
  /// <code>Stat</code>
  /// </li>
  /// <li>
  /// the <code>MetricMathAnomalyDetector</code> parameters of
  /// <code>PutAnomalyDetectorInput</code>
  /// </li>
  /// </ul>
  /// Instead, specify the single metric anomaly detector attributes as part of
  /// the property <code>SingleMetricAnomalyDetector</code>.
  ///
  /// Parameter [stat] :
  /// The statistic to use for the metric and the anomaly detection model.
  Future<PutAnomalyDetectorOutput> putAnomalyDetector({
    AnomalyDetectorConfiguration? configuration,
    List<Dimension>? dimensions,
    MetricCharacteristics? metricCharacteristics,
    MetricMathAnomalyDetector? metricMathAnomalyDetector,
    String? metricName,
    String? namespace,
    SingleMetricAnomalyDetector? singleMetricAnomalyDetector,
    String? stat,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.PutAnomalyDetector'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        if (configuration != null) 'Configuration': configuration,
        if (dimensions != null) 'Dimensions': dimensions,
        if (metricCharacteristics != null)
          'MetricCharacteristics': metricCharacteristics,
        if (metricMathAnomalyDetector != null)
          'MetricMathAnomalyDetector': metricMathAnomalyDetector,
        if (metricName != null) 'MetricName': metricName,
        if (namespace != null) 'Namespace': namespace,
        if (singleMetricAnomalyDetector != null)
          'SingleMetricAnomalyDetector': singleMetricAnomalyDetector,
        if (stat != null) 'Stat': stat,
      },
    );

    return PutAnomalyDetectorOutput.fromJson(jsonResponse.body);
  }

  /// Creates or updates a <i>composite alarm</i>. When you create a composite
  /// alarm, you specify a rule expression for the alarm that takes into account
  /// the alarm states of other alarms that you have created. The composite
  /// alarm goes into ALARM state only if all conditions of the rule are met.
  ///
  /// The alarms specified in a composite alarm's rule expression can include
  /// metric alarms and other composite alarms. The rule expression of a
  /// composite alarm can include as many as 100 underlying alarms. Any single
  /// alarm can be included in the rule expressions of as many as 150 composite
  /// alarms.
  ///
  /// Using composite alarms can reduce alarm noise. You can create multiple
  /// metric alarms, and also create a composite alarm and set up alerts only
  /// for the composite alarm. For example, you could create a composite alarm
  /// that goes into ALARM state only when more than one of the underlying
  /// metric alarms are in ALARM state.
  ///
  /// Composite alarms can take the following actions:
  ///
  /// <ul>
  /// <li>
  /// Notify Amazon SNS topics.
  /// </li>
  /// <li>
  /// Invoke Lambda functions.
  /// </li>
  /// <li>
  /// Create OpsItems in Systems Manager Ops Center.
  /// </li>
  /// <li>
  /// Create incidents in Systems Manager Incident Manager.
  /// </li>
  /// </ul> <note>
  /// It is possible to create a loop or cycle of composite alarms, where
  /// composite alarm A depends on composite alarm B, and composite alarm B also
  /// depends on composite alarm A. In this scenario, you can't delete any
  /// composite alarm that is part of the cycle because there is always still a
  /// composite alarm that depends on that alarm that you want to delete.
  ///
  /// To get out of such a situation, you must break the cycle by changing the
  /// rule of one of the composite alarms in the cycle to remove a dependency
  /// that creates the cycle. The simplest change to make to break a cycle is to
  /// change the <code>AlarmRule</code> of one of the alarms to
  /// <code>false</code>.
  ///
  /// Additionally, the evaluation of composite alarms stops if CloudWatch
  /// detects a cycle in the evaluation path.
  /// </note>
  /// When this operation creates an alarm, the alarm state is immediately set
  /// to <code>INSUFFICIENT_DATA</code>. The alarm is then evaluated and its
  /// state is set appropriately. Any actions associated with the new state are
  /// then executed. For a composite alarm, this initial time after creation is
  /// the only time that the alarm can be in <code>INSUFFICIENT_DATA</code>
  /// state.
  ///
  /// When you update an existing alarm, its state is left unchanged, but the
  /// update completely overwrites the previous configuration of the alarm.
  ///
  /// To use this operation, you must be signed on with the
  /// <code>cloudwatch:PutCompositeAlarm</code> permission that is scoped to
  /// <code>*</code>. You can't create a composite alarms if your
  /// <code>cloudwatch:PutCompositeAlarm</code> permission has a narrower scope.
  ///
  /// If you are an IAM user, you must have
  /// <code>iam:CreateServiceLinkedRole</code> to create a composite alarm that
  /// has Systems Manager OpsItem actions.
  ///
  /// May throw [LimitExceededFault].
  ///
  /// Parameter [alarmName] :
  /// The name for the composite alarm. This name must be unique within the
  /// Region.
  ///
  /// Parameter [alarmRule] :
  /// An expression that specifies which other alarms are to be evaluated to
  /// determine this composite alarm's state. For each alarm that you reference,
  /// you designate a function that specifies whether that alarm needs to be in
  /// ALARM state, OK state, or INSUFFICIENT_DATA state. You can use operators
  /// (AND, OR and NOT) to combine multiple functions in a single expression.
  /// You can use parenthesis to logically group the functions in your
  /// expression.
  ///
  /// You can use either alarm names or ARNs to reference the other alarms that
  /// are to be evaluated.
  ///
  /// Functions can include the following:
  ///
  /// <ul>
  /// <li>
  /// <code>ALARM("<i>alarm-name</i> or <i>alarm-ARN</i>")</code> is TRUE if the
  /// named alarm is in ALARM state.
  /// </li>
  /// <li>
  /// <code>OK("<i>alarm-name</i> or <i>alarm-ARN</i>")</code> is TRUE if the
  /// named alarm is in OK state.
  /// </li>
  /// <li>
  /// <code>INSUFFICIENT_DATA("<i>alarm-name</i> or <i>alarm-ARN</i>")</code> is
  /// TRUE if the named alarm is in INSUFFICIENT_DATA state.
  /// </li>
  /// <li>
  /// <code>TRUE</code> always evaluates to TRUE.
  /// </li>
  /// <li>
  /// <code>FALSE</code> always evaluates to FALSE.
  /// </li>
  /// </ul>
  /// TRUE and FALSE are useful for testing a complex <code>AlarmRule</code>
  /// structure, and for testing your alarm actions.
  ///
  /// Alarm names specified in <code>AlarmRule</code> can be surrounded with
  /// double-quotes ("), but do not have to be.
  ///
  /// The following are some examples of <code>AlarmRule</code>:
  ///
  /// <ul>
  /// <li>
  /// <code>ALARM(CPUUtilizationTooHigh) AND ALARM(DiskReadOpsTooHigh)</code>
  /// specifies that the composite alarm goes into ALARM state only if both
  /// CPUUtilizationTooHigh and DiskReadOpsTooHigh alarms are in ALARM state.
  /// </li>
  /// <li>
  /// <code>ALARM(CPUUtilizationTooHigh) AND NOT
  /// ALARM(DeploymentInProgress)</code> specifies that the alarm goes to ALARM
  /// state if CPUUtilizationTooHigh is in ALARM state and DeploymentInProgress
  /// is not in ALARM state. This example reduces alarm noise during a known
  /// deployment window.
  /// </li>
  /// <li>
  /// <code>(ALARM(CPUUtilizationTooHigh) OR ALARM(DiskReadOpsTooHigh)) AND
  /// OK(NetworkOutTooHigh)</code> goes into ALARM state if
  /// CPUUtilizationTooHigh OR DiskReadOpsTooHigh is in ALARM state, and if
  /// NetworkOutTooHigh is in OK state. This provides another example of using a
  /// composite alarm to prevent noise. This rule ensures that you are not
  /// notified with an alarm action on high CPU or disk usage if a known network
  /// problem is also occurring.
  /// </li>
  /// </ul>
  /// The <code>AlarmRule</code> can specify as many as 100 "children" alarms.
  /// The <code>AlarmRule</code> expression can have as many as 500 elements.
  /// Elements are child alarms, TRUE or FALSE statements, and parentheses.
  ///
  /// Parameter [actionsEnabled] :
  /// Indicates whether actions should be executed during any changes to the
  /// alarm state of the composite alarm. The default is <code>TRUE</code>.
  ///
  /// Parameter [actionsSuppressor] :
  /// Actions will be suppressed if the suppressor alarm is in the
  /// <code>ALARM</code> state. <code>ActionsSuppressor</code> can be an
  /// AlarmName or an Amazon Resource Name (ARN) from an existing alarm.
  ///
  /// Parameter [actionsSuppressorExtensionPeriod] :
  /// The maximum time in seconds that the composite alarm waits after
  /// suppressor alarm goes out of the <code>ALARM</code> state. After this
  /// time, the composite alarm performs its actions.
  /// <important>
  /// <code>ExtensionPeriod</code> is required only when
  /// <code>ActionsSuppressor</code> is specified.
  /// </important>
  ///
  /// Parameter [actionsSuppressorWaitPeriod] :
  /// The maximum time in seconds that the composite alarm waits for the
  /// suppressor alarm to go into the <code>ALARM</code> state. After this time,
  /// the composite alarm performs its actions.
  /// <important>
  /// <code>WaitPeriod</code> is required only when
  /// <code>ActionsSuppressor</code> is specified.
  /// </important>
  ///
  /// Parameter [alarmActions] :
  /// The actions to execute when this alarm transitions to the
  /// <code>ALARM</code> state from any other state. Each action is specified as
  /// an Amazon Resource Name (ARN).
  ///
  /// Valid Values: \]
  ///
  /// <b>Amazon SNS actions:</b>
  ///
  /// <code>arn:aws:sns:<i>region</i>:<i>account-id</i>:<i>sns-topic-name</i>
  /// </code>
  ///
  /// <b>Lambda actions:</b>
  ///
  /// <ul>
  /// <li>
  /// Invoke the latest version of a Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>
  /// </code>
  /// </li>
  /// <li>
  /// Invoke a specific version of a Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>:<i>version-number</i>
  /// </code>
  /// </li>
  /// <li>
  /// Invoke a function by using an alias Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>:<i>alias-name</i>
  /// </code>
  /// </li>
  /// </ul>
  /// <b>Systems Manager actions:</b>
  ///
  /// <code>arn:aws:ssm:<i>region</i>:<i>account-id</i>:opsitem:<i>severity</i>
  /// </code>
  ///
  /// <b>Start a Amazon Q Developer operational investigation</b>
  ///
  /// <code>arn:aws:aiops:<i>region</i>:<i>account-id</i>:investigation-group:<i>investigation-group-id</i>
  /// </code>
  ///
  /// Parameter [alarmDescription] :
  /// The description for the composite alarm.
  ///
  /// Parameter [insufficientDataActions] :
  /// The actions to execute when this alarm transitions to the
  /// <code>INSUFFICIENT_DATA</code> state from any other state. Each action is
  /// specified as an Amazon Resource Name (ARN).
  ///
  /// Valid Values: \]
  ///
  /// <b>Amazon SNS actions:</b>
  ///
  /// <code>arn:aws:sns:<i>region</i>:<i>account-id</i>:<i>sns-topic-name</i>
  /// </code>
  ///
  /// <b>Lambda actions:</b>
  ///
  /// <ul>
  /// <li>
  /// Invoke the latest version of a Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>
  /// </code>
  /// </li>
  /// <li>
  /// Invoke a specific version of a Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>:<i>version-number</i>
  /// </code>
  /// </li>
  /// <li>
  /// Invoke a function by using an alias Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>:<i>alias-name</i>
  /// </code>
  /// </li>
  /// </ul>
  ///
  /// Parameter [oKActions] :
  /// The actions to execute when this alarm transitions to an <code>OK</code>
  /// state from any other state. Each action is specified as an Amazon Resource
  /// Name (ARN).
  ///
  /// Valid Values: \]
  ///
  /// <b>Amazon SNS actions:</b>
  ///
  /// <code>arn:aws:sns:<i>region</i>:<i>account-id</i>:<i>sns-topic-name</i>
  /// </code>
  ///
  /// <b>Lambda actions:</b>
  ///
  /// <ul>
  /// <li>
  /// Invoke the latest version of a Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>
  /// </code>
  /// </li>
  /// <li>
  /// Invoke a specific version of a Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>:<i>version-number</i>
  /// </code>
  /// </li>
  /// <li>
  /// Invoke a function by using an alias Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>:<i>alias-name</i>
  /// </code>
  /// </li>
  /// </ul>
  ///
  /// Parameter [tags] :
  /// A list of key-value pairs to associate with the alarm. You can associate
  /// as many as 50 tags with an alarm. To be able to associate tags with the
  /// alarm when you create the alarm, you must have the
  /// <code>cloudwatch:TagResource</code> permission.
  ///
  /// Tags can help you organize and categorize your resources. You can also use
  /// them to scope user permissions by granting a user permission to access or
  /// change only resources with certain tag values.
  ///
  /// If you are using this operation to update an existing alarm, any tags you
  /// specify in this parameter are ignored. To change the tags of an existing
  /// alarm, use <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_TagResource.html">TagResource</a>
  /// or <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_UntagResource.html">UntagResource</a>.
  Future<void> putCompositeAlarm({
    required String alarmName,
    required String alarmRule,
    bool? actionsEnabled,
    String? actionsSuppressor,
    int? actionsSuppressorExtensionPeriod,
    int? actionsSuppressorWaitPeriod,
    List<String>? alarmActions,
    String? alarmDescription,
    List<String>? insufficientDataActions,
    List<String>? oKActions,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.PutCompositeAlarm'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AlarmName': alarmName,
        'AlarmRule': alarmRule,
        if (actionsEnabled != null) 'ActionsEnabled': actionsEnabled,
        if (actionsSuppressor != null) 'ActionsSuppressor': actionsSuppressor,
        if (actionsSuppressorExtensionPeriod != null)
          'ActionsSuppressorExtensionPeriod': actionsSuppressorExtensionPeriod,
        if (actionsSuppressorWaitPeriod != null)
          'ActionsSuppressorWaitPeriod': actionsSuppressorWaitPeriod,
        if (alarmActions != null) 'AlarmActions': alarmActions,
        if (alarmDescription != null) 'AlarmDescription': alarmDescription,
        if (insufficientDataActions != null)
          'InsufficientDataActions': insufficientDataActions,
        if (oKActions != null) 'OKActions': oKActions,
        if (tags != null) 'Tags': tags,
      },
    );
  }

  /// Creates a dashboard if it does not already exist, or updates an existing
  /// dashboard. If you update a dashboard, the entire contents are replaced
  /// with what you specify here.
  ///
  /// All dashboards in your account are global, not region-specific.
  ///
  /// A simple way to create a dashboard using <code>PutDashboard</code> is to
  /// copy an existing dashboard. To copy an existing dashboard using the
  /// console, you can load the dashboard and then use the View/edit source
  /// command in the Actions menu to display the JSON block for that dashboard.
  /// Another way to copy a dashboard is to use <code>GetDashboard</code>, and
  /// then use the data returned within <code>DashboardBody</code> as the
  /// template for the new dashboard when you call <code>PutDashboard</code>.
  ///
  /// When you create a dashboard with <code>PutDashboard</code>, a good
  /// practice is to add a text widget at the top of the dashboard with a
  /// message that the dashboard was created by script and should not be changed
  /// in the console. This message could also point console users to the
  /// location of the <code>DashboardBody</code> script or the CloudFormation
  /// template used to create the dashboard.
  ///
  /// May throw [ConflictException].
  /// May throw [DashboardInvalidInputError].
  /// May throw [InternalServiceFault].
  ///
  /// Parameter [dashboardBody] :
  /// The detailed information about the dashboard in JSON format, including the
  /// widgets to include and their location on the dashboard. This parameter is
  /// required.
  ///
  /// For more information about the syntax, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Dashboard-Body-Structure.html">Dashboard
  /// Body Structure and Syntax</a>.
  ///
  /// Parameter [dashboardName] :
  /// The name of the dashboard. If a dashboard with this name already exists,
  /// this call modifies that dashboard, replacing its current contents.
  /// Otherwise, a new dashboard is created. The maximum length is 255, and
  /// valid characters are A-Z, a-z, 0-9, "-", and "_". This parameter is
  /// required.
  ///
  /// Parameter [tags] :
  /// A list of key-value pairs to associate with the dashboard. You can
  /// associate as many as 50 tags with a dashboard.
  ///
  /// Tags can help you organize and categorize your dashboards. You can also
  /// use them to scope user permissions by granting a user permission to access
  /// or change only dashboards with certain tag values.
  ///
  /// You can use this parameter only when creating a new dashboard. If you
  /// specify <code>Tags</code> when updating an existing dashboard, the tag
  /// updates are ignored. To add or update tags on an existing dashboard, use
  /// <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_TagResource.html">TagResource</a>.
  /// To remove tags, use <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_UntagResource.html">UntagResource</a>.
  Future<PutDashboardOutput> putDashboard({
    required String dashboardBody,
    required String dashboardName,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.PutDashboard'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'DashboardBody': dashboardBody,
        'DashboardName': dashboardName,
        if (tags != null) 'Tags': tags,
      },
    );

    return PutDashboardOutput.fromJson(jsonResponse.body);
  }

  /// Creates a Contributor Insights rule. Rules evaluate log events in a
  /// CloudWatch Logs log group, enabling you to find contributor data for the
  /// log events in that log group. For more information, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/ContributorInsights.html">Using
  /// Contributor Insights to Analyze High-Cardinality Data</a>.
  ///
  /// If you create a rule, delete it, and then re-create it with the same name,
  /// historical data from the first time the rule was created might not be
  /// available.
  ///
  /// May throw [InvalidParameterValueException].
  /// May throw [LimitExceededException].
  /// May throw [MissingRequiredParameterException].
  ///
  /// Parameter [ruleDefinition] :
  /// The definition of the rule, as a JSON object. For details on the valid
  /// syntax, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/ContributorInsights-RuleSyntax.html">Contributor
  /// Insights Rule Syntax</a>.
  ///
  /// Parameter [ruleName] :
  /// A unique name for the rule.
  ///
  /// Parameter [applyOnTransformedLogs] :
  /// Specify <code>true</code> to have this rule evaluate log events after they
  /// have been transformed by <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation.html">Log
  /// transformation</a>. If you specify <code>true</code>, then the log events
  /// in log groups that have transformers will be evaluated by Contributor
  /// Insights after being transformed. Log groups that don't have transformers
  /// will still have their original log events evaluated by Contributor
  /// Insights.
  ///
  /// The default is <code>false</code>
  /// <note>
  /// If a log group has a transformer, and transformation fails for some log
  /// events, those log events won't be evaluated by Contributor Insights. For
  /// information about investigating log transformation failures, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/Transformation-Errors-Metrics.html">Transformation
  /// metrics and errors</a>.
  /// </note>
  ///
  /// Parameter [ruleState] :
  /// The state of the rule. Valid values are ENABLED and DISABLED.
  ///
  /// Parameter [tags] :
  /// A list of key-value pairs to associate with the Contributor Insights rule.
  /// You can associate as many as 50 tags with a rule.
  ///
  /// Tags can help you organize and categorize your resources. You can also use
  /// them to scope user permissions, by granting a user permission to access or
  /// change only the resources that have certain tag values.
  ///
  /// To be able to associate tags with a rule, you must have the
  /// <code>cloudwatch:TagResource</code> permission in addition to the
  /// <code>cloudwatch:PutInsightRule</code> permission.
  ///
  /// If you are using this operation to update an existing Contributor Insights
  /// rule, any tags you specify in this parameter are ignored. To change the
  /// tags of an existing rule, use <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_TagResource.html">TagResource</a>.
  Future<void> putInsightRule({
    required String ruleDefinition,
    required String ruleName,
    bool? applyOnTransformedLogs,
    String? ruleState,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.PutInsightRule'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'RuleDefinition': ruleDefinition,
        'RuleName': ruleName,
        if (applyOnTransformedLogs != null)
          'ApplyOnTransformedLogs': applyOnTransformedLogs,
        if (ruleState != null) 'RuleState': ruleState,
        if (tags != null) 'Tags': tags,
      },
    );
  }

  /// Creates or updates a log alarm. A log alarm evaluates the results of a
  /// CloudWatch Logs scheduled query against the configured threshold and
  /// comparison operator to determine its state.
  ///
  /// When you create a log alarm, the operation creates a service-managed
  /// CloudWatch Logs scheduled query that runs the query string you provide on
  /// the schedule you configure. Each scheduled query execution returns one or
  /// more aggregated values determined by the
  /// <code>AggregationExpression</code>, and each aggregated value is compared
  /// against the alarm <code>Threshold</code> to determine the alarm state. The
  /// alarm uses M-out-of-N evaluation: if <code>QueryResultsToAlarm</code> out
  /// of the most recent <code>QueryResultsToEvaluate</code> query results
  /// breach the threshold, the alarm transitions to <code>ALARM</code>.
  ///
  /// Log alarms support the alarm states (<code>OK</code>, <code>ALARM</code>,
  /// <code>INSUFFICIENT_DATA</code>). Configure transition actions using
  /// <code>OKActions</code>, <code>AlarmActions</code>, and
  /// <code>InsufficientDataActions</code>.
  ///
  /// If you call this operation with the name of an existing log alarm, the
  /// operation replaces the previous configuration of that alarm.
  ///
  /// <b>Permissions</b>
  ///
  /// To create or update a log alarm, you must have the
  /// <code>cloudwatch:PutLogAlarm</code> permission. The IAM role specified in
  /// <code>ScheduledQueryRoleARN</code> must grant the CloudWatch Alarms
  /// service permission to execute scheduled queries on the specified log
  /// groups. If you set <code>ActionLogLineCount</code>, the role specified in
  /// <code>ActionLogLineRoleArn</code> must grant permission to retrieve log
  /// events for inclusion in alarm notifications.
  ///
  /// May throw [LimitExceededFault].
  /// May throw [ResourceConflict].
  ///
  /// Parameter [alarmName] :
  /// The name for the alarm. This name must be unique within the Amazon Web
  /// Services account and Region.
  ///
  /// Parameter [comparisonOperator] :
  /// The arithmetic operation to use when comparing the aggregated query result
  /// and the threshold. The aggregated query result is used as the first
  /// operand. Valid values are <code>GreaterThanThreshold</code>,
  /// <code>GreaterThanOrEqualToThreshold</code>,
  /// <code>LessThanThreshold</code>, and
  /// <code>LessThanOrEqualToThreshold</code>.
  ///
  /// Parameter [queryResultsToAlarm] :
  /// The number of query results, out of the most recent
  /// <code>QueryResultsToEvaluate</code> results, that must breach the
  /// threshold to trigger the alarm to transition to <code>ALARM</code> (the M
  /// in M-of-N evaluation). Must be less than or equal to
  /// <code>QueryResultsToEvaluate</code>.
  ///
  /// Parameter [queryResultsToEvaluate] :
  /// The number of most recent scheduled query results to evaluate against the
  /// threshold (the N in M-of-N evaluation). Valid range is 1 through 100.
  ///
  /// Parameter [scheduledQueryConfiguration] :
  /// The configuration of the underlying CloudWatch Logs scheduled query that
  /// this alarm evaluates, including the query string, log groups, schedule,
  /// and aggregation expression.
  ///
  /// Parameter [threshold] :
  /// The value to compare with the aggregated query result.
  ///
  /// Parameter [actionLogLineCount] :
  /// The number of log lines from the most recent scheduled query execution to
  /// include in alarm action notifications. Valid range is 0 through 50. The
  /// default is 0, which means no log lines are included.
  ///
  /// Parameter [actionLogLineRoleArn] :
  /// The Amazon Resource Name (ARN) of an IAM role that CloudWatch assumes to
  /// retrieve log events for inclusion in alarm action notifications. Required
  /// when <code>ActionLogLineCount</code> is greater than 0.
  ///
  /// Parameter [actionsEnabled] :
  /// Indicates whether actions should be executed during any changes to the
  /// alarm state. The default is <code>true</code>.
  ///
  /// Parameter [alarmActions] :
  /// The actions to execute when this alarm transitions to the
  /// <code>ALARM</code> state from any other state. Each action is specified as
  /// an Amazon Resource Name (ARN).
  ///
  /// Valid Values:
  ///
  /// <b>Amazon SNS actions:</b>
  ///
  /// <code>arn:aws:sns:<i>region</i>:<i>account-id</i>:<i>sns-topic-name</i>
  /// </code>
  ///
  /// <b>Lambda actions:</b>
  ///
  /// <ul>
  /// <li>
  /// Invoke the latest version of a Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>
  /// </code>
  /// </li>
  /// <li>
  /// Invoke a specific version of a Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>:<i>version-number</i>
  /// </code>
  /// </li>
  /// <li>
  /// Invoke a function by using an alias Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>:<i>alias-name</i>
  /// </code>
  /// </li>
  /// </ul>
  /// <b>Systems Manager actions:</b>
  ///
  /// <code>arn:aws:ssm:<i>region</i>:<i>account-id</i>:opsitem:<i>severity</i>
  /// </code>
  ///
  /// Parameter [alarmDescription] :
  /// The description for the alarm.
  ///
  /// Parameter [insufficientDataActions] :
  /// The actions to execute when this alarm transitions to the
  /// <code>INSUFFICIENT_DATA</code> state from any other state. Each action is
  /// specified as an Amazon Resource Name (ARN).
  ///
  /// Valid Values:
  ///
  /// <b>Amazon SNS actions:</b>
  ///
  /// <code>arn:aws:sns:<i>region</i>:<i>account-id</i>:<i>sns-topic-name</i>
  /// </code>
  ///
  /// <b>Lambda actions:</b>
  ///
  /// <ul>
  /// <li>
  /// Invoke the latest version of a Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>
  /// </code>
  /// </li>
  /// <li>
  /// Invoke a specific version of a Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>:<i>version-number</i>
  /// </code>
  /// </li>
  /// <li>
  /// Invoke a function by using an alias Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>:<i>alias-name</i>
  /// </code>
  /// </li>
  /// </ul>
  ///
  /// Parameter [oKActions] :
  /// The actions to execute when this alarm transitions to the <code>OK</code>
  /// state from any other state. Each action is specified as an Amazon Resource
  /// Name (ARN).
  ///
  /// Valid Values:
  ///
  /// <b>Amazon SNS actions:</b>
  ///
  /// <code>arn:aws:sns:<i>region</i>:<i>account-id</i>:<i>sns-topic-name</i>
  /// </code>
  ///
  /// <b>Lambda actions:</b>
  ///
  /// <ul>
  /// <li>
  /// Invoke the latest version of a Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>
  /// </code>
  /// </li>
  /// <li>
  /// Invoke a specific version of a Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>:<i>version-number</i>
  /// </code>
  /// </li>
  /// <li>
  /// Invoke a function by using an alias Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>:<i>alias-name</i>
  /// </code>
  /// </li>
  /// </ul>
  ///
  /// Parameter [tags] :
  /// A list of key-value pairs to associate with the alarm. You can use tags to
  /// categorize and manage your alarms.
  ///
  /// Parameter [treatMissingData] :
  /// Sets how this alarm is to handle missing data points. Valid values are
  /// <code>breaching</code>, <code>notBreaching</code>, <code>ignore</code>,
  /// and <code>missing</code>. If this parameter is omitted, the default
  /// behavior of <code>missing</code> is used.
  Future<void> putLogAlarm({
    required String alarmName,
    required ComparisonOperator comparisonOperator,
    required int queryResultsToAlarm,
    required int queryResultsToEvaluate,
    required ScheduledQueryConfiguration scheduledQueryConfiguration,
    required double threshold,
    int? actionLogLineCount,
    String? actionLogLineRoleArn,
    bool? actionsEnabled,
    List<String>? alarmActions,
    String? alarmDescription,
    List<String>? insufficientDataActions,
    List<String>? oKActions,
    List<Tag>? tags,
    String? treatMissingData,
  }) async {
    _s.validateNumRange(
      'queryResultsToAlarm',
      queryResultsToAlarm,
      1,
      1152921504606846976,
      isRequired: true,
    );
    _s.validateNumRange(
      'queryResultsToEvaluate',
      queryResultsToEvaluate,
      1,
      1152921504606846976,
      isRequired: true,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.PutLogAlarm'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AlarmName': alarmName,
        'ComparisonOperator': comparisonOperator.value,
        'QueryResultsToAlarm': queryResultsToAlarm,
        'QueryResultsToEvaluate': queryResultsToEvaluate,
        'ScheduledQueryConfiguration': scheduledQueryConfiguration,
        'Threshold': _s.encodeJsonDouble(threshold),
        if (actionLogLineCount != null)
          'ActionLogLineCount': actionLogLineCount,
        if (actionLogLineRoleArn != null)
          'ActionLogLineRoleArn': actionLogLineRoleArn,
        if (actionsEnabled != null) 'ActionsEnabled': actionsEnabled,
        if (alarmActions != null) 'AlarmActions': alarmActions,
        if (alarmDescription != null) 'AlarmDescription': alarmDescription,
        if (insufficientDataActions != null)
          'InsufficientDataActions': insufficientDataActions,
        if (oKActions != null) 'OKActions': oKActions,
        if (tags != null) 'Tags': tags,
        if (treatMissingData != null) 'TreatMissingData': treatMissingData,
      },
    );
  }

  /// Creates a managed Contributor Insights rule for a specified Amazon Web
  /// Services resource. When you enable a managed rule, you create a
  /// Contributor Insights rule that collects data from Amazon Web Services
  /// services. You cannot edit these rules with <code>PutInsightRule</code>.
  /// The rules can be enabled, disabled, and deleted using
  /// <code>EnableInsightRules</code>, <code>DisableInsightRules</code>, and
  /// <code>DeleteInsightRules</code>. If a previously created managed rule is
  /// currently disabled, a subsequent call to this API will re-enable it. Use
  /// <code>ListManagedInsightRules</code> to describe all available rules.
  ///
  /// May throw [InvalidParameterValueException].
  /// May throw [MissingRequiredParameterException].
  ///
  /// Parameter [managedRules] :
  /// A list of <code>ManagedRules</code> to enable.
  Future<PutManagedInsightRulesOutput> putManagedInsightRules({
    required List<ManagedRule> managedRules,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.PutManagedInsightRules'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ManagedRules': managedRules,
      },
    );

    return PutManagedInsightRulesOutput.fromJson(jsonResponse.body);
  }

  /// Creates or updates an alarm and associates it with the specified metric,
  /// metric math expression, anomaly detection model, Metrics Insights query,
  /// or PromQL query. For more information about using a Metrics Insights query
  /// for an alarm, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Create_Metrics_Insights_Alarm.html">Create
  /// alarms on Metrics Insights queries</a>.
  ///
  /// Alarms based on anomaly detection models cannot have Auto Scaling actions.
  ///
  /// When this operation creates an alarm, the alarm state is immediately set
  /// to <code>INSUFFICIENT_DATA</code>. For PromQL alarms, the alarm state is
  /// instead immediately set to <code>OK</code>. The alarm is then evaluated
  /// and its state is set appropriately. Any actions associated with the new
  /// state are then executed.
  ///
  /// When you update an existing alarm, its state is left unchanged, but the
  /// update completely overwrites the previous configuration of the alarm.
  ///
  /// If you are an IAM user, you must have Amazon EC2 permissions for some
  /// alarm operations:
  ///
  /// <ul>
  /// <li>
  /// The <code>iam:CreateServiceLinkedRole</code> permission for all alarms
  /// with EC2 actions
  /// </li>
  /// <li>
  /// The <code>iam:CreateServiceLinkedRole</code> permissions to create an
  /// alarm with Systems Manager OpsItem or response plan actions.
  /// </li>
  /// </ul>
  /// The first time you create an alarm in the Amazon Web Services Management
  /// Console, the CLI, or by using the PutMetricAlarm API, CloudWatch creates
  /// the necessary service-linked role for you. The service-linked roles are
  /// called <code>AWSServiceRoleForCloudWatchEvents</code> and
  /// <code>AWSServiceRoleForCloudWatchAlarms_ActionSSM</code>. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_terms-and-concepts.html#iam-term-service-linked-role">Amazon
  /// Web Services service-linked role</a>.
  ///
  /// Each <code>PutMetricAlarm</code> action has a maximum uncompressed payload
  /// of 120 KB.
  ///
  /// <b>Cross-account alarms</b>
  ///
  /// You can set an alarm on metrics in the current account, or in another
  /// account. To create a cross-account alarm that watches a metric in a
  /// different account, you must have completed the following pre-requisites:
  ///
  /// <ul>
  /// <li>
  /// The account where the metrics are located (the <i>sharing account</i>)
  /// must already have a sharing role named
  /// <b>CloudWatch-CrossAccountSharingRole</b>. If it does not already have
  /// this role, you must create it using the instructions in <b>Set up a
  /// sharing account</b> in <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Cross-Account-Cross-Region.html#enable-cross-account-cross-Region">
  /// Cross-account cross-Region CloudWatch console</a>. The policy for that
  /// role must grant access to the ID of the account where you are creating the
  /// alarm.
  /// </li>
  /// <li>
  /// The account where you are creating the alarm (the <i>monitoring
  /// account</i>) must already have a service-linked role named
  /// <b>AWSServiceRoleForCloudWatchCrossAccount</b> to allow CloudWatch to
  /// assume the sharing role in the sharing account. If it does not, you must
  /// create it following the directions in <b>Set up a monitoring account</b>
  /// in <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Cross-Account-Cross-Region.html#enable-cross-account-cross-Region">
  /// Cross-account cross-Region CloudWatch console</a>.
  /// </li>
  /// </ul>
  ///
  /// May throw [LimitExceededFault].
  ///
  /// Parameter [alarmName] :
  /// The name for the alarm. This name must be unique within the Region.
  ///
  /// The name must contain only UTF-8 characters, and can't contain ASCII
  /// control characters
  ///
  /// Parameter [actionsEnabled] :
  /// Indicates whether actions should be executed during any changes to the
  /// alarm state. The default is <code>TRUE</code>.
  ///
  /// Parameter [alarmActions] :
  /// The actions to execute when this alarm transitions to the
  /// <code>ALARM</code> state from any other state. Each action is specified as
  /// an Amazon Resource Name (ARN). Valid values:
  ///
  /// <b>EC2 actions:</b>
  ///
  /// <ul>
  /// <li>
  /// <code>arn:aws:automate:<i>region</i>:ec2:stop</code>
  /// </li>
  /// <li>
  /// <code>arn:aws:automate:<i>region</i>:ec2:terminate</code>
  /// </li>
  /// <li>
  /// <code>arn:aws:automate:<i>region</i>:ec2:reboot</code>
  /// </li>
  /// <li>
  /// <code>arn:aws:automate:<i>region</i>:ec2:recover</code>
  /// </li>
  /// <li>
  /// <code>arn:aws:swf:<i>region</i>:<i>account-id</i>:action/actions/AWS_EC2.InstanceId.Stop/1.0</code>
  /// </li>
  /// <li>
  /// <code>arn:aws:swf:<i>region</i>:<i>account-id</i>:action/actions/AWS_EC2.InstanceId.Terminate/1.0</code>
  /// </li>
  /// <li>
  /// <code>arn:aws:swf:<i>region</i>:<i>account-id</i>:action/actions/AWS_EC2.InstanceId.Reboot/1.0</code>
  /// </li>
  /// <li>
  /// <code>arn:aws:swf:<i>region</i>:<i>account-id</i>:action/actions/AWS_EC2.InstanceId.Recover/1.0</code>
  /// </li>
  /// </ul>
  /// <b>Autoscaling action:</b>
  ///
  /// <ul>
  /// <li>
  /// <code>arn:aws:autoscaling:<i>region</i>:<i>account-id</i>:scalingPolicy:<i>policy-id</i>:autoScalingGroupName/<i>group-friendly-name</i>:policyName/<i>policy-friendly-name</i>
  /// </code>
  /// </li>
  /// </ul>
  /// <b>Lambda actions:</b>
  ///
  /// <ul>
  /// <li>
  /// Invoke the latest version of a Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>
  /// </code>
  /// </li>
  /// <li>
  /// Invoke a specific version of a Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>:<i>version-number</i>
  /// </code>
  /// </li>
  /// <li>
  /// Invoke a function by using an alias Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>:<i>alias-name</i>
  /// </code>
  /// </li>
  /// </ul>
  /// <b>SNS notification action:</b>
  ///
  /// <ul>
  /// <li>
  /// <code>arn:aws:sns:<i>region</i>:<i>account-id</i>:<i>sns-topic-name</i>
  /// </code>
  /// </li>
  /// </ul>
  /// <b>SSM integration actions:</b>
  ///
  /// <ul>
  /// <li>
  /// <code>arn:aws:ssm:<i>region</i>:<i>account-id</i>:opsitem:<i>severity</i>#CATEGORY=<i>category-name</i>
  /// </code>
  /// </li>
  /// <li>
  /// <code>arn:aws:ssm-incidents::<i>account-id</i>:responseplan/<i>response-plan-name</i>
  /// </code>
  /// </li>
  /// </ul>
  /// <b>Start a Amazon Q Developer operational investigation</b>
  ///
  /// <code>arn:aws:aiops:<i>region</i>:<i>account-id</i>:investigation-group:<i>investigation-group-id</i>
  /// </code>
  ///
  /// Parameter [alarmDescription] :
  /// The description for the alarm.
  ///
  /// Parameter [comparisonOperator] :
  /// The arithmetic operation to use when comparing the specified statistic and
  /// threshold. The specified statistic value is used as the first operand.
  ///
  /// The values <code>LessThanLowerOrGreaterThanUpperThreshold</code>,
  /// <code>LessThanLowerThreshold</code>, and
  /// <code>GreaterThanUpperThreshold</code> are used only for alarms based on
  /// anomaly detection models.
  ///
  /// Parameter [datapointsToAlarm] :
  /// The number of data points that must be breaching to trigger the alarm.
  /// This is used only if you are setting an "M out of N" alarm. In that case,
  /// this value is the M. For more information, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/AlarmThatSendsEmail.html#alarm-evaluation">Evaluating
  /// an Alarm</a> in the <i>Amazon CloudWatch User Guide</i>.
  ///
  /// Parameter [dimensions] :
  /// The dimensions for the metric specified in <code>MetricName</code>.
  ///
  /// Parameter [evaluateLowSampleCountPercentile] :
  /// Used only for alarms based on percentiles. If you specify
  /// <code>ignore</code>, the alarm state does not change during periods with
  /// too few data points to be statistically significant. If you specify
  /// <code>evaluate</code> or omit this parameter, the alarm is always
  /// evaluated and possibly changes state no matter how many data points are
  /// available. For more information, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/AlarmThatSendsEmail.html#percentiles-with-low-samples">Percentile-Based
  /// CloudWatch Alarms and Low Data Samples</a>.
  ///
  /// Valid Values: <code>evaluate | ignore</code>
  ///
  /// Parameter [evaluationCriteria] :
  /// The evaluation criteria for the alarm. For each
  /// <code>PutMetricAlarm</code> operation, you must specify either
  /// <code>MetricName</code>, a <code>Metrics</code> array, or an
  /// <code>EvaluationCriteria</code>.
  ///
  /// If you use the <code>EvaluationCriteria</code> parameter, you cannot
  /// include the <code>Namespace</code>, <code>MetricName</code>,
  /// <code>Dimensions</code>, <code>Period</code>, <code>Unit</code>,
  /// <code>Statistic</code>, <code>ExtendedStatistic</code>,
  /// <code>Metrics</code>, <code>Threshold</code>,
  /// <code>ComparisonOperator</code>, <code>ThresholdMetricId</code>,
  /// <code>EvaluationPeriods</code>, or <code>DatapointsToAlarm</code>
  /// parameters of <code>PutMetricAlarm</code> in the same operation. Instead,
  /// all evaluation parameters are defined within this structure.
  ///
  /// For an example of how to use this parameter, see the <b>PromQL alarm</b>
  /// example on this page.
  ///
  /// Parameter [evaluationInterval] :
  /// The frequency, in seconds, at which the alarm is evaluated. Valid values
  /// are 10, 20, 30, and any multiple of 60.
  ///
  /// This parameter is required for alarms that use
  /// <code>EvaluationCriteria</code>, and cannot be specified for alarms
  /// configured with <code>MetricName</code> or <code>Metrics</code>.
  ///
  /// Parameter [evaluationPeriods] :
  /// The number of periods over which data is compared to the specified
  /// threshold. If you are setting an alarm that requires that a number of
  /// consecutive data points be breaching to trigger the alarm, this value
  /// specifies that number. If you are setting an "M out of N" alarm, this
  /// value is the N.
  ///
  /// Parameter [evaluationWindow] :
  /// The evaluation window that the alarm uses to select the range of metric
  /// data that it evaluates. Specify either a sliding window or a wall clock
  /// window. If you omit this parameter, the alarm uses a sliding window.
  ///
  /// A sliding window advances each time the alarm is evaluated, forming a
  /// rolling time window. A wall clock window aligns the evaluated range to
  /// fixed clock boundaries, such as the top of the hour or the start of the
  /// day.
  ///
  /// You can use <code>EvaluationWindow</code> with any type of metric alarm
  /// except alarms that are based on a PromQL query.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/alarm-evaluation-window.html">Alarm
  /// evaluation windows</a> in the <i>CloudWatch User Guide</i>.
  ///
  /// Parameter [extendedStatistic] :
  /// The extended statistic for the metric specified in
  /// <code>MetricName</code>. When you call <code>PutMetricAlarm</code> and
  /// specify a <code>MetricName</code>, you must specify either
  /// <code>Statistic</code> or <code>ExtendedStatistic</code> but not both.
  ///
  /// If you specify <code>ExtendedStatistic</code>, the following are valid
  /// values:
  ///
  /// <ul>
  /// <li>
  /// <code>p90</code>
  /// </li>
  /// <li>
  /// <code>tm90</code>
  /// </li>
  /// <li>
  /// <code>tc90</code>
  /// </li>
  /// <li>
  /// <code>ts90</code>
  /// </li>
  /// <li>
  /// <code>wm90</code>
  /// </li>
  /// <li>
  /// <code>IQM</code>
  /// </li>
  /// <li>
  /// <code>PR(<i>n</i>:<i>m</i>)</code> where n and m are values of the metric
  /// </li>
  /// <li>
  /// <code>TC(<i>X</i>%:<i>X</i>%)</code> where X is between 10 and 90
  /// inclusive.
  /// </li>
  /// <li>
  /// <code>TM(<i>X</i>%:<i>X</i>%)</code> where X is between 10 and 90
  /// inclusive.
  /// </li>
  /// <li>
  /// <code>TS(<i>X</i>%:<i>X</i>%)</code> where X is between 10 and 90
  /// inclusive.
  /// </li>
  /// <li>
  /// <code>WM(<i>X</i>%:<i>X</i>%)</code> where X is between 10 and 90
  /// inclusive.
  /// </li>
  /// </ul>
  /// For more information about these extended statistics, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Statistics-definitions.html">CloudWatch
  /// statistics definitions</a>.
  ///
  /// Parameter [insufficientDataActions] :
  /// The actions to execute when this alarm transitions to the
  /// <code>INSUFFICIENT_DATA</code> state from any other state. Each action is
  /// specified as an Amazon Resource Name (ARN). Valid values:
  ///
  /// <b>EC2 actions:</b>
  ///
  /// <ul>
  /// <li>
  /// <code>arn:aws:automate:<i>region</i>:ec2:stop</code>
  /// </li>
  /// <li>
  /// <code>arn:aws:automate:<i>region</i>:ec2:terminate</code>
  /// </li>
  /// <li>
  /// <code>arn:aws:automate:<i>region</i>:ec2:reboot</code>
  /// </li>
  /// <li>
  /// <code>arn:aws:automate:<i>region</i>:ec2:recover</code>
  /// </li>
  /// <li>
  /// <code>arn:aws:swf:<i>region</i>:<i>account-id</i>:action/actions/AWS_EC2.InstanceId.Stop/1.0</code>
  /// </li>
  /// <li>
  /// <code>arn:aws:swf:<i>region</i>:<i>account-id</i>:action/actions/AWS_EC2.InstanceId.Terminate/1.0</code>
  /// </li>
  /// <li>
  /// <code>arn:aws:swf:<i>region</i>:<i>account-id</i>:action/actions/AWS_EC2.InstanceId.Reboot/1.0</code>
  /// </li>
  /// <li>
  /// <code>arn:aws:swf:<i>region</i>:<i>account-id</i>:action/actions/AWS_EC2.InstanceId.Recover/1.0</code>
  /// </li>
  /// </ul>
  /// <b>Autoscaling action:</b>
  ///
  /// <ul>
  /// <li>
  /// <code>arn:aws:autoscaling:<i>region</i>:<i>account-id</i>:scalingPolicy:<i>policy-id</i>:autoScalingGroupName/<i>group-friendly-name</i>:policyName/<i>policy-friendly-name</i>
  /// </code>
  /// </li>
  /// </ul>
  /// <b>Lambda actions:</b>
  ///
  /// <ul>
  /// <li>
  /// Invoke the latest version of a Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>
  /// </code>
  /// </li>
  /// <li>
  /// Invoke a specific version of a Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>:<i>version-number</i>
  /// </code>
  /// </li>
  /// <li>
  /// Invoke a function by using an alias Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>:<i>alias-name</i>
  /// </code>
  /// </li>
  /// </ul>
  /// <b>SNS notification action:</b>
  ///
  /// <ul>
  /// <li>
  /// <code>arn:aws:sns:<i>region</i>:<i>account-id</i>:<i>sns-topic-name</i>
  /// </code>
  /// </li>
  /// </ul>
  /// <b>SSM integration actions:</b>
  ///
  /// <ul>
  /// <li>
  /// <code>arn:aws:ssm:<i>region</i>:<i>account-id</i>:opsitem:<i>severity</i>#CATEGORY=<i>category-name</i>
  /// </code>
  /// </li>
  /// <li>
  /// <code>arn:aws:ssm-incidents::<i>account-id</i>:responseplan/<i>response-plan-name</i>
  /// </code>
  /// </li>
  /// </ul>
  ///
  /// Parameter [metricName] :
  /// The name for the metric associated with the alarm. For each
  /// <code>PutMetricAlarm</code> operation, you must specify either
  /// <code>MetricName</code>, a <code>Metrics</code> array, or an
  /// <code>EvaluationCriteria</code>.
  ///
  /// If you are creating an alarm based on a math expression, you cannot
  /// specify this parameter, or any of the <code>Namespace</code>,
  /// <code>Dimensions</code>, <code>Period</code>, <code>Unit</code>,
  /// <code>Statistic</code>, or <code>ExtendedStatistic</code> parameters.
  /// Instead, you specify all this information in the <code>Metrics</code>
  /// array.
  ///
  /// Parameter [metrics] :
  /// An array of <code>MetricDataQuery</code> structures that enable you to
  /// create an alarm based on the result of a metric math expression. For each
  /// <code>PutMetricAlarm</code> operation, you must specify either
  /// <code>MetricName</code>, a <code>Metrics</code> array, or an
  /// <code>EvaluationCriteria</code>.
  ///
  /// Each item in the <code>Metrics</code> array either retrieves a metric or
  /// performs a math expression.
  ///
  /// One item in the <code>Metrics</code> array is the expression that the
  /// alarm watches. You designate this expression by setting
  /// <code>ReturnData</code> to true for this object in the array. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_MetricDataQuery.html">MetricDataQuery</a>.
  ///
  /// If you use the <code>Metrics</code> parameter, you cannot include the
  /// <code>Namespace</code>, <code>MetricName</code>, <code>Dimensions</code>,
  /// <code>Period</code>, <code>Unit</code>, <code>Statistic</code>, or
  /// <code>ExtendedStatistic</code> parameters of <code>PutMetricAlarm</code>
  /// in the same operation. Instead, you retrieve the metrics you are using in
  /// your math expression as part of the <code>Metrics</code> array.
  ///
  /// Parameter [namespace] :
  /// The namespace for the metric associated specified in
  /// <code>MetricName</code>.
  ///
  /// Parameter [oKActions] :
  /// The actions to execute when this alarm transitions to an <code>OK</code>
  /// state from any other state. Each action is specified as an Amazon Resource
  /// Name (ARN). Valid values:
  ///
  /// <b>EC2 actions:</b>
  ///
  /// <ul>
  /// <li>
  /// <code>arn:aws:automate:<i>region</i>:ec2:stop</code>
  /// </li>
  /// <li>
  /// <code>arn:aws:automate:<i>region</i>:ec2:terminate</code>
  /// </li>
  /// <li>
  /// <code>arn:aws:automate:<i>region</i>:ec2:reboot</code>
  /// </li>
  /// <li>
  /// <code>arn:aws:automate:<i>region</i>:ec2:recover</code>
  /// </li>
  /// <li>
  /// <code>arn:aws:swf:<i>region</i>:<i>account-id</i>:action/actions/AWS_EC2.InstanceId.Stop/1.0</code>
  /// </li>
  /// <li>
  /// <code>arn:aws:swf:<i>region</i>:<i>account-id</i>:action/actions/AWS_EC2.InstanceId.Terminate/1.0</code>
  /// </li>
  /// <li>
  /// <code>arn:aws:swf:<i>region</i>:<i>account-id</i>:action/actions/AWS_EC2.InstanceId.Reboot/1.0</code>
  /// </li>
  /// <li>
  /// <code>arn:aws:swf:<i>region</i>:<i>account-id</i>:action/actions/AWS_EC2.InstanceId.Recover/1.0</code>
  /// </li>
  /// </ul>
  /// <b>Autoscaling action:</b>
  ///
  /// <ul>
  /// <li>
  /// <code>arn:aws:autoscaling:<i>region</i>:<i>account-id</i>:scalingPolicy:<i>policy-id</i>:autoScalingGroupName/<i>group-friendly-name</i>:policyName/<i>policy-friendly-name</i>
  /// </code>
  /// </li>
  /// </ul>
  /// <b>Lambda actions:</b>
  ///
  /// <ul>
  /// <li>
  /// Invoke the latest version of a Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>
  /// </code>
  /// </li>
  /// <li>
  /// Invoke a specific version of a Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>:<i>version-number</i>
  /// </code>
  /// </li>
  /// <li>
  /// Invoke a function by using an alias Lambda function:
  /// <code>arn:aws:lambda:<i>region</i>:<i>account-id</i>:function:<i>function-name</i>:<i>alias-name</i>
  /// </code>
  /// </li>
  /// </ul>
  /// <b>SNS notification action:</b>
  ///
  /// <ul>
  /// <li>
  /// <code>arn:aws:sns:<i>region</i>:<i>account-id</i>:<i>sns-topic-name</i>
  /// </code>
  /// </li>
  /// </ul>
  /// <b>SSM integration actions:</b>
  ///
  /// <ul>
  /// <li>
  /// <code>arn:aws:ssm:<i>region</i>:<i>account-id</i>:opsitem:<i>severity</i>#CATEGORY=<i>category-name</i>
  /// </code>
  /// </li>
  /// <li>
  /// <code>arn:aws:ssm-incidents::<i>account-id</i>:responseplan/<i>response-plan-name</i>
  /// </code>
  /// </li>
  /// </ul>
  ///
  /// Parameter [period] :
  /// The length, in seconds, used each time the metric specified in
  /// <code>MetricName</code> is evaluated. Valid values are 10, 20, 30, and any
  /// multiple of 60.
  ///
  /// <code>Period</code> is required for alarms based on static thresholds. If
  /// you are creating an alarm based on a metric math expression, you specify
  /// the period for each metric within the objects in the <code>Metrics</code>
  /// array.
  ///
  /// Be sure to specify 10, 20, or 30 only for metrics that are stored by a
  /// <code>PutMetricData</code> call with a <code>StorageResolution</code> of
  /// 1. If you specify a period of 10, 20, or 30 for a metric that does not
  /// have sub-minute resolution, the alarm still attempts to gather data at the
  /// period rate that you specify. In this case, it does not receive data for
  /// the attempts that do not correspond to a one-minute data resolution, and
  /// the alarm might often lapse into INSUFFICENT_DATA status. Specifying 10,
  /// 20, or 30 also sets this alarm as a high-resolution alarm, which has a
  /// higher charge than other alarms. For more information about pricing, see
  /// <a href="https://aws.amazon.com/cloudwatch/pricing/">Amazon CloudWatch
  /// Pricing</a>.
  ///
  /// An alarm's total current evaluation period can be no longer than seven
  /// days, so <code>Period</code> multiplied by <code>EvaluationPeriods</code>
  /// can't be more than 604,800 seconds. For alarms with a period of less than
  /// one hour (3,600 seconds), the total evaluation period can't be longer than
  /// one day (86,400 seconds).
  ///
  /// Parameter [statistic] :
  /// The statistic for the metric specified in <code>MetricName</code>, other
  /// than percentile. For percentile statistics, use
  /// <code>ExtendedStatistic</code>. When you call <code>PutMetricAlarm</code>
  /// and specify a <code>MetricName</code>, you must specify either
  /// <code>Statistic</code> or <code>ExtendedStatistic,</code> but not both.
  ///
  /// Parameter [tags] :
  /// A list of key-value pairs to associate with the alarm. You can associate
  /// as many as 50 tags with an alarm. To be able to associate tags with the
  /// alarm when you create the alarm, you must have the
  /// <code>cloudwatch:TagResource</code> permission.
  ///
  /// Tags can help you organize and categorize your resources. You can also use
  /// them to scope user permissions by granting a user permission to access or
  /// change only resources with certain tag values.
  ///
  /// If you are using this operation to update an existing alarm, any tags you
  /// specify in this parameter are ignored. To change the tags of an existing
  /// alarm, use <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_TagResource.html">TagResource</a>
  /// or <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_UntagResource.html">UntagResource</a>.
  ///
  /// To use this field to set tags for an alarm when you create it, you must be
  /// signed on with both the <code>cloudwatch:PutMetricAlarm</code> and
  /// <code>cloudwatch:TagResource</code> permissions.
  ///
  /// Parameter [threshold] :
  /// The value against which the specified statistic is compared.
  ///
  /// This parameter is required for alarms based on static thresholds, but
  /// should not be used for alarms based on anomaly detection models.
  ///
  /// Parameter [thresholdMetricId] :
  /// If this is an alarm based on an anomaly detection model, make this value
  /// match the ID of the <code>ANOMALY_DETECTION_BAND</code> function.
  ///
  /// For an example of how to use this parameter, see the <b>Anomaly Detection
  /// Model Alarm</b> example on this page.
  ///
  /// If your alarm uses this parameter, it cannot have Auto Scaling actions.
  ///
  /// Parameter [treatMissingData] :
  /// Sets how this alarm is to handle missing data points. If
  /// <code>TreatMissingData</code> is omitted, the default behavior of
  /// <code>missing</code> is used. For more information, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/AlarmThatSendsEmail.html#alarms-and-missing-data">Configuring
  /// How CloudWatch Alarms Treats Missing Data</a>.
  ///
  /// Valid Values: <code>breaching | notBreaching | ignore | missing</code>
  /// <note>
  /// Alarms that evaluate metrics in the <code>AWS/DynamoDB</code> namespace
  /// always <code>ignore</code> missing data even if you choose a different
  /// option for <code>TreatMissingData</code>. When an
  /// <code>AWS/DynamoDB</code> metric has missing data, alarms that evaluate
  /// that metric remain in their current state.
  /// </note> <note>
  /// This parameter is not applicable to PromQL alarms.
  /// </note>
  ///
  /// Parameter [unit] :
  /// The unit of measure for the statistic. For example, the units for the
  /// Amazon EC2 NetworkIn metric are Bytes because NetworkIn tracks the number
  /// of bytes that an instance receives on all network interfaces. You can also
  /// specify a unit when you create a custom metric. Units help provide
  /// conceptual meaning to your data. Metric data points that specify a unit of
  /// measure, such as Percent, are aggregated separately. If you are creating
  /// an alarm based on a metric math expression, you can specify the unit for
  /// each metric (if needed) within the objects in the <code>Metrics</code>
  /// array.
  ///
  /// If you don't specify <code>Unit</code>, CloudWatch retrieves all unit
  /// types that have been published for the metric and attempts to evaluate the
  /// alarm. Usually, metrics are published with only one unit, so the alarm
  /// works as intended.
  ///
  /// However, if the metric is published with multiple types of units and you
  /// don't specify a unit, the alarm's behavior is not defined and it behaves
  /// unpredictably.
  ///
  /// We recommend omitting <code>Unit</code> so that you don't inadvertently
  /// specify an incorrect unit that is not published for this metric. Doing so
  /// causes the alarm to be stuck in the <code>INSUFFICIENT DATA</code> state.
  Future<void> putMetricAlarm({
    required String alarmName,
    bool? actionsEnabled,
    List<String>? alarmActions,
    String? alarmDescription,
    ComparisonOperator? comparisonOperator,
    int? datapointsToAlarm,
    List<Dimension>? dimensions,
    String? evaluateLowSampleCountPercentile,
    EvaluationCriteria? evaluationCriteria,
    int? evaluationInterval,
    int? evaluationPeriods,
    EvaluationWindow? evaluationWindow,
    String? extendedStatistic,
    List<String>? insufficientDataActions,
    String? metricName,
    List<MetricDataQuery>? metrics,
    String? namespace,
    List<String>? oKActions,
    int? period,
    Statistic? statistic,
    List<Tag>? tags,
    double? threshold,
    String? thresholdMetricId,
    String? treatMissingData,
    StandardUnit? unit,
  }) async {
    _s.validateNumRange(
      'datapointsToAlarm',
      datapointsToAlarm,
      1,
      1152921504606846976,
    );
    _s.validateNumRange(
      'evaluationInterval',
      evaluationInterval,
      10,
      3600,
    );
    _s.validateNumRange(
      'evaluationPeriods',
      evaluationPeriods,
      1,
      1152921504606846976,
    );
    _s.validateNumRange(
      'period',
      period,
      1,
      1152921504606846976,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.PutMetricAlarm'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AlarmName': alarmName,
        if (actionsEnabled != null) 'ActionsEnabled': actionsEnabled,
        if (alarmActions != null) 'AlarmActions': alarmActions,
        if (alarmDescription != null) 'AlarmDescription': alarmDescription,
        if (comparisonOperator != null)
          'ComparisonOperator': comparisonOperator.value,
        if (datapointsToAlarm != null) 'DatapointsToAlarm': datapointsToAlarm,
        if (dimensions != null) 'Dimensions': dimensions,
        if (evaluateLowSampleCountPercentile != null)
          'EvaluateLowSampleCountPercentile': evaluateLowSampleCountPercentile,
        if (evaluationCriteria != null)
          'EvaluationCriteria': evaluationCriteria,
        if (evaluationInterval != null)
          'EvaluationInterval': evaluationInterval,
        if (evaluationPeriods != null) 'EvaluationPeriods': evaluationPeriods,
        if (evaluationWindow != null) 'EvaluationWindow': evaluationWindow,
        if (extendedStatistic != null) 'ExtendedStatistic': extendedStatistic,
        if (insufficientDataActions != null)
          'InsufficientDataActions': insufficientDataActions,
        if (metricName != null) 'MetricName': metricName,
        if (metrics != null) 'Metrics': metrics,
        if (namespace != null) 'Namespace': namespace,
        if (oKActions != null) 'OKActions': oKActions,
        if (period != null) 'Period': period,
        if (statistic != null) 'Statistic': statistic.value,
        if (tags != null) 'Tags': tags,
        if (threshold != null) 'Threshold': _s.encodeJsonDouble(threshold),
        if (thresholdMetricId != null) 'ThresholdMetricId': thresholdMetricId,
        if (treatMissingData != null) 'TreatMissingData': treatMissingData,
        if (unit != null) 'Unit': unit.value,
      },
    );
  }

  /// Publishes metric data to Amazon CloudWatch. CloudWatch associates the data
  /// with the specified metric. If the specified metric does not exist,
  /// CloudWatch creates the metric. When CloudWatch creates a metric, it can
  /// take up to fifteen minutes for the metric to appear in calls to <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_ListMetrics.html">ListMetrics</a>.
  ///
  /// You can publish metrics with associated entity data (so that related
  /// telemetry can be found and viewed together), or publish metric data by
  /// itself. To send entity data with your metrics, use the
  /// <code>EntityMetricData</code> parameter. To send metrics without entity
  /// data, use the <code>MetricData</code> parameter. The
  /// <code>EntityMetricData</code> structure includes <code>MetricData</code>
  /// structures for the metric data.
  ///
  /// You can publish either individual values in the <code>Value</code> field,
  /// or arrays of values and the number of times each value occurred during the
  /// period by using the <code>Values</code> and <code>Counts</code> fields in
  /// the <code>MetricData</code> structure. Using the <code>Values</code> and
  /// <code>Counts</code> method enables you to publish up to 150 values per
  /// metric with one <code>PutMetricData</code> request, and supports
  /// retrieving percentile statistics on this data.
  ///
  /// Each <code>PutMetricData</code> request is limited to 1 MB in size for
  /// HTTP POST requests. You can send a payload compressed by gzip. Each
  /// request is also limited to no more than 1000 different metrics (across
  /// both the <code>MetricData</code> and <code>EntityMetricData</code>
  /// properties).
  ///
  /// Although the <code>Value</code> parameter accepts numbers of type
  /// <code>Double</code>, CloudWatch rejects values that are either too small
  /// or too large. Values must be in the range of -2^360 to 2^360. In addition,
  /// special values (for example, NaN, +Infinity, -Infinity) are not supported.
  ///
  /// You can use up to 30 dimensions per metric to further clarify what data
  /// the metric collects. Each dimension consists of a Name and Value pair. For
  /// more information about specifying dimensions, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/publishingMetrics.html">Publishing
  /// Metrics</a> in the <i>Amazon CloudWatch User Guide</i>.
  ///
  /// You specify the time stamp to be associated with each data point. You can
  /// specify time stamps that are as much as two weeks before the current date,
  /// and as much as 2 hours after the current day and time.
  ///
  /// Data points with time stamps from 24 hours ago or longer can take at least
  /// 48 hours to become available for <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetMetricData.html">GetMetricData</a>
  /// or <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetMetricStatistics.html">GetMetricStatistics</a>
  /// from the time they are submitted. Data points with time stamps between 3
  /// and 24 hours ago can take as much as 2 hours to become available for <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetMetricData.html">GetMetricData</a>
  /// or <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetMetricStatistics.html">GetMetricStatistics</a>.
  ///
  /// CloudWatch needs raw data points to calculate percentile statistics. If
  /// you publish data using a statistic set instead, you can only retrieve
  /// percentile statistics for this data if one of the following conditions is
  /// true:
  ///
  /// <ul>
  /// <li>
  /// The <code>SampleCount</code> value of the statistic set is 1 and
  /// <code>Min</code>, <code>Max</code>, and <code>Sum</code> are all equal.
  /// </li>
  /// <li>
  /// The <code>Min</code> and <code>Max</code> are equal, and <code>Sum</code>
  /// is equal to <code>Min</code> multiplied by <code>SampleCount</code>.
  /// </li>
  /// </ul>
  ///
  /// May throw [InternalServiceFault].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [InvalidParameterValueException].
  /// May throw [MissingRequiredParameterException].
  ///
  /// Parameter [namespace] :
  /// The namespace for the metric data. You can use ASCII characters for the
  /// namespace, except for control characters which are not supported.
  ///
  /// To avoid conflicts with Amazon Web Services service namespaces, you should
  /// not specify a namespace that begins with <code>AWS/</code>
  ///
  /// Parameter [entityMetricData] :
  /// Data for metrics that contain associated entity information. You can
  /// include up to two <code>EntityMetricData</code> objects, each of which can
  /// contain a single <code>Entity</code> and associated metrics.
  ///
  /// The limit of metrics allowed, 1000, is the sum of both
  /// <code>EntityMetricData</code> and <code>MetricData</code> metrics.
  ///
  /// Parameter [metricData] :
  /// The data for the metrics. Use this parameter if your metrics do not
  /// contain associated entities. The array can include no more than 1000
  /// metrics per call.
  ///
  /// The limit of metrics allowed, 1000, is the sum of both
  /// <code>EntityMetricData</code> and <code>MetricData</code> metrics.
  ///
  /// Parameter [strictEntityValidation] :
  /// Whether to accept valid metric data when an invalid entity is sent.
  ///
  /// <ul>
  /// <li>
  /// When set to <code>true</code>: Any validation error (for entity or metric
  /// data) will fail the entire request, and no data will be ingested. The
  /// failed operation will return a 400 result with the error.
  /// </li>
  /// <li>
  /// When set to <code>false</code>: Validation errors in the entity will not
  /// associate the metric with the entity, but the metric data will still be
  /// accepted and ingested. Validation errors in the metric data will fail the
  /// entire request, and no data will be ingested.
  ///
  /// In the case of an invalid entity, the operation will return a
  /// <code>200</code> status, but an additional response header will contain
  /// information about the validation errors. The new header,
  /// <code>X-Amzn-Failure-Message</code> is an enumeration of the following
  /// values:
  ///
  /// <ul>
  /// <li>
  /// <code>InvalidEntity</code> - The provided entity is invalid.
  /// </li>
  /// <li>
  /// <code>InvalidKeyAttributes</code> - The provided
  /// <code>KeyAttributes</code> of an entity is invalid.
  /// </li>
  /// <li>
  /// <code>InvalidAttributes</code> - The provided <code>Attributes</code> of
  /// an entity is invalid.
  /// </li>
  /// <li>
  /// <code>InvalidTypeValue</code> - The provided <code>Type</code> in the
  /// <code>KeyAttributes</code> of an entity is invalid.
  /// </li>
  /// <li>
  /// <code>EntitySizeTooLarge</code> - The number of
  /// <code>EntityMetricData</code> objects allowed is 2.
  /// </li>
  /// <li>
  /// <code>MissingRequiredFields</code> - There are missing required fields in
  /// the <code>KeyAttributes</code> for the provided <code>Type</code>.
  /// </li>
  /// </ul>
  /// For details of the requirements for specifying an entity, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/adding-your-own-related-telemetry.html">How
  /// to add related information to telemetry</a> in the <i>CloudWatch User
  /// Guide</i>.
  /// </li>
  /// </ul>
  /// This parameter is <i>required</i> when <code>EntityMetricData</code> is
  /// included.
  Future<void> putMetricData({
    required String namespace,
    List<EntityMetricData>? entityMetricData,
    List<MetricDatum>? metricData,
    bool? strictEntityValidation,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.PutMetricData'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Namespace': namespace,
        if (entityMetricData != null) 'EntityMetricData': entityMetricData,
        if (metricData != null) 'MetricData': metricData,
        if (strictEntityValidation != null)
          'StrictEntityValidation': strictEntityValidation,
      },
    );
  }

  /// Creates or updates a metric stream. Metric streams can automatically
  /// stream CloudWatch metrics to Amazon Web Services destinations, including
  /// Amazon S3, and to many third-party solutions.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Metric-Streams.html">
  /// Using Metric Streams</a>.
  ///
  /// To create a metric stream, you must be signed in to an account that has
  /// the <code>iam:PassRole</code> permission and either the
  /// <code>CloudWatchFullAccess</code> policy or the
  /// <code>cloudwatch:PutMetricStream</code> permission.
  ///
  /// When you create or update a metric stream, you choose one of the
  /// following:
  ///
  /// <ul>
  /// <li>
  /// Stream metrics from all metric namespaces in the account.
  /// </li>
  /// <li>
  /// Stream metrics from all metric namespaces in the account, except for the
  /// namespaces that you list in <code>ExcludeFilters</code>.
  /// </li>
  /// <li>
  /// Stream metrics from only the metric namespaces that you list in
  /// <code>IncludeFilters</code>.
  /// </li>
  /// </ul>
  /// By default, a metric stream always sends the <code>MAX</code>,
  /// <code>MIN</code>, <code>SUM</code>, and <code>SAMPLECOUNT</code>
  /// statistics for each metric that is streamed. You can use the
  /// <code>StatisticsConfigurations</code> parameter to have the metric stream
  /// send additional statistics in the stream. Streaming additional statistics
  /// incurs additional costs. For more information, see <a
  /// href="https://aws.amazon.com/cloudwatch/pricing/">Amazon CloudWatch
  /// Pricing</a>.
  ///
  /// When you use <code>PutMetricStream</code> to create a new metric stream,
  /// the stream is created in the <code>running</code> state. If you use it to
  /// update an existing stream, the state of the stream is not changed.
  ///
  /// If you are using CloudWatch cross-account observability and you create a
  /// metric stream in a monitoring account, you can choose whether to include
  /// metrics from source accounts in the stream. For more information, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Unified-Cross-Account.html">CloudWatch
  /// cross-account observability</a>.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [InternalServiceFault].
  /// May throw [InvalidParameterCombinationException].
  /// May throw [InvalidParameterValueException].
  /// May throw [MissingRequiredParameterException].
  ///
  /// Parameter [firehoseArn] :
  /// The ARN of the Amazon Kinesis Data Firehose delivery stream to use for
  /// this metric stream. This Amazon Kinesis Data Firehose delivery stream must
  /// already exist and must be in the same account as the metric stream.
  ///
  /// Parameter [name] :
  /// If you are creating a new metric stream, this is the name for the new
  /// stream. The name must be different than the names of other metric streams
  /// in this account and Region.
  ///
  /// If you are updating a metric stream, specify the name of that stream here.
  ///
  /// Valid characters are A-Z, a-z, 0-9, "-" and "_".
  ///
  /// Parameter [outputFormat] :
  /// The output format for the stream. Valid values are <code>json</code>,
  /// <code>opentelemetry1.0</code>, and <code>opentelemetry0.7</code>. For more
  /// information about metric stream output formats, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-metric-streams-formats.html">
  /// Metric streams output formats</a>.
  ///
  /// Parameter [roleArn] :
  /// The ARN of an IAM role that this metric stream will use to access Amazon
  /// Kinesis Data Firehose resources. This IAM role must already exist and must
  /// be in the same account as the metric stream. This IAM role must include
  /// the following permissions:
  ///
  /// <ul>
  /// <li>
  /// firehose:PutRecord
  /// </li>
  /// <li>
  /// firehose:PutRecordBatch
  /// </li>
  /// </ul>
  ///
  /// Parameter [excludeFilters] :
  /// If you specify this parameter, the stream sends metrics from all metric
  /// namespaces except for the namespaces that you specify here.
  ///
  /// You cannot include <code>ExcludeFilters</code> and
  /// <code>IncludeFilters</code> in the same operation.
  ///
  /// Parameter [includeFilters] :
  /// If you specify this parameter, the stream sends only the metrics from the
  /// metric namespaces that you specify here.
  ///
  /// You cannot include <code>IncludeFilters</code> and
  /// <code>ExcludeFilters</code> in the same operation.
  ///
  /// Parameter [includeLinkedAccountsMetrics] :
  /// If you are creating a metric stream in a monitoring account, specify
  /// <code>true</code> to include metrics from source accounts in the metric
  /// stream.
  ///
  /// Parameter [statisticsConfigurations] :
  /// By default, a metric stream always sends the <code>MAX</code>,
  /// <code>MIN</code>, <code>SUM</code>, and <code>SAMPLECOUNT</code>
  /// statistics for each metric that is streamed. You can use this parameter to
  /// have the metric stream also send additional statistics in the stream. This
  /// array can have up to 100 members.
  ///
  /// For each entry in this array, you specify one or more metrics and the list
  /// of additional statistics to stream for those metrics. The additional
  /// statistics that you can stream depend on the stream's
  /// <code>OutputFormat</code>. If the <code>OutputFormat</code> is
  /// <code>json</code>, you can stream any additional statistic that is
  /// supported by CloudWatch, listed in <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Statistics-definitions.html.html">
  /// CloudWatch statistics definitions</a>. If the <code>OutputFormat</code> is
  /// <code>opentelemetry1.0</code> or <code>opentelemetry0.7</code>, you can
  /// stream percentile statistics such as p95, p99.9, and so on.
  ///
  /// Parameter [tags] :
  /// A list of key-value pairs to associate with the metric stream. You can
  /// associate as many as 50 tags with a metric stream.
  ///
  /// Tags can help you organize and categorize your resources. You can also use
  /// them to scope user permissions by granting a user permission to access or
  /// change only resources with certain tag values.
  ///
  /// You can use this parameter only when you are creating a new metric stream.
  /// If you are using this operation to update an existing metric stream, any
  /// tags you specify in this parameter are ignored. To change the tags of an
  /// existing metric stream, use <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_TagResource.html">TagResource</a>
  /// or <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_UntagResource.html">UntagResource</a>.
  Future<PutMetricStreamOutput> putMetricStream({
    required String firehoseArn,
    required String name,
    required MetricStreamOutputFormat outputFormat,
    required String roleArn,
    List<MetricStreamFilter>? excludeFilters,
    List<MetricStreamFilter>? includeFilters,
    bool? includeLinkedAccountsMetrics,
    List<MetricStreamStatisticsConfiguration>? statisticsConfigurations,
    List<Tag>? tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.PutMetricStream'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'FirehoseArn': firehoseArn,
        'Name': name,
        'OutputFormat': outputFormat.value,
        'RoleArn': roleArn,
        if (excludeFilters != null) 'ExcludeFilters': excludeFilters,
        if (includeFilters != null) 'IncludeFilters': includeFilters,
        if (includeLinkedAccountsMetrics != null)
          'IncludeLinkedAccountsMetrics': includeLinkedAccountsMetrics,
        if (statisticsConfigurations != null)
          'StatisticsConfigurations': statisticsConfigurations,
        if (tags != null) 'Tags': tags,
      },
    );

    return PutMetricStreamOutput.fromJson(jsonResponse.body);
  }

  /// Temporarily sets the state of an alarm for testing purposes. When the
  /// updated state differs from the previous value, the action configured for
  /// the appropriate state is invoked. For example, if your alarm is configured
  /// to send an Amazon SNS message when an alarm is triggered, temporarily
  /// changing the alarm state to <code>ALARM</code> sends an SNS message.
  ///
  /// Metric alarms returns to their actual state quickly, often within seconds.
  /// Because the metric alarm state change happens quickly, it is typically
  /// only visible in the alarm's <b>History</b> tab in the Amazon CloudWatch
  /// console or through <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_DescribeAlarmHistory.html">DescribeAlarmHistory</a>.
  ///
  /// If you use <code>SetAlarmState</code> on a composite alarm, the composite
  /// alarm is not guaranteed to return to its actual state. It returns to its
  /// actual state only once any of its children alarms change state. It is also
  /// reevaluated if you update its configuration.
  ///
  /// If an alarm triggers EC2 Auto Scaling policies or application Auto Scaling
  /// policies, you must include information in the <code>StateReasonData</code>
  /// parameter to enable the policy to take the correct action.
  ///
  /// May throw [InvalidFormatFault].
  /// May throw [ResourceNotFound].
  ///
  /// Parameter [alarmName] :
  /// The name of the alarm.
  ///
  /// Parameter [stateReason] :
  /// The reason that this alarm is set to this specific state, in text format.
  ///
  /// Parameter [stateValue] :
  /// The value of the state.
  ///
  /// Parameter [stateReasonData] :
  /// The reason that this alarm is set to this specific state, in JSON format.
  ///
  /// For SNS or EC2 alarm actions, this is just informational. But for EC2 Auto
  /// Scaling or application Auto Scaling alarm actions, the Auto Scaling policy
  /// uses the information in this field to take the correct action.
  Future<void> setAlarmState({
    required String alarmName,
    required String stateReason,
    required StateValue stateValue,
    String? stateReasonData,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.SetAlarmState'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'AlarmName': alarmName,
        'StateReason': stateReason,
        'StateValue': stateValue.value,
        if (stateReasonData != null) 'StateReasonData': stateReasonData,
      },
    );
  }

  /// Starts the streaming of metrics for one or more of your metric streams.
  ///
  /// May throw [InternalServiceFault].
  /// May throw [InvalidParameterValueException].
  /// May throw [MissingRequiredParameterException].
  ///
  /// Parameter [names] :
  /// The array of the names of metric streams to start streaming.
  ///
  /// This is an "all or nothing" operation. If you do not have permission to
  /// access all of the metric streams that you list here, then none of the
  /// streams that you list in the operation will start streaming.
  Future<void> startMetricStreams({
    required List<String> names,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.StartMetricStreams'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Names': names,
      },
    );
  }

  /// Enables enrichment and PromQL access for CloudWatch vended metrics for <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/UsingResourceTagsForTelemetry.html">supported
  /// Amazon Web Services resources</a> in the account. Once enabled, metrics
  /// that contain a resource identifier dimension (for example, EC2
  /// <code>CPUUtilization</code> with an <code>InstanceId</code> dimension) are
  /// enriched with resource ARN and resource tag labels and become queryable
  /// using PromQL.
  ///
  /// Before calling this operation, you must enable resource tags on telemetry
  /// for your account. For more information, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/EnableResourceTagsOnTelemetry.html">Enable
  /// resource tags on telemetry</a>.
  Future<void> startOTelEnrichment() async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.StartOTelEnrichment'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
    );
  }

  /// Stops the streaming of metrics for one or more of your metric streams.
  ///
  /// May throw [InternalServiceFault].
  /// May throw [InvalidParameterValueException].
  /// May throw [MissingRequiredParameterException].
  ///
  /// Parameter [names] :
  /// The array of the names of metric streams to stop streaming.
  ///
  /// This is an "all or nothing" operation. If you do not have permission to
  /// access all of the metric streams that you list here, then none of the
  /// streams that you list in the operation will stop streaming.
  Future<void> stopMetricStreams({
    required List<String> names,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.StopMetricStreams'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'Names': names,
      },
    );
  }

  /// Disables enrichment and PromQL access for CloudWatch vended metrics for <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/UsingResourceTagsForTelemetry.html">supported
  /// Amazon Web Services resources</a> in the account. After disabling, these
  /// metrics are no longer enriched with resource ARN and resource tag labels,
  /// and cannot be queried using PromQL.
  Future<void> stopOTelEnrichment() async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.StopOTelEnrichment'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
    );
  }

  /// Assigns one or more tags (key-value pairs) to the specified CloudWatch
  /// resource. Currently, the only CloudWatch resources that can be tagged are
  /// alarms, dashboards, metric streams and Contributor Insights rules.
  ///
  /// Tags can help you organize and categorize your resources. You can also use
  /// them to scope user permissions by granting a user permission to access or
  /// change only resources with certain tag values.
  ///
  /// Tags don't have any semantic meaning to Amazon Web Services and are
  /// interpreted strictly as strings of characters.
  ///
  /// You can use the <code>TagResource</code> action with an alarm that already
  /// has tags. If you specify a new tag key for the alarm, this tag is appended
  /// to the list of tags associated with the alarm. If you specify a tag key
  /// that is already associated with the alarm, the new tag value that you
  /// specify replaces the previous value for that tag.
  ///
  /// You can associate as many as 50 tags with a CloudWatch resource.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [ConflictException].
  /// May throw [InternalServiceFault].
  /// May throw [InvalidParameterValueException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [resourceARN] :
  /// The ARN of the CloudWatch resource that you're adding tags to.
  ///
  /// The ARN format of an alarm is
  /// <code>arn:aws:cloudwatch:<i>Region</i>:<i>account-id</i>:alarm:<i>alarm-name</i>
  /// </code>
  ///
  /// The ARN format of a Contributor Insights rule is
  /// <code>arn:aws:cloudwatch:<i>Region</i>:<i>account-id</i>:insight-rule/<i>insight-rule-name</i>
  /// </code>
  ///
  /// The ARN format of a dashboard is
  /// <code>arn:aws:cloudwatch::<i>account-id</i>:dashboard/<i>dashboard-name</i>
  /// </code>
  ///
  /// The ARN format of a metric stream is
  /// <code>arn:aws:cloudwatch:<i>Region</i>:<i>account-id</i>:metric-stream/<i>metric-stream-name</i>
  /// </code>
  ///
  /// For more information about ARN format, see <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/list_amazoncloudwatch.html#amazoncloudwatch-resources-for-iam-policies">
  /// Resource Types Defined by Amazon CloudWatch</a> in the <i>Amazon Web
  /// Services General Reference</i>.
  ///
  /// Parameter [tags] :
  /// The list of key-value pairs to associate with the alarm.
  Future<void> tagResource({
    required String resourceARN,
    required List<Tag> tags,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.TagResource'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceARN': resourceARN,
        'Tags': tags,
      },
    );
  }

  /// Removes one or more tags from the specified resource. Currently, alarms,
  /// dashboards, metric streams and Contributor Insights rules support tagging.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [ConflictException].
  /// May throw [InternalServiceFault].
  /// May throw [InvalidParameterValueException].
  /// May throw [ResourceNotFoundException].
  ///
  /// Parameter [resourceARN] :
  /// The ARN of the CloudWatch resource that you're removing tags from.
  ///
  /// The ARN format of an alarm is
  /// <code>arn:aws:cloudwatch:<i>Region</i>:<i>account-id</i>:alarm:<i>alarm-name</i>
  /// </code>
  ///
  /// The ARN format of a Contributor Insights rule is
  /// <code>arn:aws:cloudwatch:<i>Region</i>:<i>account-id</i>:insight-rule/<i>insight-rule-name</i>
  /// </code>
  ///
  /// The ARN format of a dashboard is
  /// <code>arn:aws:cloudwatch::<i>account-id</i>:dashboard/<i>dashboard-name</i>
  /// </code>
  ///
  /// The ARN format of a metric stream is
  /// <code>arn:aws:cloudwatch:<i>Region</i>:<i>account-id</i>:metric-stream/<i>metric-stream-name</i>
  /// </code>
  ///
  /// For more information about ARN format, see <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/list_amazoncloudwatch.html#amazoncloudwatch-resources-for-iam-policies">
  /// Resource Types Defined by Amazon CloudWatch</a> in the <i>Amazon Web
  /// Services General Reference</i>.
  ///
  /// Parameter [tagKeys] :
  /// The list of tag keys to remove from the resource.
  Future<void> untagResource({
    required String resourceARN,
    required List<String> tagKeys,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'GraniteServiceVersion20100801.UntagResource'
    };
    await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ResourceARN': resourceARN,
        'TagKeys': tagKeys,
      },
    );
  }
}

/// @nodoc
class AssociateDatasetKmsKeyOutput {
  AssociateDatasetKmsKeyOutput();

  factory AssociateDatasetKmsKeyOutput.fromJson(Map<String, dynamic> _) {
    return AssociateDatasetKmsKeyOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteAnomalyDetectorOutput {
  DeleteAnomalyDetectorOutput();

  factory DeleteAnomalyDetectorOutput.fromJson(Map<String, dynamic> _) {
    return DeleteAnomalyDetectorOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteDashboardsOutput {
  DeleteDashboardsOutput();

  factory DeleteDashboardsOutput.fromJson(Map<String, dynamic> _) {
    return DeleteDashboardsOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteInsightRulesOutput {
  /// An array listing the rules that could not be deleted. You cannot delete
  /// built-in rules.
  final List<PartialFailure>? failures;

  DeleteInsightRulesOutput({
    this.failures,
  });

  factory DeleteInsightRulesOutput.fromJson(Map<String, dynamic> json) {
    return DeleteInsightRulesOutput(
      failures: (json['Failures'] as List?)
          ?.nonNulls
          .map((e) => PartialFailure.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final failures = this.failures;
    return {
      if (failures != null) 'Failures': failures,
    };
  }
}

/// @nodoc
class DeleteMetricStreamOutput {
  DeleteMetricStreamOutput();

  factory DeleteMetricStreamOutput.fromJson(Map<String, dynamic> _) {
    return DeleteMetricStreamOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DescribeAlarmContributorsOutput {
  /// A list of alarm contributors that provide details about the individual time
  /// series contributing to the alarm's state.
  final List<AlarmContributor> alarmContributors;

  /// The token that marks the start of the next batch of returned results.
  final String? nextToken;

  DescribeAlarmContributorsOutput({
    required this.alarmContributors,
    this.nextToken,
  });

  factory DescribeAlarmContributorsOutput.fromJson(Map<String, dynamic> json) {
    return DescribeAlarmContributorsOutput(
      alarmContributors: ((json['AlarmContributors'] as List?) ?? const [])
          .nonNulls
          .map((e) => AlarmContributor.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final alarmContributors = this.alarmContributors;
    final nextToken = this.nextToken;
    return {
      'AlarmContributors': alarmContributors,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeAlarmHistoryOutput {
  /// The alarm histories, in JSON format.
  final List<AlarmHistoryItem>? alarmHistoryItems;

  /// The token that marks the start of the next batch of returned results.
  final String? nextToken;

  DescribeAlarmHistoryOutput({
    this.alarmHistoryItems,
    this.nextToken,
  });

  factory DescribeAlarmHistoryOutput.fromJson(Map<String, dynamic> json) {
    return DescribeAlarmHistoryOutput(
      alarmHistoryItems: (json['AlarmHistoryItems'] as List?)
          ?.nonNulls
          .map((e) => AlarmHistoryItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final alarmHistoryItems = this.alarmHistoryItems;
    final nextToken = this.nextToken;
    return {
      if (alarmHistoryItems != null) 'AlarmHistoryItems': alarmHistoryItems,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeAlarmsOutput {
  /// The information about any composite alarms returned by the operation.
  final List<CompositeAlarm>? compositeAlarms;

  /// The information about any log alarms returned by the operation.
  final List<LogAlarm>? logAlarms;

  /// The information about any metric alarms returned by the operation.
  final List<MetricAlarm>? metricAlarms;

  /// The token that marks the start of the next batch of returned results.
  final String? nextToken;

  DescribeAlarmsOutput({
    this.compositeAlarms,
    this.logAlarms,
    this.metricAlarms,
    this.nextToken,
  });

  factory DescribeAlarmsOutput.fromJson(Map<String, dynamic> json) {
    return DescribeAlarmsOutput(
      compositeAlarms: (json['CompositeAlarms'] as List?)
          ?.nonNulls
          .map((e) => CompositeAlarm.fromJson(e as Map<String, dynamic>))
          .toList(),
      logAlarms: (json['LogAlarms'] as List?)
          ?.nonNulls
          .map((e) => LogAlarm.fromJson(e as Map<String, dynamic>))
          .toList(),
      metricAlarms: (json['MetricAlarms'] as List?)
          ?.nonNulls
          .map((e) => MetricAlarm.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final compositeAlarms = this.compositeAlarms;
    final logAlarms = this.logAlarms;
    final metricAlarms = this.metricAlarms;
    final nextToken = this.nextToken;
    return {
      if (compositeAlarms != null) 'CompositeAlarms': compositeAlarms,
      if (logAlarms != null) 'LogAlarms': logAlarms,
      if (metricAlarms != null) 'MetricAlarms': metricAlarms,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeAlarmsForMetricOutput {
  /// The information for each alarm with the specified metric.
  final List<MetricAlarm>? metricAlarms;

  DescribeAlarmsForMetricOutput({
    this.metricAlarms,
  });

  factory DescribeAlarmsForMetricOutput.fromJson(Map<String, dynamic> json) {
    return DescribeAlarmsForMetricOutput(
      metricAlarms: (json['MetricAlarms'] as List?)
          ?.nonNulls
          .map((e) => MetricAlarm.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final metricAlarms = this.metricAlarms;
    return {
      if (metricAlarms != null) 'MetricAlarms': metricAlarms,
    };
  }
}

/// @nodoc
class DescribeAnomalyDetectorsOutput {
  /// The list of anomaly detection models returned by the operation.
  final List<AnomalyDetector>? anomalyDetectors;

  /// A token that you can use in a subsequent operation to retrieve the next set
  /// of results.
  final String? nextToken;

  DescribeAnomalyDetectorsOutput({
    this.anomalyDetectors,
    this.nextToken,
  });

  factory DescribeAnomalyDetectorsOutput.fromJson(Map<String, dynamic> json) {
    return DescribeAnomalyDetectorsOutput(
      anomalyDetectors: (json['AnomalyDetectors'] as List?)
          ?.nonNulls
          .map((e) => AnomalyDetector.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final anomalyDetectors = this.anomalyDetectors;
    final nextToken = this.nextToken;
    return {
      if (anomalyDetectors != null) 'AnomalyDetectors': anomalyDetectors,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DescribeInsightRulesOutput {
  /// The rules returned by the operation.
  final List<InsightRule>? insightRules;

  /// If this parameter is present, it is a token that marks the start of the next
  /// batch of returned results.
  final String? nextToken;

  DescribeInsightRulesOutput({
    this.insightRules,
    this.nextToken,
  });

  factory DescribeInsightRulesOutput.fromJson(Map<String, dynamic> json) {
    return DescribeInsightRulesOutput(
      insightRules: (json['InsightRules'] as List?)
          ?.nonNulls
          .map((e) => InsightRule.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final insightRules = this.insightRules;
    final nextToken = this.nextToken;
    return {
      if (insightRules != null) 'InsightRules': insightRules,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class DisableInsightRulesOutput {
  /// An array listing the rules that could not be disabled. You cannot disable
  /// built-in rules.
  final List<PartialFailure>? failures;

  DisableInsightRulesOutput({
    this.failures,
  });

  factory DisableInsightRulesOutput.fromJson(Map<String, dynamic> json) {
    return DisableInsightRulesOutput(
      failures: (json['Failures'] as List?)
          ?.nonNulls
          .map((e) => PartialFailure.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final failures = this.failures;
    return {
      if (failures != null) 'Failures': failures,
    };
  }
}

/// @nodoc
class DisassociateDatasetKmsKeyOutput {
  DisassociateDatasetKmsKeyOutput();

  factory DisassociateDatasetKmsKeyOutput.fromJson(Map<String, dynamic> _) {
    return DisassociateDatasetKmsKeyOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class EnableInsightRulesOutput {
  /// An array listing the rules that could not be enabled. You cannot disable or
  /// enable built-in rules.
  final List<PartialFailure>? failures;

  EnableInsightRulesOutput({
    this.failures,
  });

  factory EnableInsightRulesOutput.fromJson(Map<String, dynamic> json) {
    return EnableInsightRulesOutput(
      failures: (json['Failures'] as List?)
          ?.nonNulls
          .map((e) => PartialFailure.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final failures = this.failures;
    return {
      if (failures != null) 'Failures': failures,
    };
  }
}

/// @nodoc
class GetAlarmMuteRuleOutput {
  /// The Amazon Resource Name (ARN) of the alarm mute rule.
  final String? alarmMuteRuleArn;

  /// The description of the alarm mute rule.
  final String? description;

  /// The date and time when the mute rule expires and is no longer evaluated.
  final DateTime? expireDate;

  /// The date and time when the mute rule was last updated.
  final DateTime? lastUpdatedTimestamp;

  /// Specifies which alarms this rule applies to.
  final MuteTargets? muteTargets;

  /// Indicates whether the mute rule is one-time or recurring. Valid values are
  /// <code>ONE_TIME</code> or <code>RECURRING</code>.
  final String? muteType;

  /// The name of the alarm mute rule.
  final String? name;

  /// The configuration that defines when and how long alarms are muted.
  final Rule? rule;

  /// The date and time when the mute rule becomes active. If not set, the rule is
  /// active immediately.
  final DateTime? startDate;

  /// The current status of the alarm mute rule. Valid values are
  /// <code>SCHEDULED</code>, <code>ACTIVE</code>, or <code>EXPIRED</code>.
  final AlarmMuteRuleStatus? status;

  GetAlarmMuteRuleOutput({
    this.alarmMuteRuleArn,
    this.description,
    this.expireDate,
    this.lastUpdatedTimestamp,
    this.muteTargets,
    this.muteType,
    this.name,
    this.rule,
    this.startDate,
    this.status,
  });

  factory GetAlarmMuteRuleOutput.fromJson(Map<String, dynamic> json) {
    return GetAlarmMuteRuleOutput(
      alarmMuteRuleArn: json['AlarmMuteRuleArn'] as String?,
      description: json['Description'] as String?,
      expireDate: timeStampFromJson(json['ExpireDate']),
      lastUpdatedTimestamp: timeStampFromJson(json['LastUpdatedTimestamp']),
      muteTargets: json['MuteTargets'] != null
          ? MuteTargets.fromJson(json['MuteTargets'] as Map<String, dynamic>)
          : null,
      muteType: json['MuteType'] as String?,
      name: json['Name'] as String?,
      rule: json['Rule'] != null
          ? Rule.fromJson(json['Rule'] as Map<String, dynamic>)
          : null,
      startDate: timeStampFromJson(json['StartDate']),
      status: (json['Status'] as String?)?.let(AlarmMuteRuleStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final alarmMuteRuleArn = this.alarmMuteRuleArn;
    final description = this.description;
    final expireDate = this.expireDate;
    final lastUpdatedTimestamp = this.lastUpdatedTimestamp;
    final muteTargets = this.muteTargets;
    final muteType = this.muteType;
    final name = this.name;
    final rule = this.rule;
    final startDate = this.startDate;
    final status = this.status;
    return {
      if (alarmMuteRuleArn != null) 'AlarmMuteRuleArn': alarmMuteRuleArn,
      if (description != null) 'Description': description,
      if (expireDate != null) 'ExpireDate': unixTimestampToJson(expireDate),
      if (lastUpdatedTimestamp != null)
        'LastUpdatedTimestamp': unixTimestampToJson(lastUpdatedTimestamp),
      if (muteTargets != null) 'MuteTargets': muteTargets,
      if (muteType != null) 'MuteType': muteType,
      if (name != null) 'Name': name,
      if (rule != null) 'Rule': rule,
      if (startDate != null) 'StartDate': unixTimestampToJson(startDate),
      if (status != null) 'Status': status.value,
    };
  }
}

/// @nodoc
class GetDashboardOutput {
  /// The Amazon Resource Name (ARN) of the dashboard.
  final String? dashboardArn;

  /// The detailed information about the dashboard, including what widgets are
  /// included and their location on the dashboard. For more information about the
  /// <code>DashboardBody</code> syntax, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Dashboard-Body-Structure.html">Dashboard
  /// Body Structure and Syntax</a>.
  final String? dashboardBody;

  /// The name of the dashboard.
  final String? dashboardName;

  GetDashboardOutput({
    this.dashboardArn,
    this.dashboardBody,
    this.dashboardName,
  });

  factory GetDashboardOutput.fromJson(Map<String, dynamic> json) {
    return GetDashboardOutput(
      dashboardArn: json['DashboardArn'] as String?,
      dashboardBody: json['DashboardBody'] as String?,
      dashboardName: json['DashboardName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dashboardArn = this.dashboardArn;
    final dashboardBody = this.dashboardBody;
    final dashboardName = this.dashboardName;
    return {
      if (dashboardArn != null) 'DashboardArn': dashboardArn,
      if (dashboardBody != null) 'DashboardBody': dashboardBody,
      if (dashboardName != null) 'DashboardName': dashboardName,
    };
  }
}

/// @nodoc
class GetDatasetOutput {
  /// Returns the Amazon Resource Name (ARN) of the dataset, in the format
  /// <code>arn:aws:cloudwatch:<i>Region</i>:<i>account-id</i>:dataset/<i>dataset-id</i>
  /// </code>.
  final String arn;

  /// Returns the identifier of the dataset.
  final String datasetId;

  /// Returns the Amazon Resource Name (ARN) of the customer managed Amazon Web
  /// Services KMS key that is currently associated with the dataset, if any. If
  /// the dataset is not associated with a customer managed KMS key, this field is
  /// not included in the response and the dataset is encrypted at rest using an
  /// Amazon Web Services owned key.
  final String? kmsKeyArn;

  GetDatasetOutput({
    required this.arn,
    required this.datasetId,
    this.kmsKeyArn,
  });

  factory GetDatasetOutput.fromJson(Map<String, dynamic> json) {
    return GetDatasetOutput(
      arn: (json['Arn'] as String?) ?? '',
      datasetId: (json['DatasetId'] as String?) ?? '',
      kmsKeyArn: json['KmsKeyArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final datasetId = this.datasetId;
    final kmsKeyArn = this.kmsKeyArn;
    return {
      'Arn': arn,
      'DatasetId': datasetId,
      if (kmsKeyArn != null) 'KmsKeyArn': kmsKeyArn,
    };
  }
}

/// @nodoc
class GetInsightRuleReportOutput {
  /// The sum of the values from all individual contributors that match the rule.
  final double? aggregateValue;

  /// Specifies whether this rule aggregates contributor data by COUNT or SUM.
  final String? aggregationStatistic;

  /// An approximate count of the unique contributors found by this rule in this
  /// time period.
  final int? approximateUniqueCount;

  /// An array of the unique contributors found by this rule in this time period.
  /// If the rule contains multiple keys, each combination of values for the keys
  /// counts as a unique contributor.
  final List<InsightRuleContributor>? contributors;

  /// An array of the strings used as the keys for this rule. The keys are the
  /// dimensions used to classify contributors. If the rule contains more than one
  /// key, then each unique combination of values for the keys is counted as a
  /// unique contributor.
  final List<String>? keyLabels;

  /// A time series of metric data points that matches the time period in the rule
  /// request.
  final List<InsightRuleMetricDatapoint>? metricDatapoints;

  GetInsightRuleReportOutput({
    this.aggregateValue,
    this.aggregationStatistic,
    this.approximateUniqueCount,
    this.contributors,
    this.keyLabels,
    this.metricDatapoints,
  });

  factory GetInsightRuleReportOutput.fromJson(Map<String, dynamic> json) {
    return GetInsightRuleReportOutput(
      aggregateValue: _s.parseJsonDouble(json['AggregateValue']),
      aggregationStatistic: json['AggregationStatistic'] as String?,
      approximateUniqueCount: json['ApproximateUniqueCount'] as int?,
      contributors: (json['Contributors'] as List?)
          ?.nonNulls
          .map(
              (e) => InsightRuleContributor.fromJson(e as Map<String, dynamic>))
          .toList(),
      keyLabels: (json['KeyLabels'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      metricDatapoints: (json['MetricDatapoints'] as List?)
          ?.nonNulls
          .map((e) =>
              InsightRuleMetricDatapoint.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final aggregateValue = this.aggregateValue;
    final aggregationStatistic = this.aggregationStatistic;
    final approximateUniqueCount = this.approximateUniqueCount;
    final contributors = this.contributors;
    final keyLabels = this.keyLabels;
    final metricDatapoints = this.metricDatapoints;
    return {
      if (aggregateValue != null)
        'AggregateValue': _s.encodeJsonDouble(aggregateValue),
      if (aggregationStatistic != null)
        'AggregationStatistic': aggregationStatistic,
      if (approximateUniqueCount != null)
        'ApproximateUniqueCount': approximateUniqueCount,
      if (contributors != null) 'Contributors': contributors,
      if (keyLabels != null) 'KeyLabels': keyLabels,
      if (metricDatapoints != null) 'MetricDatapoints': metricDatapoints,
    };
  }
}

/// @nodoc
class GetMetricDataOutput {
  /// Contains a message about this <code>GetMetricData</code> operation, if the
  /// operation results in such a message. An example of a message that might be
  /// returned is <code>Maximum number of allowed metrics exceeded</code>. If
  /// there is a message, as much of the operation as possible is still executed.
  ///
  /// A message appears here only if it is related to the global
  /// <code>GetMetricData</code> operation. Any message about a specific metric
  /// returned by the operation appears in the <code>MetricDataResult</code>
  /// object returned for that metric.
  final List<MessageData>? messages;

  /// The metrics that are returned, including the metric name, namespace, and
  /// dimensions.
  final List<MetricDataResult>? metricDataResults;

  /// A token that marks the next batch of returned results.
  final String? nextToken;

  GetMetricDataOutput({
    this.messages,
    this.metricDataResults,
    this.nextToken,
  });

  factory GetMetricDataOutput.fromJson(Map<String, dynamic> json) {
    return GetMetricDataOutput(
      messages: (json['Messages'] as List?)
          ?.nonNulls
          .map((e) => MessageData.fromJson(e as Map<String, dynamic>))
          .toList(),
      metricDataResults: (json['MetricDataResults'] as List?)
          ?.nonNulls
          .map((e) => MetricDataResult.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final messages = this.messages;
    final metricDataResults = this.metricDataResults;
    final nextToken = this.nextToken;
    return {
      if (messages != null) 'Messages': messages,
      if (metricDataResults != null) 'MetricDataResults': metricDataResults,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class GetMetricStatisticsOutput {
  /// The data points for the specified metric.
  final List<Datapoint>? datapoints;

  /// A label for the specified metric.
  final String? label;

  GetMetricStatisticsOutput({
    this.datapoints,
    this.label,
  });

  factory GetMetricStatisticsOutput.fromJson(Map<String, dynamic> json) {
    return GetMetricStatisticsOutput(
      datapoints: (json['Datapoints'] as List?)
          ?.nonNulls
          .map((e) => Datapoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      label: json['Label'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final datapoints = this.datapoints;
    final label = this.label;
    return {
      if (datapoints != null) 'Datapoints': datapoints,
      if (label != null) 'Label': label,
    };
  }
}

/// @nodoc
class GetMetricStreamOutput {
  /// The ARN of the metric stream.
  final String? arn;

  /// The date that the metric stream was created.
  final DateTime? creationDate;

  /// If this array of metric namespaces is present, then these namespaces are the
  /// only metric namespaces that are not streamed by this metric stream. In this
  /// case, all other metric namespaces in the account are streamed by this metric
  /// stream.
  final List<MetricStreamFilter>? excludeFilters;

  /// The ARN of the Amazon Kinesis Data Firehose delivery stream that is used by
  /// this metric stream.
  final String? firehoseArn;

  /// If this array of metric namespaces is present, then these namespaces are the
  /// only metric namespaces that are streamed by this metric stream.
  final List<MetricStreamFilter>? includeFilters;

  /// If this is <code>true</code> and this metric stream is in a monitoring
  /// account, then the stream includes metrics from source accounts that the
  /// monitoring account is linked to.
  final bool? includeLinkedAccountsMetrics;

  /// The date of the most recent update to the metric stream's configuration.
  final DateTime? lastUpdateDate;

  /// The name of the metric stream.
  final String? name;

  /// The output format for the stream. Valid values are <code>json</code>,
  /// <code>opentelemetry1.0</code>, and <code>opentelemetry0.7</code>. For more
  /// information about metric stream output formats, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-metric-streams-formats.html">Metric
  /// streams output formats</a>.
  final MetricStreamOutputFormat? outputFormat;

  /// The ARN of the IAM role that is used by this metric stream.
  final String? roleArn;

  /// The state of the metric stream. The possible values are <code>running</code>
  /// and <code>stopped</code>.
  final String? state;

  /// Each entry in this array displays information about one or more metrics that
  /// include additional statistics in the metric stream. For more information
  /// about the additional statistics, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Statistics-definitions.html.html">
  /// CloudWatch statistics definitions</a>.
  final List<MetricStreamStatisticsConfiguration>? statisticsConfigurations;

  GetMetricStreamOutput({
    this.arn,
    this.creationDate,
    this.excludeFilters,
    this.firehoseArn,
    this.includeFilters,
    this.includeLinkedAccountsMetrics,
    this.lastUpdateDate,
    this.name,
    this.outputFormat,
    this.roleArn,
    this.state,
    this.statisticsConfigurations,
  });

  factory GetMetricStreamOutput.fromJson(Map<String, dynamic> json) {
    return GetMetricStreamOutput(
      arn: json['Arn'] as String?,
      creationDate: timeStampFromJson(json['CreationDate']),
      excludeFilters: (json['ExcludeFilters'] as List?)
          ?.nonNulls
          .map((e) => MetricStreamFilter.fromJson(e as Map<String, dynamic>))
          .toList(),
      firehoseArn: json['FirehoseArn'] as String?,
      includeFilters: (json['IncludeFilters'] as List?)
          ?.nonNulls
          .map((e) => MetricStreamFilter.fromJson(e as Map<String, dynamic>))
          .toList(),
      includeLinkedAccountsMetrics:
          json['IncludeLinkedAccountsMetrics'] as bool?,
      lastUpdateDate: timeStampFromJson(json['LastUpdateDate']),
      name: json['Name'] as String?,
      outputFormat: (json['OutputFormat'] as String?)
          ?.let(MetricStreamOutputFormat.fromString),
      roleArn: json['RoleArn'] as String?,
      state: json['State'] as String?,
      statisticsConfigurations: (json['StatisticsConfigurations'] as List?)
          ?.nonNulls
          .map((e) => MetricStreamStatisticsConfiguration.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final creationDate = this.creationDate;
    final excludeFilters = this.excludeFilters;
    final firehoseArn = this.firehoseArn;
    final includeFilters = this.includeFilters;
    final includeLinkedAccountsMetrics = this.includeLinkedAccountsMetrics;
    final lastUpdateDate = this.lastUpdateDate;
    final name = this.name;
    final outputFormat = this.outputFormat;
    final roleArn = this.roleArn;
    final state = this.state;
    final statisticsConfigurations = this.statisticsConfigurations;
    return {
      if (arn != null) 'Arn': arn,
      if (creationDate != null)
        'CreationDate': unixTimestampToJson(creationDate),
      if (excludeFilters != null) 'ExcludeFilters': excludeFilters,
      if (firehoseArn != null) 'FirehoseArn': firehoseArn,
      if (includeFilters != null) 'IncludeFilters': includeFilters,
      if (includeLinkedAccountsMetrics != null)
        'IncludeLinkedAccountsMetrics': includeLinkedAccountsMetrics,
      if (lastUpdateDate != null)
        'LastUpdateDate': unixTimestampToJson(lastUpdateDate),
      if (name != null) 'Name': name,
      if (outputFormat != null) 'OutputFormat': outputFormat.value,
      if (roleArn != null) 'RoleArn': roleArn,
      if (state != null) 'State': state,
      if (statisticsConfigurations != null)
        'StatisticsConfigurations': statisticsConfigurations,
    };
  }
}

/// @nodoc
class GetMetricWidgetImageOutput {
  /// The image of the graph, in the output format specified. The output is
  /// base64-encoded.
  final Uint8List? metricWidgetImage;

  GetMetricWidgetImageOutput({
    this.metricWidgetImage,
  });

  factory GetMetricWidgetImageOutput.fromJson(Map<String, dynamic> json) {
    return GetMetricWidgetImageOutput(
      metricWidgetImage:
          _s.decodeNullableUint8List(json['MetricWidgetImage'] as String?),
    );
  }

  Map<String, dynamic> toJson() {
    final metricWidgetImage = this.metricWidgetImage;
    return {
      if (metricWidgetImage != null)
        'MetricWidgetImage': base64Encode(metricWidgetImage),
    };
  }
}

/// @nodoc
class GetOTelEnrichmentOutput {
  /// The status of OTel enrichment for the account. Valid values are
  /// <code>Running</code> (enrichment is enabled) and <code>Stopped</code>
  /// (enrichment is disabled).
  final OTelEnrichmentStatus status;

  GetOTelEnrichmentOutput({
    required this.status,
  });

  factory GetOTelEnrichmentOutput.fromJson(Map<String, dynamic> json) {
    return GetOTelEnrichmentOutput(
      status:
          OTelEnrichmentStatus.fromString((json['Status'] as String?) ?? ''),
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
class ListAlarmMuteRulesOutput {
  /// A list of alarm mute rule summaries.
  final List<AlarmMuteRuleSummary>? alarmMuteRuleSummaries;

  /// The token to use when requesting the next set of results. If this field is
  /// absent, there are no more results to retrieve.
  final String? nextToken;

  ListAlarmMuteRulesOutput({
    this.alarmMuteRuleSummaries,
    this.nextToken,
  });

  factory ListAlarmMuteRulesOutput.fromJson(Map<String, dynamic> json) {
    return ListAlarmMuteRulesOutput(
      alarmMuteRuleSummaries: (json['AlarmMuteRuleSummaries'] as List?)
          ?.nonNulls
          .map((e) => AlarmMuteRuleSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final alarmMuteRuleSummaries = this.alarmMuteRuleSummaries;
    final nextToken = this.nextToken;
    return {
      if (alarmMuteRuleSummaries != null)
        'AlarmMuteRuleSummaries': alarmMuteRuleSummaries,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListDashboardsOutput {
  /// The list of matching dashboards.
  final List<DashboardEntry>? dashboardEntries;

  /// The token that marks the start of the next batch of returned results.
  final String? nextToken;

  ListDashboardsOutput({
    this.dashboardEntries,
    this.nextToken,
  });

  factory ListDashboardsOutput.fromJson(Map<String, dynamic> json) {
    return ListDashboardsOutput(
      dashboardEntries: (json['DashboardEntries'] as List?)
          ?.nonNulls
          .map((e) => DashboardEntry.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dashboardEntries = this.dashboardEntries;
    final nextToken = this.nextToken;
    return {
      if (dashboardEntries != null) 'DashboardEntries': dashboardEntries,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListManagedInsightRulesOutput {
  /// The managed rules that are available for the specified Amazon Web Services
  /// resource.
  final List<ManagedRuleDescription>? managedRules;

  /// Include this value to get the next set of rules if the value was returned by
  /// the previous operation.
  final String? nextToken;

  ListManagedInsightRulesOutput({
    this.managedRules,
    this.nextToken,
  });

  factory ListManagedInsightRulesOutput.fromJson(Map<String, dynamic> json) {
    return ListManagedInsightRulesOutput(
      managedRules: (json['ManagedRules'] as List?)
          ?.nonNulls
          .map(
              (e) => ManagedRuleDescription.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final managedRules = this.managedRules;
    final nextToken = this.nextToken;
    return {
      if (managedRules != null) 'ManagedRules': managedRules,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListMetricsOutput {
  /// The metrics that match your request.
  final List<Metric>? metrics;

  /// The token that marks the start of the next batch of returned results.
  final String? nextToken;

  /// If you are using this operation in a monitoring account, this array contains
  /// the account IDs of the source accounts where the metrics in the returned
  /// data are from.
  ///
  /// This field is a 1:1 mapping between each metric that is returned and the ID
  /// of the owning account.
  final List<String>? owningAccounts;

  ListMetricsOutput({
    this.metrics,
    this.nextToken,
    this.owningAccounts,
  });

  factory ListMetricsOutput.fromJson(Map<String, dynamic> json) {
    return ListMetricsOutput(
      metrics: (json['Metrics'] as List?)
          ?.nonNulls
          .map((e) => Metric.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
      owningAccounts: (json['OwningAccounts'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final metrics = this.metrics;
    final nextToken = this.nextToken;
    final owningAccounts = this.owningAccounts;
    return {
      if (metrics != null) 'Metrics': metrics,
      if (nextToken != null) 'NextToken': nextToken,
      if (owningAccounts != null) 'OwningAccounts': owningAccounts,
    };
  }
}

/// @nodoc
class ListMetricStreamsOutput {
  /// The array of metric stream information.
  final List<MetricStreamEntry>? entries;

  /// The token that marks the start of the next batch of returned results. You
  /// can use this token in a subsequent operation to get the next batch of
  /// results.
  final String? nextToken;

  ListMetricStreamsOutput({
    this.entries,
    this.nextToken,
  });

  factory ListMetricStreamsOutput.fromJson(Map<String, dynamic> json) {
    return ListMetricStreamsOutput(
      entries: (json['Entries'] as List?)
          ?.nonNulls
          .map((e) => MetricStreamEntry.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final entries = this.entries;
    final nextToken = this.nextToken;
    return {
      if (entries != null) 'Entries': entries,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListTagsForResourceOutput {
  /// The list of tag keys and values associated with the resource you specified.
  final List<Tag>? tags;

  ListTagsForResourceOutput({
    this.tags,
  });

  factory ListTagsForResourceOutput.fromJson(Map<String, dynamic> json) {
    return ListTagsForResourceOutput(
      tags: (json['Tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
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
class PutAnomalyDetectorOutput {
  /// The unique identifier of the anomaly detector that you created or updated.
  final String? anomalyDetectorId;

  PutAnomalyDetectorOutput({
    this.anomalyDetectorId,
  });

  factory PutAnomalyDetectorOutput.fromJson(Map<String, dynamic> json) {
    return PutAnomalyDetectorOutput(
      anomalyDetectorId: json['AnomalyDetectorId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final anomalyDetectorId = this.anomalyDetectorId;
    return {
      if (anomalyDetectorId != null) 'AnomalyDetectorId': anomalyDetectorId,
    };
  }
}

/// @nodoc
class PutDashboardOutput {
  /// If the input for <code>PutDashboard</code> was correct and the dashboard was
  /// successfully created or modified, this result is empty.
  ///
  /// If this result includes only warning messages, then the input was valid
  /// enough for the dashboard to be created or modified, but some elements of the
  /// dashboard might not render.
  ///
  /// If this result includes error messages, the input was not valid and the
  /// operation failed.
  final List<DashboardValidationMessage>? dashboardValidationMessages;

  PutDashboardOutput({
    this.dashboardValidationMessages,
  });

  factory PutDashboardOutput.fromJson(Map<String, dynamic> json) {
    return PutDashboardOutput(
      dashboardValidationMessages: (json['DashboardValidationMessages']
              as List?)
          ?.nonNulls
          .map((e) =>
              DashboardValidationMessage.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final dashboardValidationMessages = this.dashboardValidationMessages;
    return {
      if (dashboardValidationMessages != null)
        'DashboardValidationMessages': dashboardValidationMessages,
    };
  }
}

/// @nodoc
class PutInsightRuleOutput {
  PutInsightRuleOutput();

  factory PutInsightRuleOutput.fromJson(Map<String, dynamic> _) {
    return PutInsightRuleOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class PutManagedInsightRulesOutput {
  /// An array that lists the rules that could not be enabled.
  final List<PartialFailure>? failures;

  PutManagedInsightRulesOutput({
    this.failures,
  });

  factory PutManagedInsightRulesOutput.fromJson(Map<String, dynamic> json) {
    return PutManagedInsightRulesOutput(
      failures: (json['Failures'] as List?)
          ?.nonNulls
          .map((e) => PartialFailure.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final failures = this.failures;
    return {
      if (failures != null) 'Failures': failures,
    };
  }
}

/// @nodoc
class PutMetricStreamOutput {
  /// The ARN of the metric stream.
  final String? arn;

  PutMetricStreamOutput({
    this.arn,
  });

  factory PutMetricStreamOutput.fromJson(Map<String, dynamic> json) {
    return PutMetricStreamOutput(
      arn: json['Arn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    return {
      if (arn != null) 'Arn': arn,
    };
  }
}

/// @nodoc
class StartMetricStreamsOutput {
  StartMetricStreamsOutput();

  factory StartMetricStreamsOutput.fromJson(Map<String, dynamic> _) {
    return StartMetricStreamsOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class StartOTelEnrichmentOutput {
  StartOTelEnrichmentOutput();

  factory StartOTelEnrichmentOutput.fromJson(Map<String, dynamic> _) {
    return StartOTelEnrichmentOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class StopMetricStreamsOutput {
  StopMetricStreamsOutput();

  factory StopMetricStreamsOutput.fromJson(Map<String, dynamic> _) {
    return StopMetricStreamsOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class StopOTelEnrichmentOutput {
  StopOTelEnrichmentOutput();

  factory StopOTelEnrichmentOutput.fromJson(Map<String, dynamic> _) {
    return StopOTelEnrichmentOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class TagResourceOutput {
  TagResourceOutput();

  factory TagResourceOutput.fromJson(Map<String, dynamic> _) {
    return TagResourceOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UntagResourceOutput {
  UntagResourceOutput();

  factory UntagResourceOutput.fromJson(Map<String, dynamic> _) {
    return UntagResourceOutput();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// A key-value pair associated with a CloudWatch resource.
///
/// @nodoc
class Tag {
  /// A string that you can use to assign a value. The combination of tag keys and
  /// values can help you organize and categorize your resources.
  final String key;

  /// The value for the specified tag key.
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

/// @nodoc
class StateValue {
  static const ok = StateValue._('OK');
  static const alarm = StateValue._('ALARM');
  static const insufficientData = StateValue._('INSUFFICIENT_DATA');

  final String value;

  const StateValue._(this.value);

  static const values = [ok, alarm, insufficientData];

  static StateValue fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => StateValue._(value));

  @override
  bool operator ==(other) => other is StateValue && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class MetricStreamOutputFormat {
  static const json = MetricStreamOutputFormat._('json');
  static const opentelemetry0_7 =
      MetricStreamOutputFormat._('opentelemetry0.7');
  static const opentelemetry1_0 =
      MetricStreamOutputFormat._('opentelemetry1.0');

  final String value;

  const MetricStreamOutputFormat._(this.value);

  static const values = [json, opentelemetry0_7, opentelemetry1_0];

  static MetricStreamOutputFormat fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => MetricStreamOutputFormat._(value));

  @override
  bool operator ==(other) =>
      other is MetricStreamOutputFormat && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// By default, a metric stream always sends the <code>MAX</code>,
/// <code>MIN</code>, <code>SUM</code>, and <code>SAMPLECOUNT</code> statistics
/// for each metric that is streamed. This structure contains information for
/// one metric that includes additional statistics in the stream. For more
/// information about statistics, see CloudWatch, listed in <a
/// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Statistics-definitions.html.html">
/// CloudWatch statistics definitions</a>.
///
/// @nodoc
class MetricStreamStatisticsConfiguration {
  /// The list of additional statistics that are to be streamed for the metrics
  /// listed in the <code>IncludeMetrics</code> array in this structure. This list
  /// can include as many as 20 statistics.
  ///
  /// If the <code>OutputFormat</code> for the stream is
  /// <code>opentelemetry1.0</code> or <code>opentelemetry0.7</code>, the only
  /// valid values are <code>p<i>??</i> </code> percentile statistics such as
  /// <code>p90</code>, <code>p99</code> and so on.
  ///
  /// If the <code>OutputFormat</code> for the stream is <code>json</code>, the
  /// valid values include the abbreviations for all of the statistics listed in
  /// <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Statistics-definitions.html.html">
  /// CloudWatch statistics definitions</a>. For example, this includes
  /// <code>tm98, </code> <code>wm90</code>, <code>PR(:300)</code>, and so on.
  final List<String> additionalStatistics;

  /// An array of metric name and namespace pairs that stream the additional
  /// statistics listed in the value of the <code>AdditionalStatistics</code>
  /// parameter. There can be as many as 100 pairs in the array.
  ///
  /// All metrics that match the combination of metric name and namespace will be
  /// streamed with the additional statistics, no matter their dimensions.
  final List<MetricStreamStatisticsMetric> includeMetrics;

  MetricStreamStatisticsConfiguration({
    required this.additionalStatistics,
    required this.includeMetrics,
  });

  factory MetricStreamStatisticsConfiguration.fromJson(
      Map<String, dynamic> json) {
    return MetricStreamStatisticsConfiguration(
      additionalStatistics:
          ((json['AdditionalStatistics'] as List?) ?? const [])
              .nonNulls
              .map((e) => e as String)
              .toList(),
      includeMetrics: ((json['IncludeMetrics'] as List?) ?? const [])
          .nonNulls
          .map((e) =>
              MetricStreamStatisticsMetric.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final additionalStatistics = this.additionalStatistics;
    final includeMetrics = this.includeMetrics;
    return {
      'AdditionalStatistics': additionalStatistics,
      'IncludeMetrics': includeMetrics,
    };
  }
}

/// This object contains the information for one metric that is to be streamed
/// with additional statistics.
///
/// @nodoc
class MetricStreamStatisticsMetric {
  /// The name of the metric.
  final String metricName;

  /// The namespace of the metric.
  final String namespace;

  MetricStreamStatisticsMetric({
    required this.metricName,
    required this.namespace,
  });

  factory MetricStreamStatisticsMetric.fromJson(Map<String, dynamic> json) {
    return MetricStreamStatisticsMetric(
      metricName: (json['MetricName'] as String?) ?? '',
      namespace: (json['Namespace'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final metricName = this.metricName;
    final namespace = this.namespace;
    return {
      'MetricName': metricName,
      'Namespace': namespace,
    };
  }
}

/// This structure contains a metric namespace and optionally, a list of metric
/// names, to either include in a metric stream or exclude from a metric stream.
///
/// A metric stream's filters can include up to 1000 total names. This limit
/// applies to the sum of namespace names and metric names in the filters. For
/// example, this could include 10 metric namespace filters with 99 metrics
/// each, or 20 namespace filters with 49 metrics specified in each filter.
///
/// @nodoc
class MetricStreamFilter {
  /// The names of the metrics to either include or exclude from the metric
  /// stream.
  ///
  /// If you omit this parameter, all metrics in the namespace are included or
  /// excluded, depending on whether this filter is specified as an exclude filter
  /// or an include filter.
  ///
  /// Each metric name can contain only ASCII printable characters (ASCII range 32
  /// through 126). Each metric name must contain at least one non-whitespace
  /// character.
  final List<String>? metricNames;

  /// The name of the metric namespace for this filter.
  ///
  /// The namespace can contain only ASCII printable characters (ASCII range 32
  /// through 126). It must contain at least one non-whitespace character.
  final String? namespace;

  MetricStreamFilter({
    this.metricNames,
    this.namespace,
  });

  factory MetricStreamFilter.fromJson(Map<String, dynamic> json) {
    return MetricStreamFilter(
      metricNames: (json['MetricNames'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      namespace: json['Namespace'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final metricNames = this.metricNames;
    final namespace = this.namespace;
    return {
      if (metricNames != null) 'MetricNames': metricNames,
      if (namespace != null) 'Namespace': namespace,
    };
  }
}

/// A set of metrics that are associated with an entity, such as a specific
/// service or resource. Contains the entity and the list of metric data
/// associated with it.
///
/// @nodoc
class EntityMetricData {
  /// The entity associated with the metrics.
  final Entity? entity;

  /// The metric data.
  final List<MetricDatum>? metricData;

  EntityMetricData({
    this.entity,
    this.metricData,
  });

  Map<String, dynamic> toJson() {
    final entity = this.entity;
    final metricData = this.metricData;
    return {
      if (entity != null) 'Entity': entity,
      if (metricData != null) 'MetricData': metricData,
    };
  }
}

/// An entity associated with metrics, to allow for finding related telemetry.
/// An entity is typically a resource or service within your system. For
/// example, metrics from an Amazon EC2 instance could be associated with that
/// instance as the entity. Similarly, metrics from a service that you own could
/// be associated with that service as the entity.
///
/// @nodoc
class Entity {
  /// Additional attributes of the entity that are not used to specify the
  /// identity of the entity. A list of key-value pairs.
  ///
  /// For details about how to use the attributes, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/adding-your-own-related-telemetry.html">How
  /// to add related information to telemetry</a> in the <i>CloudWatch User
  /// Guide</i>.
  final Map<String, String>? attributes;

  /// The attributes of the entity which identify the specific entity, as a list
  /// of key-value pairs. Entities with the same <code>KeyAttributes</code> are
  /// considered to be the same entity. For an entity to be valid, the
  /// <code>KeyAttributes</code> must exist and be formatted correctly.
  ///
  /// There are five allowed attributes (key names): <code>Type</code>,
  /// <code>ResourceType</code>, <code>Identifier</code>, <code>Name</code>, and
  /// <code>Environment</code>.
  ///
  /// For details about how to use the key attributes to specify an entity, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/adding-your-own-related-telemetry.html">How
  /// to add related information to telemetry</a> in the <i>CloudWatch User
  /// Guide</i>.
  final Map<String, String>? keyAttributes;

  Entity({
    this.attributes,
    this.keyAttributes,
  });

  Map<String, dynamic> toJson() {
    final attributes = this.attributes;
    final keyAttributes = this.keyAttributes;
    return {
      if (attributes != null) 'Attributes': attributes,
      if (keyAttributes != null) 'KeyAttributes': keyAttributes,
    };
  }
}

/// Encapsulates the information sent to either create a metric or add new
/// values to be aggregated into an existing metric.
///
/// @nodoc
class MetricDatum {
  /// The name of the metric.
  final String metricName;

  /// Array of numbers that is used along with the <code>Values</code> array. Each
  /// number in the <code>Count</code> array is the number of times the
  /// corresponding value in the <code>Values</code> array occurred during the
  /// period.
  ///
  /// If you omit the <code>Counts</code> array, the default of 1 is used as the
  /// value for each count. If you include a <code>Counts</code> array, it must
  /// include the same amount of values as the <code>Values</code> array.
  final List<double>? counts;

  /// The dimensions associated with the metric.
  final List<Dimension>? dimensions;

  /// The statistical values for the metric.
  final StatisticSet? statisticValues;

  /// Valid values are 1 and 60. Setting this to 1 specifies this metric as a
  /// high-resolution metric, so that CloudWatch stores the metric with sub-minute
  /// resolution down to one second. Setting this to 60 specifies this metric as a
  /// regular-resolution metric, which CloudWatch stores at 1-minute resolution.
  /// Currently, high resolution is available only for custom metrics. For more
  /// information about high-resolution metrics, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/publishingMetrics.html#high-resolution-metrics">High-Resolution
  /// Metrics</a> in the <i>Amazon CloudWatch User Guide</i>.
  ///
  /// This field is optional, if you do not specify it the default of 60 is used.
  final int? storageResolution;

  /// The time the metric data was received, expressed as the number of
  /// milliseconds since Jan 1, 1970 00:00:00 UTC.
  final DateTime? timestamp;

  /// When you are using a <code>Put</code> operation, this defines what unit you
  /// want to use when storing the metric.
  ///
  /// In a <code>Get</code> operation, this displays the unit that is used for the
  /// metric.
  final StandardUnit? unit;

  /// The value for the metric.
  ///
  /// Although the parameter accepts numbers of type Double, CloudWatch rejects
  /// values that are either too small or too large. Values must be in the range
  /// of -2^360 to 2^360. In addition, special values (for example, NaN,
  /// +Infinity, -Infinity) are not supported.
  final double? value;

  /// Array of numbers representing the values for the metric during the period.
  /// Each unique value is listed just once in this array, and the corresponding
  /// number in the <code>Counts</code> array specifies the number of times that
  /// value occurred during the period. You can include up to 150 unique values in
  /// each <code>PutMetricData</code> action that specifies a <code>Values</code>
  /// array.
  ///
  /// Although the <code>Values</code> array accepts numbers of type
  /// <code>Double</code>, CloudWatch rejects values that are either too small or
  /// too large. Values must be in the range of -2^360 to 2^360. In addition,
  /// special values (for example, NaN, +Infinity, -Infinity) are not supported.
  final List<double>? values;

  MetricDatum({
    required this.metricName,
    this.counts,
    this.dimensions,
    this.statisticValues,
    this.storageResolution,
    this.timestamp,
    this.unit,
    this.value,
    this.values,
  });

  Map<String, dynamic> toJson() {
    final metricName = this.metricName;
    final counts = this.counts;
    final dimensions = this.dimensions;
    final statisticValues = this.statisticValues;
    final storageResolution = this.storageResolution;
    final timestamp = this.timestamp;
    final unit = this.unit;
    final value = this.value;
    final values = this.values;
    return {
      'MetricName': metricName,
      if (counts != null) 'Counts': counts.map(_s.encodeJsonDouble).toList(),
      if (dimensions != null) 'Dimensions': dimensions,
      if (statisticValues != null) 'StatisticValues': statisticValues,
      if (storageResolution != null) 'StorageResolution': storageResolution,
      if (timestamp != null) 'Timestamp': unixTimestampToJson(timestamp),
      if (unit != null) 'Unit': unit.value,
      if (value != null) 'Value': _s.encodeJsonDouble(value),
      if (values != null) 'Values': values.map(_s.encodeJsonDouble).toList(),
    };
  }
}

/// Represents a set of statistics that describes a specific metric.
///
/// @nodoc
class StatisticSet {
  /// The maximum value of the sample set.
  final double maximum;

  /// The minimum value of the sample set.
  final double minimum;

  /// The number of samples used for the statistic set.
  final double sampleCount;

  /// The sum of values for the sample set.
  final double sum;

  StatisticSet({
    required this.maximum,
    required this.minimum,
    required this.sampleCount,
    required this.sum,
  });

  Map<String, dynamic> toJson() {
    final maximum = this.maximum;
    final minimum = this.minimum;
    final sampleCount = this.sampleCount;
    final sum = this.sum;
    return {
      'Maximum': _s.encodeJsonDouble(maximum),
      'Minimum': _s.encodeJsonDouble(minimum),
      'SampleCount': _s.encodeJsonDouble(sampleCount),
      'Sum': _s.encodeJsonDouble(sum),
    };
  }
}

/// @nodoc
class StandardUnit {
  static const seconds = StandardUnit._('Seconds');
  static const microseconds = StandardUnit._('Microseconds');
  static const milliseconds = StandardUnit._('Milliseconds');
  static const bytes = StandardUnit._('Bytes');
  static const kilobytes = StandardUnit._('Kilobytes');
  static const megabytes = StandardUnit._('Megabytes');
  static const gigabytes = StandardUnit._('Gigabytes');
  static const terabytes = StandardUnit._('Terabytes');
  static const bits = StandardUnit._('Bits');
  static const kilobits = StandardUnit._('Kilobits');
  static const megabits = StandardUnit._('Megabits');
  static const gigabits = StandardUnit._('Gigabits');
  static const terabits = StandardUnit._('Terabits');
  static const percent = StandardUnit._('Percent');
  static const count = StandardUnit._('Count');
  static const bytesSecond = StandardUnit._('Bytes/Second');
  static const kilobytesSecond = StandardUnit._('Kilobytes/Second');
  static const megabytesSecond = StandardUnit._('Megabytes/Second');
  static const gigabytesSecond = StandardUnit._('Gigabytes/Second');
  static const terabytesSecond = StandardUnit._('Terabytes/Second');
  static const bitsSecond = StandardUnit._('Bits/Second');
  static const kilobitsSecond = StandardUnit._('Kilobits/Second');
  static const megabitsSecond = StandardUnit._('Megabits/Second');
  static const gigabitsSecond = StandardUnit._('Gigabits/Second');
  static const terabitsSecond = StandardUnit._('Terabits/Second');
  static const countSecond = StandardUnit._('Count/Second');
  static const none = StandardUnit._('None');

  final String value;

  const StandardUnit._(this.value);

  static const values = [
    seconds,
    microseconds,
    milliseconds,
    bytes,
    kilobytes,
    megabytes,
    gigabytes,
    terabytes,
    bits,
    kilobits,
    megabits,
    gigabits,
    terabits,
    percent,
    count,
    bytesSecond,
    kilobytesSecond,
    megabytesSecond,
    gigabytesSecond,
    terabytesSecond,
    bitsSecond,
    kilobitsSecond,
    megabitsSecond,
    gigabitsSecond,
    terabitsSecond,
    countSecond,
    none
  ];

  static StandardUnit fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => StandardUnit._(value));

  @override
  bool operator ==(other) => other is StandardUnit && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A dimension is a name/value pair that is part of the identity of a metric.
/// Because dimensions are part of the unique identifier for a metric, whenever
/// you add a unique name/value pair to one of your metrics, you are creating a
/// new variation of that metric. For example, many Amazon EC2 metrics publish
/// <code>InstanceId</code> as a dimension name, and the actual instance ID as
/// the value for that dimension.
///
/// You can assign up to 30 dimensions to a metric.
///
/// @nodoc
class Dimension {
  /// The name of the dimension. Dimension names must contain only ASCII
  /// characters, must include at least one non-whitespace character, and cannot
  /// start with a colon (<code>:</code>). ASCII control characters are not
  /// supported as part of dimension names.
  final String name;

  /// The value of the dimension. Dimension values must contain only ASCII
  /// characters and must include at least one non-whitespace character. ASCII
  /// control characters are not supported as part of dimension values.
  final String value;

  Dimension({
    required this.name,
    required this.value,
  });

  factory Dimension.fromJson(Map<String, dynamic> json) {
    return Dimension(
      name: (json['Name'] as String?) ?? '',
      value: (json['Value'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final value = this.value;
    return {
      'Name': name,
      'Value': value,
    };
  }
}

/// @nodoc
class Statistic {
  static const sampleCount = Statistic._('SampleCount');
  static const average = Statistic._('Average');
  static const sum = Statistic._('Sum');
  static const minimum = Statistic._('Minimum');
  static const maximum = Statistic._('Maximum');

  final String value;

  const Statistic._(this.value);

  static const values = [sampleCount, average, sum, minimum, maximum];

  static Statistic fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => Statistic._(value));

  @override
  bool operator ==(other) => other is Statistic && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ComparisonOperator {
  static const greaterThanOrEqualToThreshold =
      ComparisonOperator._('GreaterThanOrEqualToThreshold');
  static const greaterThanThreshold =
      ComparisonOperator._('GreaterThanThreshold');
  static const lessThanThreshold = ComparisonOperator._('LessThanThreshold');
  static const lessThanOrEqualToThreshold =
      ComparisonOperator._('LessThanOrEqualToThreshold');
  static const lessThanLowerOrGreaterThanUpperThreshold =
      ComparisonOperator._('LessThanLowerOrGreaterThanUpperThreshold');
  static const lessThanLowerThreshold =
      ComparisonOperator._('LessThanLowerThreshold');
  static const greaterThanUpperThreshold =
      ComparisonOperator._('GreaterThanUpperThreshold');

  final String value;

  const ComparisonOperator._(this.value);

  static const values = [
    greaterThanOrEqualToThreshold,
    greaterThanThreshold,
    lessThanThreshold,
    lessThanOrEqualToThreshold,
    lessThanLowerOrGreaterThanUpperThreshold,
    lessThanLowerThreshold,
    greaterThanUpperThreshold
  ];

  static ComparisonOperator fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ComparisonOperator._(value));

  @override
  bool operator ==(other) =>
      other is ComparisonOperator && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The evaluation window that an alarm uses to select the range of metric data
/// that it evaluates each time it runs. This is a union type. Set exactly one
/// of its members, <code>SlidingWindow</code> or <code>WallClockWindow</code>.
/// If you don't set <code>EvaluationWindow</code>, the alarm uses a
/// <code>SlidingWindow</code> by default.
///
/// For more information, see <a
/// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/alarm-evaluation-window.html">Alarm
/// evaluation windows</a> in the <i>CloudWatch User Guide</i>.
///
/// @nodoc
class EvaluationWindow {
  /// A sliding window, which advances each time the alarm is evaluated, forming a
  /// rolling time window. This is the default evaluation window.
  final SlidingWindow? slidingWindow;

  /// A wall clock window, which aligns the evaluated range to fixed clock
  /// boundaries that match the alarm's period, such as the top of the hour,
  /// midnight, or the start of the calendar week.
  final WallClockWindow? wallClockWindow;

  EvaluationWindow({
    this.slidingWindow,
    this.wallClockWindow,
  });

  factory EvaluationWindow.fromJson(Map<String, dynamic> json) {
    return EvaluationWindow(
      slidingWindow: json['SlidingWindow'] != null
          ? SlidingWindow.fromJson(
              json['SlidingWindow'] as Map<String, dynamic>)
          : null,
      wallClockWindow: json['WallClockWindow'] != null
          ? WallClockWindow.fromJson(
              json['WallClockWindow'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final slidingWindow = this.slidingWindow;
    final wallClockWindow = this.wallClockWindow;
    return {
      if (slidingWindow != null) 'SlidingWindow': slidingWindow,
      if (wallClockWindow != null) 'WallClockWindow': wallClockWindow,
    };
  }
}

/// The evaluation criteria for an alarm. This is a union type that currently
/// supports <code>PromQLCriteria</code>.
///
/// @nodoc
class EvaluationCriteria {
  /// The PromQL criteria for the alarm evaluation.
  final AlarmPromQLCriteria? promQLCriteria;

  EvaluationCriteria({
    this.promQLCriteria,
  });

  factory EvaluationCriteria.fromJson(Map<String, dynamic> json) {
    return EvaluationCriteria(
      promQLCriteria: json['PromQLCriteria'] != null
          ? AlarmPromQLCriteria.fromJson(
              json['PromQLCriteria'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final promQLCriteria = this.promQLCriteria;
    return {
      if (promQLCriteria != null) 'PromQLCriteria': promQLCriteria,
    };
  }
}

/// Contains the configuration that determines how a PromQL alarm evaluates its
/// contributors, including the query to run and the durations that define when
/// contributors transition between states.
///
/// @nodoc
class AlarmPromQLCriteria {
  /// The PromQL query that the alarm evaluates. The query must return a result of
  /// vector type. Each entry in the vector result represents an alarm
  /// contributor.
  final String query;

  /// The duration, in seconds, that a contributor must be continuously breaching
  /// before it transitions to the <code>ALARM</code> state.
  final int? pendingPeriod;

  /// The duration, in seconds, that a contributor must continuously not be
  /// breaching before it transitions back to the <code>OK</code> state.
  final int? recoveryPeriod;

  AlarmPromQLCriteria({
    required this.query,
    this.pendingPeriod,
    this.recoveryPeriod,
  });

  factory AlarmPromQLCriteria.fromJson(Map<String, dynamic> json) {
    return AlarmPromQLCriteria(
      query: (json['Query'] as String?) ?? '',
      pendingPeriod: json['PendingPeriod'] as int?,
      recoveryPeriod: json['RecoveryPeriod'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final query = this.query;
    final pendingPeriod = this.pendingPeriod;
    final recoveryPeriod = this.recoveryPeriod;
    return {
      'Query': query,
      if (pendingPeriod != null) 'PendingPeriod': pendingPeriod,
      if (recoveryPeriod != null) 'RecoveryPeriod': recoveryPeriod,
    };
  }
}

/// An evaluation window that aligns the evaluated range to fixed clock
/// boundaries that match the alarm's period, such as the top of the hour,
/// midnight, or the start of the calendar week, optionally in a specific time
/// zone.
///
/// When you use a wall clock window, the alarm's period must be 1 minute (60
/// seconds), 5 minutes (300 seconds), 1 hour (3,600 seconds), 1 day (86,400
/// seconds), or 1 week (604,800 seconds). Other period values aren't supported
/// with a wall clock window.
///
/// Choose a wall clock window when your monitoring is tied to a business or
/// calendar period, such as daily reports, batch jobs, or backups, or when you
/// want alarm evaluations to match the periods shown on a metric dashboard.
///
/// @nodoc
class WallClockWindow {
  /// The time zone to use when the alarm aligns the evaluation window to clock
  /// boundaries. You can specify an IANA time zone name (for example,
  /// <code>America/New_York</code>), a fixed UTC offset (for example,
  /// <code>+05:30</code>), or an offset-prefixed identifier (for example,
  /// <code>UTC+05:30</code>). The offset must be aligned to a multiple of 5
  /// minutes. If you don't specify a time zone, CloudWatch uses <code>UTC</code>.
  ///
  /// The time zone affects window alignment for all periods, including periods of
  /// one hour or shorter.
  final String? timezone;

  WallClockWindow({
    this.timezone,
  });

  factory WallClockWindow.fromJson(Map<String, dynamic> json) {
    return WallClockWindow(
      timezone: json['Timezone'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final timezone = this.timezone;
    return {
      if (timezone != null) 'Timezone': timezone,
    };
  }
}

/// An evaluation window that advances each time the alarm is evaluated, forming
/// a rolling time window. This is the default evaluation window. A sliding
/// window has no additional configuration options.
///
/// Choose a sliding window when you need the fastest detection and the calendar
/// boundaries of the data don't matter, such as for continuous performance,
/// latency, or resource-exhaustion monitoring.
///
/// @nodoc
class SlidingWindow {
  SlidingWindow();

  factory SlidingWindow.fromJson(Map<String, dynamic> _) {
    return SlidingWindow();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// This structure is used in both <code>GetMetricData</code> and
/// <code>PutMetricAlarm</code>. The supported use of this structure is
/// different for those two operations.
///
/// When used in <code>GetMetricData</code>, it indicates the metric data to
/// return, and whether this call is just retrieving a batch set of data for one
/// metric, or is performing a Metrics Insights query or a math expression. A
/// single <code>GetMetricData</code> call can include up to 500
/// <code>MetricDataQuery</code> structures.
///
/// When used in <code>PutMetricAlarm</code>, it enables you to create an alarm
/// based on a metric math expression. Each <code>MetricDataQuery</code> in the
/// array specifies either a metric to retrieve, or a math expression to be
/// performed on retrieved metrics. A single <code>PutMetricAlarm</code> call
/// can include up to 20 <code>MetricDataQuery</code> structures in the array.
/// The 20 structures can include as many as 10 structures that contain a
/// <code>MetricStat</code> parameter to retrieve a metric, and as many as 10
/// structures that contain the <code>Expression</code> parameter to perform a
/// math expression. Of those <code>Expression</code> structures, one must have
/// <code>true</code> as the value for <code>ReturnData</code>. The result of
/// this expression is the value the alarm watches.
///
/// Any expression used in a <code>PutMetricAlarm</code> operation must return a
/// single time series. For more information, see <a
/// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/using-metric-math.html#metric-math-syntax">Metric
/// Math Syntax and Functions</a> in the <i>Amazon CloudWatch User Guide</i>.
///
/// Some of the parameters of this structure also have different uses whether
/// you are using this structure in a <code>GetMetricData</code> operation or a
/// <code>PutMetricAlarm</code> operation. These differences are explained in
/// the following parameter list.
///
/// @nodoc
class MetricDataQuery {
  /// A short name used to tie this object to the results in the response. This
  /// name must be unique within a single call to <code>GetMetricData</code>. If
  /// you are performing math expressions on this set of data, this name
  /// represents that data and can serve as a variable in the mathematical
  /// expression. The valid characters are letters, numbers, and underscore. The
  /// first character must be a lowercase letter.
  final String id;

  /// The ID of the account where the metrics are located.
  ///
  /// If you are performing a <code>GetMetricData</code> operation in a monitoring
  /// account, use this to specify which account to retrieve this metric from.
  ///
  /// If you are performing a <code>PutMetricAlarm</code> operation, use this to
  /// specify which account contains the metric that the alarm is watching.
  final String? accountId;

  /// This field can contain either a Metrics Insights query, or a metric math
  /// expression to be performed on the returned data. For more information about
  /// Metrics Insights queries, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch-metrics-insights-querylanguage">Metrics
  /// Insights query components and syntax</a> in the <i>Amazon CloudWatch User
  /// Guide</i>.
  ///
  /// A math expression can use the <code>Id</code> of the other metrics or
  /// queries to refer to those metrics, and can also use the <code>Id</code> of
  /// other expressions to use the result of those expressions. For more
  /// information about metric math expressions, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/using-metric-math.html#metric-math-syntax">Metric
  /// Math Syntax and Functions</a> in the <i>Amazon CloudWatch User Guide</i>.
  ///
  /// Within each MetricDataQuery object, you must specify either
  /// <code>Expression</code> or <code>MetricStat</code> but not both.
  final String? expression;

  /// A human-readable label for this metric or expression. This is especially
  /// useful if this is an expression, so that you know what the value represents.
  /// If the metric or expression is shown in a CloudWatch dashboard widget, the
  /// label is shown. If Label is omitted, CloudWatch generates a default.
  ///
  /// You can put dynamic expressions into a label, so that it is more
  /// descriptive. For more information, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/graph-dynamic-labels.html">Using
  /// Dynamic Labels</a>.
  final String? label;

  /// The metric to be returned, along with statistics, period, and units. Use
  /// this parameter only if this object is retrieving a metric and not performing
  /// a math expression on returned data.
  ///
  /// Within one MetricDataQuery object, you must specify either
  /// <code>Expression</code> or <code>MetricStat</code> but not both.
  final MetricStat? metricStat;

  /// The granularity, in seconds, of the returned data points. For metrics with
  /// regular resolution, a period can be as short as one minute (60 seconds) and
  /// must be a multiple of 60. For high-resolution metrics that are collected at
  /// intervals of less than one minute, the period can be 1, 5, 10, 20, 30, 60,
  /// or any multiple of 60. High-resolution metrics are those metrics stored by a
  /// <code>PutMetricData</code> operation that includes a <code>StorageResolution
  /// of 1 second</code>.
  final int? period;

  /// When used in <code>GetMetricData</code>, this option indicates whether to
  /// return the timestamps and raw data values of this metric. If you are
  /// performing this call just to do math expressions and do not also need the
  /// raw data returned, you can specify <code>false</code>. If you omit this, the
  /// default of <code>true</code> is used.
  ///
  /// When used in <code>PutMetricAlarm</code>, specify <code>true</code> for the
  /// one expression result to use as the alarm. For all other metrics and
  /// expressions in the same <code>PutMetricAlarm</code> operation, specify
  /// <code>ReturnData</code> as False.
  final bool? returnData;

  MetricDataQuery({
    required this.id,
    this.accountId,
    this.expression,
    this.label,
    this.metricStat,
    this.period,
    this.returnData,
  });

  factory MetricDataQuery.fromJson(Map<String, dynamic> json) {
    return MetricDataQuery(
      id: (json['Id'] as String?) ?? '',
      accountId: json['AccountId'] as String?,
      expression: json['Expression'] as String?,
      label: json['Label'] as String?,
      metricStat: json['MetricStat'] != null
          ? MetricStat.fromJson(json['MetricStat'] as Map<String, dynamic>)
          : null,
      period: json['Period'] as int?,
      returnData: json['ReturnData'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    final accountId = this.accountId;
    final expression = this.expression;
    final label = this.label;
    final metricStat = this.metricStat;
    final period = this.period;
    final returnData = this.returnData;
    return {
      'Id': id,
      if (accountId != null) 'AccountId': accountId,
      if (expression != null) 'Expression': expression,
      if (label != null) 'Label': label,
      if (metricStat != null) 'MetricStat': metricStat,
      if (period != null) 'Period': period,
      if (returnData != null) 'ReturnData': returnData,
    };
  }
}

/// This structure defines the metric to be returned, along with the statistics,
/// period, and units.
///
/// @nodoc
class MetricStat {
  /// The metric to return, including the metric name, namespace, and dimensions.
  final Metric metric;

  /// The granularity, in seconds, of the returned data points. For metrics with
  /// regular resolution, a period can be as short as one minute (60 seconds) and
  /// must be a multiple of 60. For high-resolution metrics that are collected at
  /// intervals of less than one minute, the period can be 1, 5, 10, 20, 30, 60,
  /// or any multiple of 60. High-resolution metrics are those metrics stored by a
  /// <code>PutMetricData</code> call that includes a
  /// <code>StorageResolution</code> of 1 second.
  ///
  /// If the <code>StartTime</code> parameter specifies a time stamp that is
  /// greater than 3 hours ago, you must specify the period as follows or no data
  /// points in that time range is returned:
  ///
  /// <ul>
  /// <li>
  /// Start time between 3 hours and 15 days ago - Use a multiple of 60 seconds (1
  /// minute).
  /// </li>
  /// <li>
  /// Start time between 15 and 63 days ago - Use a multiple of 300 seconds (5
  /// minutes).
  /// </li>
  /// <li>
  /// Start time greater than 63 days ago - Use a multiple of 3600 seconds (1
  /// hour).
  /// </li>
  /// </ul>
  final int period;

  /// The statistic to return. It can include any CloudWatch statistic or extended
  /// statistic.
  final String stat;

  /// When you are using a <code>Put</code> operation, this defines what unit you
  /// want to use when storing the metric.
  ///
  /// In a <code>Get</code> operation, if you omit <code>Unit</code> then all data
  /// that was collected with any unit is returned, along with the corresponding
  /// units that were specified when the data was reported to CloudWatch. If you
  /// specify a unit, the operation returns only data that was collected with that
  /// unit specified. If you specify a unit that does not match the data
  /// collected, the results of the operation are null. CloudWatch does not
  /// perform unit conversions.
  final StandardUnit? unit;

  MetricStat({
    required this.metric,
    required this.period,
    required this.stat,
    this.unit,
  });

  factory MetricStat.fromJson(Map<String, dynamic> json) {
    return MetricStat(
      metric: Metric.fromJson((json['Metric'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
      period: (json['Period'] as int?) ?? 0,
      stat: (json['Stat'] as String?) ?? '',
      unit: (json['Unit'] as String?)?.let(StandardUnit.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final metric = this.metric;
    final period = this.period;
    final stat = this.stat;
    final unit = this.unit;
    return {
      'Metric': metric,
      'Period': period,
      'Stat': stat,
      if (unit != null) 'Unit': unit.value,
    };
  }
}

/// Represents a specific metric.
///
/// @nodoc
class Metric {
  /// The dimensions for the metric.
  final List<Dimension>? dimensions;

  /// The name of the metric. This is a required field.
  final String? metricName;

  /// The namespace of the metric.
  final String? namespace;

  Metric({
    this.dimensions,
    this.metricName,
    this.namespace,
  });

  factory Metric.fromJson(Map<String, dynamic> json) {
    return Metric(
      dimensions: (json['Dimensions'] as List?)
          ?.nonNulls
          .map((e) => Dimension.fromJson(e as Map<String, dynamic>))
          .toList(),
      metricName: json['MetricName'] as String?,
      namespace: json['Namespace'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dimensions = this.dimensions;
    final metricName = this.metricName;
    final namespace = this.namespace;
    return {
      if (dimensions != null) 'Dimensions': dimensions,
      if (metricName != null) 'MetricName': metricName,
      if (namespace != null) 'Namespace': namespace,
    };
  }
}

/// This array is empty if the API operation was successful for all the rules
/// specified in the request. If the operation could not process one of the
/// rules, the following data is returned for each of those rules.
///
/// @nodoc
class PartialFailure {
  /// The type of error.
  final String? exceptionType;

  /// The code of the error.
  final String? failureCode;

  /// A description of the error.
  final String? failureDescription;

  /// The specified rule that could not be deleted.
  final String? failureResource;

  PartialFailure({
    this.exceptionType,
    this.failureCode,
    this.failureDescription,
    this.failureResource,
  });

  factory PartialFailure.fromJson(Map<String, dynamic> json) {
    return PartialFailure(
      exceptionType: json['ExceptionType'] as String?,
      failureCode: json['FailureCode'] as String?,
      failureDescription: json['FailureDescription'] as String?,
      failureResource: json['FailureResource'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final exceptionType = this.exceptionType;
    final failureCode = this.failureCode;
    final failureDescription = this.failureDescription;
    final failureResource = this.failureResource;
    return {
      if (exceptionType != null) 'ExceptionType': exceptionType,
      if (failureCode != null) 'FailureCode': failureCode,
      if (failureDescription != null) 'FailureDescription': failureDescription,
      if (failureResource != null) 'FailureResource': failureResource,
    };
  }
}

/// Contains the information that's required to enable a managed Contributor
/// Insights rule for an Amazon Web Services resource.
///
/// @nodoc
class ManagedRule {
  /// The ARN of an Amazon Web Services resource that has managed Contributor
  /// Insights rules.
  final String resourceARN;

  /// The template name for the managed Contributor Insights rule, as returned by
  /// <code>ListManagedInsightRules</code>.
  final String templateName;

  /// A list of key-value pairs that you can associate with a managed Contributor
  /// Insights rule. You can associate as many as 50 tags with a rule. Tags can
  /// help you organize and categorize your resources. You also can use them to
  /// scope user permissions by granting a user permission to access or change
  /// only the resources that have certain tag values. To associate tags with a
  /// rule, you must have the <code>cloudwatch:TagResource</code> permission in
  /// addition to the <code>cloudwatch:PutInsightRule</code> permission. If you
  /// are using this operation to update an existing Contributor Insights rule,
  /// any tags that you specify in this parameter are ignored. To change the tags
  /// of an existing rule, use <code>TagResource</code>.
  final List<Tag>? tags;

  ManagedRule({
    required this.resourceARN,
    required this.templateName,
    this.tags,
  });

  Map<String, dynamic> toJson() {
    final resourceARN = this.resourceARN;
    final templateName = this.templateName;
    final tags = this.tags;
    return {
      'ResourceARN': resourceARN,
      'TemplateName': templateName,
      if (tags != null) 'Tags': tags,
    };
  }
}

/// The configuration of the CloudWatch Logs scheduled query that backs a log
/// alarm.
///
/// @nodoc
class ScheduledQueryConfiguration {
  /// The expression that defines how to aggregate query results into one or more
  /// scalar values for alarm evaluation. For example, <code>count(*)</code> or
  /// <code>avg(latency) by host | sort desc</code>. Length constraints: minimum 1
  /// character, maximum 2048 characters.
  final String aggregationExpression;

  /// The CloudWatch Logs query to execute on each scheduled run. Length
  /// constraints: maximum of 10,000 characters.
  final String queryString;

  /// The schedule and time-range offset configuration for the underlying
  /// scheduled query.
  final ScheduleConfiguration scheduleConfiguration;

  /// The Amazon Resource Name (ARN) of the IAM role that CloudWatch assumes when
  /// executing the scheduled query against the configured log groups.
  final String scheduledQueryRoleARN;

  /// The log groups to query. Each entry can be a log group name or ARN. Use the
  /// ARN form when querying log groups in a different account (for example, when
  /// running cross-account queries from a monitoring account). The list must
  /// contain between 1 and 50 entries.
  final List<String>? logGroupIdentifiers;

  /// The Amazon Resource Name (ARN) of the CloudWatch Logs scheduled query that
  /// the alarm uses. This field is populated in <code>DescribeAlarms</code>
  /// responses.
  final String? queryARN;

  /// A list of key-value pairs to associate with the underlying scheduled query
  /// resource.
  final List<Tag>? tags;

  ScheduledQueryConfiguration({
    required this.aggregationExpression,
    required this.queryString,
    required this.scheduleConfiguration,
    required this.scheduledQueryRoleARN,
    this.logGroupIdentifiers,
    this.queryARN,
    this.tags,
  });

  factory ScheduledQueryConfiguration.fromJson(Map<String, dynamic> json) {
    return ScheduledQueryConfiguration(
      aggregationExpression: (json['AggregationExpression'] as String?) ?? '',
      queryString: (json['QueryString'] as String?) ?? '',
      scheduleConfiguration: ScheduleConfiguration.fromJson(
          (json['ScheduleConfiguration'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      scheduledQueryRoleARN: (json['ScheduledQueryRoleARN'] as String?) ?? '',
      logGroupIdentifiers: (json['LogGroupIdentifiers'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      queryARN: json['QueryARN'] as String?,
      tags: (json['Tags'] as List?)
          ?.nonNulls
          .map((e) => Tag.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final aggregationExpression = this.aggregationExpression;
    final queryString = this.queryString;
    final scheduleConfiguration = this.scheduleConfiguration;
    final scheduledQueryRoleARN = this.scheduledQueryRoleARN;
    final logGroupIdentifiers = this.logGroupIdentifiers;
    final queryARN = this.queryARN;
    final tags = this.tags;
    return {
      'AggregationExpression': aggregationExpression,
      'QueryString': queryString,
      'ScheduleConfiguration': scheduleConfiguration,
      'ScheduledQueryRoleARN': scheduledQueryRoleARN,
      if (logGroupIdentifiers != null)
        'LogGroupIdentifiers': logGroupIdentifiers,
      if (queryARN != null) 'QueryARN': queryARN,
      if (tags != null) 'Tags': tags,
    };
  }
}

/// Contains the schedule expression and time-range offsets that define when a
/// scheduled query runs and what time range each execution covers.
///
/// @nodoc
class ScheduleConfiguration {
  /// The schedule expression that defines how often the underlying CloudWatch
  /// Logs scheduled query runs. Specify a <code>rate()</code> expression, for
  /// example <code>rate(5 minutes)</code>.
  final String scheduleExpression;

  /// The offset, in seconds, before the scheduled execution time at which the
  /// query time range begins. For example, an offset of 360 (6 minutes) on a
  /// query running at 12:05:00 starts the query time range at 11:59:00.
  final int startTimeOffset;

  /// The offset, in seconds, before the scheduled execution time at which the
  /// query time range ends. Must be non-negative and less than
  /// <code>StartTimeOffset</code>. The default is 0.
  final int? endTimeOffset;

  ScheduleConfiguration({
    required this.scheduleExpression,
    required this.startTimeOffset,
    this.endTimeOffset,
  });

  factory ScheduleConfiguration.fromJson(Map<String, dynamic> json) {
    return ScheduleConfiguration(
      scheduleExpression: (json['ScheduleExpression'] as String?) ?? '',
      startTimeOffset: (json['StartTimeOffset'] as int?) ?? 0,
      endTimeOffset: json['EndTimeOffset'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final scheduleExpression = this.scheduleExpression;
    final startTimeOffset = this.startTimeOffset;
    final endTimeOffset = this.endTimeOffset;
    return {
      'ScheduleExpression': scheduleExpression,
      'StartTimeOffset': startTimeOffset,
      if (endTimeOffset != null) 'EndTimeOffset': endTimeOffset,
    };
  }
}

/// An error or warning for the operation.
///
/// @nodoc
class DashboardValidationMessage {
  /// The data path related to the message.
  final String? dataPath;

  /// A message describing the error or warning.
  final String? message;

  DashboardValidationMessage({
    this.dataPath,
    this.message,
  });

  factory DashboardValidationMessage.fromJson(Map<String, dynamic> json) {
    return DashboardValidationMessage(
      dataPath: json['DataPath'] as String?,
      message: json['Message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dataPath = this.dataPath;
    final message = this.message;
    return {
      if (dataPath != null) 'DataPath': dataPath,
      if (message != null) 'Message': message,
    };
  }
}

/// The configuration specifies details about how the anomaly detection model is
/// to be trained, including time ranges to exclude from use for training the
/// model and the time zone to use for the metric.
///
/// @nodoc
class AnomalyDetectorConfiguration {
  /// An array of time ranges to exclude from use when the anomaly detection model
  /// is trained. Use this to make sure that events that could cause unusual
  /// values for the metric, such as deployments, aren't used when CloudWatch
  /// creates the model.
  final List<Range>? excludedTimeRanges;

  /// The time zone to use for the metric. This is useful to enable the model to
  /// automatically account for daylight savings time changes if the metric is
  /// sensitive to such time changes.
  ///
  /// To specify a time zone, use the name of the time zone as specified in the
  /// standard tz database. For more information, see <a
  /// href="https://en.wikipedia.org/wiki/Tz_database">tz database</a>.
  final String? metricTimezone;

  AnomalyDetectorConfiguration({
    this.excludedTimeRanges,
    this.metricTimezone,
  });

  factory AnomalyDetectorConfiguration.fromJson(Map<String, dynamic> json) {
    return AnomalyDetectorConfiguration(
      excludedTimeRanges: (json['ExcludedTimeRanges'] as List?)
          ?.nonNulls
          .map((e) => Range.fromJson(e as Map<String, dynamic>))
          .toList(),
      metricTimezone: json['MetricTimezone'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final excludedTimeRanges = this.excludedTimeRanges;
    final metricTimezone = this.metricTimezone;
    return {
      if (excludedTimeRanges != null) 'ExcludedTimeRanges': excludedTimeRanges,
      if (metricTimezone != null) 'MetricTimezone': metricTimezone,
    };
  }
}

/// This object includes parameters that you can use to provide information to
/// CloudWatch to help it build more accurate anomaly detection models.
///
/// @nodoc
class MetricCharacteristics {
  /// Set this parameter to <code>true</code> if values for this metric
  /// consistently include spikes that should not be considered to be anomalies.
  /// With this set to <code>true</code>, CloudWatch will expect to see spikes
  /// that occurred consistently during the model training period, and won't flag
  /// future similar spikes as anomalies.
  final bool? periodicSpikes;

  MetricCharacteristics({
    this.periodicSpikes,
  });

  factory MetricCharacteristics.fromJson(Map<String, dynamic> json) {
    return MetricCharacteristics(
      periodicSpikes: json['PeriodicSpikes'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final periodicSpikes = this.periodicSpikes;
    return {
      if (periodicSpikes != null) 'PeriodicSpikes': periodicSpikes,
    };
  }
}

/// Designates the CloudWatch metric and statistic that provides the time series
/// the anomaly detector uses as input. If you have enabled unified
/// cross-account observability, and this account is a monitoring account, the
/// metric can be in the same account or a source account.
///
/// @nodoc
class SingleMetricAnomalyDetector {
  /// If the CloudWatch metric that provides the time series that the anomaly
  /// detector uses as input is in another account, specify that account ID here.
  /// If you omit this parameter, the current account is used.
  final String? accountId;

  /// The metric dimensions to create the anomaly detection model for.
  final List<Dimension>? dimensions;

  /// The name of the metric to create the anomaly detection model for.
  final String? metricName;

  /// The namespace of the metric to create the anomaly detection model for.
  final String? namespace;

  /// The statistic to use for the metric and anomaly detection model.
  final String? stat;

  SingleMetricAnomalyDetector({
    this.accountId,
    this.dimensions,
    this.metricName,
    this.namespace,
    this.stat,
  });

  factory SingleMetricAnomalyDetector.fromJson(Map<String, dynamic> json) {
    return SingleMetricAnomalyDetector(
      accountId: json['AccountId'] as String?,
      dimensions: (json['Dimensions'] as List?)
          ?.nonNulls
          .map((e) => Dimension.fromJson(e as Map<String, dynamic>))
          .toList(),
      metricName: json['MetricName'] as String?,
      namespace: json['Namespace'] as String?,
      stat: json['Stat'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accountId = this.accountId;
    final dimensions = this.dimensions;
    final metricName = this.metricName;
    final namespace = this.namespace;
    final stat = this.stat;
    return {
      if (accountId != null) 'AccountId': accountId,
      if (dimensions != null) 'Dimensions': dimensions,
      if (metricName != null) 'MetricName': metricName,
      if (namespace != null) 'Namespace': namespace,
      if (stat != null) 'Stat': stat,
    };
  }
}

/// Indicates the CloudWatch math expression that provides the time series the
/// anomaly detector uses as input. The designated math expression must return a
/// single time series.
///
/// @nodoc
class MetricMathAnomalyDetector {
  /// An array of metric data query structures that enables you to create an
  /// anomaly detector based on the result of a metric math expression. Each item
  /// in <code>MetricDataQueries</code> gets a metric or performs a math
  /// expression. One item in <code>MetricDataQueries</code> is the expression
  /// that provides the time series that the anomaly detector uses as input.
  /// Designate the expression by setting <code>ReturnData</code> to
  /// <code>true</code> for this object in the array. For all other expressions
  /// and metrics, set <code>ReturnData</code> to <code>false</code>. The
  /// designated expression must return a single time series.
  final List<MetricDataQuery>? metricDataQueries;

  MetricMathAnomalyDetector({
    this.metricDataQueries,
  });

  factory MetricMathAnomalyDetector.fromJson(Map<String, dynamic> json) {
    return MetricMathAnomalyDetector(
      metricDataQueries: (json['MetricDataQueries'] as List?)
          ?.nonNulls
          .map((e) => MetricDataQuery.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final metricDataQueries = this.metricDataQueries;
    return {
      if (metricDataQueries != null) 'MetricDataQueries': metricDataQueries,
    };
  }
}

/// Specifies one range of days or times to exclude from use for training an
/// anomaly detection model.
///
/// @nodoc
class Range {
  /// The end time of the range to exclude. The format is
  /// <code>yyyy-MM-dd'T'HH:mm:ss</code>. For example,
  /// <code>2019-07-01T23:59:59</code>.
  final DateTime endTime;

  /// The start time of the range to exclude. The format is
  /// <code>yyyy-MM-dd'T'HH:mm:ss</code>. For example,
  /// <code>2019-07-01T23:59:59</code>.
  final DateTime startTime;

  Range({
    required this.endTime,
    required this.startTime,
  });

  factory Range.fromJson(Map<String, dynamic> json) {
    return Range(
      endTime: nonNullableTimeStampFromJson(json['EndTime'] ?? 0),
      startTime: nonNullableTimeStampFromJson(json['StartTime'] ?? 0),
    );
  }

  Map<String, dynamic> toJson() {
    final endTime = this.endTime;
    final startTime = this.startTime;
    return {
      'EndTime': unixTimestampToJson(endTime),
      'StartTime': unixTimestampToJson(startTime),
    };
  }
}

/// Defines the schedule configuration for an alarm mute rule.
///
/// The rule contains a schedule that specifies when and how long alarms should
/// be muted. The schedule can be a recurring pattern using cron expressions or
/// a one-time mute window using at expressions.
///
/// @nodoc
class Rule {
  /// The schedule configuration that defines when the mute rule activates and how
  /// long it remains active.
  final Schedule schedule;

  Rule({
    required this.schedule,
  });

  factory Rule.fromJson(Map<String, dynamic> json) {
    return Rule(
      schedule: Schedule.fromJson((json['Schedule'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final schedule = this.schedule;
    return {
      'Schedule': schedule,
    };
  }
}

/// Specifies which alarms an alarm mute rule applies to.
///
/// You can target up to 100 specific alarms by name. When a mute rule is
/// active, the targeted alarms continue to evaluate metrics and transition
/// between states, but their configured actions are muted.
///
/// @nodoc
class MuteTargets {
  /// The list of alarm names that this mute rule targets. You can specify up to
  /// 100 alarm names.
  ///
  /// Each alarm name must be between 1 and 255 characters in length. The alarm
  /// names must match existing alarms in your Amazon Web Services account and
  /// region.
  final List<String> alarmNames;

  MuteTargets({
    required this.alarmNames,
  });

  factory MuteTargets.fromJson(Map<String, dynamic> json) {
    return MuteTargets(
      alarmNames: ((json['AlarmNames'] as List?) ?? const [])
          .nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final alarmNames = this.alarmNames;
    return {
      'AlarmNames': alarmNames,
    };
  }
}

/// Specifies when and how long an alarm mute rule is active.
///
/// The schedule uses either a cron expression for recurring mute windows or an
/// at expression for one-time mute windows. When the schedule activates, the
/// mute rule mutes alarm actions for the specified duration.
///
/// @nodoc
class Schedule {
  /// The length of time that alarms remain muted when the schedule activates. The
  /// duration must be between 1 and 50 characters in length.
  ///
  /// Specify the duration using ISO 8601 duration format with a minimum of 1
  /// minute (<code>PT1M</code>) and maximum of 15 days (<code>P15D</code>).
  ///
  /// Examples:
  ///
  /// <ul>
  /// <li>
  /// <code>PT4H</code> - 4 hours for weekly system maintenance
  /// </li>
  /// <li>
  /// <code>P2DT12H</code> - 2 days and 12 hours for weekend muting from Friday
  /// 6:00 PM to Monday 6:00 AM
  /// </li>
  /// <li>
  /// <code>PT6H</code> - 6 hours for monthly database maintenance
  /// </li>
  /// <li>
  /// <code>PT2H</code> - 2 hours for nightly backup operations
  /// </li>
  /// <li>
  /// <code>P7D</code> - 7 days for annual company shutdown
  /// </li>
  /// </ul>
  /// The duration begins when the schedule expression time is reached. For
  /// recurring schedules, the duration applies to each occurrence.
  final String duration;

  /// The schedule expression that defines when the mute rule activates. The
  /// expression must be between 1 and 256 characters in length.
  ///
  /// You can use one of two expression formats:
  ///
  /// <ul>
  /// <li>
  /// <b>Cron expressions</b> - For recurring mute windows. Format:
  /// <code>cron(Minutes Hours Day-of-month Month Day-of-week)</code>
  ///
  /// Examples:
  ///
  /// <ul>
  /// <li>
  /// <code>cron(0 2 * * *)</code> - Activates daily at 2:00 AM
  /// </li>
  /// <li>
  /// <code>cron(0 2 * * SUN)</code> - Activates every Sunday at 2:00 AM for
  /// weekly system maintenance
  /// </li>
  /// <li>
  /// <code>cron(0 1 1 * *)</code> - Activates on the first day of each month at
  /// 1:00 AM for monthly database maintenance
  /// </li>
  /// <li>
  /// <code>cron(0 18 * * FRI)</code> - Activates every Friday at 6:00 PM
  /// </li>
  /// <li>
  /// <code>cron(0 23 * * *)</code> - Activates every day at 11:00 PM during
  /// nightly backup operations
  /// </li>
  /// </ul>
  /// The characters <code>*</code>, <code>-</code>, and <code>,</code> are
  /// supported in all fields. English names can be used for the month (JAN-DEC)
  /// and day of week (SUN-SAT) fields.
  /// </li>
  /// <li>
  /// <b>At expressions</b> - For one-time mute windows. Format:
  /// <code>at(yyyy-MM-ddThh:mm)</code>
  ///
  /// Examples:
  ///
  /// <ul>
  /// <li>
  /// <code>at(2024-05-10T14:00)</code> - Activates once on May 10, 2024 at 2:00
  /// PM during an active incident response session
  /// </li>
  /// <li>
  /// <code>at(2024-12-23T00:00)</code> - Activates once on December 23, 2024 at
  /// midnight during annual company shutdown
  /// </li>
  /// </ul> </li>
  /// </ul>
  final String expression;

  /// The time zone to use when evaluating the schedule expression. The time zone
  /// must be between 1 and 50 characters in length.
  ///
  /// Specify the time zone using standard timezone identifiers (for example,
  /// <code>America/New_York</code>, <code>Europe/London</code>, or
  /// <code>Asia/Tokyo</code>).
  ///
  /// If you don't specify a time zone, UTC is used by default. The time zone
  /// affects how cron and at expressions are interpreted, as well as start and
  /// expire dates you specify
  ///
  /// Examples:
  ///
  /// <ul>
  /// <li>
  /// <code>America/New_York</code> - Eastern Time (US)
  /// </li>
  /// <li>
  /// <code>America/Los_Angeles</code> - Pacific Time (US)
  /// </li>
  /// <li>
  /// <code>Europe/London</code> - British Time
  /// </li>
  /// <li>
  /// <code>Asia/Tokyo</code> - Japan Standard Time
  /// </li>
  /// <li>
  /// <code>UTC</code> - Coordinated Universal Time
  /// </li>
  /// </ul>
  final String? timezone;

  Schedule({
    required this.duration,
    required this.expression,
    this.timezone,
  });

  factory Schedule.fromJson(Map<String, dynamic> json) {
    return Schedule(
      duration: (json['Duration'] as String?) ?? '',
      expression: (json['Expression'] as String?) ?? '',
      timezone: json['Timezone'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final duration = this.duration;
    final expression = this.expression;
    final timezone = this.timezone;
    return {
      'Duration': duration,
      'Expression': expression,
      if (timezone != null) 'Timezone': timezone,
    };
  }
}

/// This structure contains the configuration information about one metric
/// stream.
///
/// @nodoc
class MetricStreamEntry {
  /// The ARN of the metric stream.
  final String? arn;

  /// The date that the metric stream was originally created.
  final DateTime? creationDate;

  /// The ARN of the Kinesis Firehose devlivery stream that is used for this
  /// metric stream.
  final String? firehoseArn;

  /// The date that the configuration of this metric stream was most recently
  /// updated.
  final DateTime? lastUpdateDate;

  /// The name of the metric stream.
  final String? name;

  /// The output format of this metric stream. Valid values are <code>json</code>,
  /// <code>opentelemetry1.0</code>, and <code>opentelemetry0.7</code>.
  final MetricStreamOutputFormat? outputFormat;

  /// The current state of this stream. Valid values are <code>running</code> and
  /// <code>stopped</code>.
  final String? state;

  MetricStreamEntry({
    this.arn,
    this.creationDate,
    this.firehoseArn,
    this.lastUpdateDate,
    this.name,
    this.outputFormat,
    this.state,
  });

  factory MetricStreamEntry.fromJson(Map<String, dynamic> json) {
    return MetricStreamEntry(
      arn: json['Arn'] as String?,
      creationDate: timeStampFromJson(json['CreationDate']),
      firehoseArn: json['FirehoseArn'] as String?,
      lastUpdateDate: timeStampFromJson(json['LastUpdateDate']),
      name: json['Name'] as String?,
      outputFormat: (json['OutputFormat'] as String?)
          ?.let(MetricStreamOutputFormat.fromString),
      state: json['State'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final creationDate = this.creationDate;
    final firehoseArn = this.firehoseArn;
    final lastUpdateDate = this.lastUpdateDate;
    final name = this.name;
    final outputFormat = this.outputFormat;
    final state = this.state;
    return {
      if (arn != null) 'Arn': arn,
      if (creationDate != null)
        'CreationDate': unixTimestampToJson(creationDate),
      if (firehoseArn != null) 'FirehoseArn': firehoseArn,
      if (lastUpdateDate != null)
        'LastUpdateDate': unixTimestampToJson(lastUpdateDate),
      if (name != null) 'Name': name,
      if (outputFormat != null) 'OutputFormat': outputFormat.value,
      if (state != null) 'State': state,
    };
  }
}

/// @nodoc
class RecentlyActive {
  static const pt3h = RecentlyActive._('PT3H');

  final String value;

  const RecentlyActive._(this.value);

  static const values = [pt3h];

  static RecentlyActive fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => RecentlyActive._(value));

  @override
  bool operator ==(other) => other is RecentlyActive && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Represents filters for a dimension.
///
/// @nodoc
class DimensionFilter {
  /// The dimension name to be matched.
  final String name;

  /// The value of the dimension to be matched.
  final String? value;

  DimensionFilter({
    required this.name,
    this.value,
  });

  Map<String, dynamic> toJson() {
    final name = this.name;
    final value = this.value;
    return {
      'Name': name,
      if (value != null) 'Value': value,
    };
  }
}

/// Contains information about managed Contributor Insights rules, as returned
/// by <code>ListManagedInsightRules</code>.
///
/// @nodoc
class ManagedRuleDescription {
  /// If a managed rule is enabled, this is the ARN for the related Amazon Web
  /// Services resource.
  final String? resourceARN;

  /// Describes the state of a managed rule. If present, it contains information
  /// about the Contributor Insights rule that contains information about the
  /// related Amazon Web Services resource.
  final ManagedRuleState? ruleState;

  /// The template name for the managed rule. Used to enable managed rules using
  /// <code>PutManagedInsightRules</code>.
  final String? templateName;

  ManagedRuleDescription({
    this.resourceARN,
    this.ruleState,
    this.templateName,
  });

  factory ManagedRuleDescription.fromJson(Map<String, dynamic> json) {
    return ManagedRuleDescription(
      resourceARN: json['ResourceARN'] as String?,
      ruleState: json['RuleState'] != null
          ? ManagedRuleState.fromJson(json['RuleState'] as Map<String, dynamic>)
          : null,
      templateName: json['TemplateName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final resourceARN = this.resourceARN;
    final ruleState = this.ruleState;
    final templateName = this.templateName;
    return {
      if (resourceARN != null) 'ResourceARN': resourceARN,
      if (ruleState != null) 'RuleState': ruleState,
      if (templateName != null) 'TemplateName': templateName,
    };
  }
}

/// The status of a managed Contributor Insights rule.
///
/// @nodoc
class ManagedRuleState {
  /// The name of the Contributor Insights rule that contains data for the
  /// specified Amazon Web Services resource.
  final String ruleName;

  /// Indicates whether the rule is enabled or disabled.
  final String state;

  ManagedRuleState({
    required this.ruleName,
    required this.state,
  });

  factory ManagedRuleState.fromJson(Map<String, dynamic> json) {
    return ManagedRuleState(
      ruleName: (json['RuleName'] as String?) ?? '',
      state: (json['State'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final ruleName = this.ruleName;
    final state = this.state;
    return {
      'RuleName': ruleName,
      'State': state,
    };
  }
}

/// Represents a specific dashboard.
///
/// @nodoc
class DashboardEntry {
  /// The Amazon Resource Name (ARN) of the dashboard.
  final String? dashboardArn;

  /// The name of the dashboard.
  final String? dashboardName;

  /// The time stamp of when the dashboard was last modified, either by an API
  /// call or through the console. This number is expressed as the number of
  /// milliseconds since Jan 1, 1970 00:00:00 UTC.
  final DateTime? lastModified;

  /// The size of the dashboard, in bytes.
  final int? size;

  DashboardEntry({
    this.dashboardArn,
    this.dashboardName,
    this.lastModified,
    this.size,
  });

  factory DashboardEntry.fromJson(Map<String, dynamic> json) {
    return DashboardEntry(
      dashboardArn: json['DashboardArn'] as String?,
      dashboardName: json['DashboardName'] as String?,
      lastModified: timeStampFromJson(json['LastModified']),
      size: json['Size'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final dashboardArn = this.dashboardArn;
    final dashboardName = this.dashboardName;
    final lastModified = this.lastModified;
    final size = this.size;
    return {
      if (dashboardArn != null) 'DashboardArn': dashboardArn,
      if (dashboardName != null) 'DashboardName': dashboardName,
      if (lastModified != null)
        'LastModified': unixTimestampToJson(lastModified),
      if (size != null) 'Size': size,
    };
  }
}

/// Summary information about an alarm mute rule, including its name, status,
/// and configuration details.
///
/// @nodoc
class AlarmMuteRuleSummary {
  /// The Amazon Resource Name (ARN) of the alarm mute rule.
  final String? alarmMuteRuleArn;

  /// The date and time when the mute rule expires and is no longer evaluated.
  /// This field is only present if an expiration date was configured.
  final DateTime? expireDate;

  /// The date and time when the mute rule was last updated.
  final DateTime? lastUpdatedTimestamp;

  /// Indicates whether the mute rule is one-time or recurring. Valid values are
  /// <code>ONE_TIME</code> or <code>RECURRING</code>.
  final String? muteType;

  /// The current status of the alarm mute rule. Valid values are
  /// <code>SCHEDULED</code>, <code>ACTIVE</code>, or <code>EXPIRED</code>.
  final AlarmMuteRuleStatus? status;

  AlarmMuteRuleSummary({
    this.alarmMuteRuleArn,
    this.expireDate,
    this.lastUpdatedTimestamp,
    this.muteType,
    this.status,
  });

  factory AlarmMuteRuleSummary.fromJson(Map<String, dynamic> json) {
    return AlarmMuteRuleSummary(
      alarmMuteRuleArn: json['AlarmMuteRuleArn'] as String?,
      expireDate: timeStampFromJson(json['ExpireDate']),
      lastUpdatedTimestamp: timeStampFromJson(json['LastUpdatedTimestamp']),
      muteType: json['MuteType'] as String?,
      status: (json['Status'] as String?)?.let(AlarmMuteRuleStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final alarmMuteRuleArn = this.alarmMuteRuleArn;
    final expireDate = this.expireDate;
    final lastUpdatedTimestamp = this.lastUpdatedTimestamp;
    final muteType = this.muteType;
    final status = this.status;
    return {
      if (alarmMuteRuleArn != null) 'AlarmMuteRuleArn': alarmMuteRuleArn,
      if (expireDate != null) 'ExpireDate': unixTimestampToJson(expireDate),
      if (lastUpdatedTimestamp != null)
        'LastUpdatedTimestamp': unixTimestampToJson(lastUpdatedTimestamp),
      if (muteType != null) 'MuteType': muteType,
      if (status != null) 'Status': status.value,
    };
  }
}

/// @nodoc
class AlarmMuteRuleStatus {
  static const scheduled = AlarmMuteRuleStatus._('SCHEDULED');
  static const active = AlarmMuteRuleStatus._('ACTIVE');
  static const expired = AlarmMuteRuleStatus._('EXPIRED');

  final String value;

  const AlarmMuteRuleStatus._(this.value);

  static const values = [scheduled, active, expired];

  static AlarmMuteRuleStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AlarmMuteRuleStatus._(value));

  @override
  bool operator ==(other) =>
      other is AlarmMuteRuleStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The status of OTel enrichment for the account.
///
/// @nodoc
class OTelEnrichmentStatus {
  static const running = OTelEnrichmentStatus._('Running');
  static const stopped = OTelEnrichmentStatus._('Stopped');

  final String value;

  const OTelEnrichmentStatus._(this.value);

  static const values = [running, stopped];

  static OTelEnrichmentStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => OTelEnrichmentStatus._(value));

  @override
  bool operator ==(other) =>
      other is OTelEnrichmentStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Encapsulates the statistical data that CloudWatch computes from metric data.
///
/// @nodoc
class Datapoint {
  /// The average of the metric values that correspond to the data point.
  final double? average;

  /// The percentile statistic for the data point.
  final Map<String, double>? extendedStatistics;

  /// The maximum metric value for the data point.
  final double? maximum;

  /// The minimum metric value for the data point.
  final double? minimum;

  /// The number of metric values that contributed to the aggregate value of this
  /// data point.
  final double? sampleCount;

  /// The sum of the metric values for the data point.
  final double? sum;

  /// The time stamp used for the data point.
  final DateTime? timestamp;

  /// The standard unit for the data point.
  final StandardUnit? unit;

  Datapoint({
    this.average,
    this.extendedStatistics,
    this.maximum,
    this.minimum,
    this.sampleCount,
    this.sum,
    this.timestamp,
    this.unit,
  });

  factory Datapoint.fromJson(Map<String, dynamic> json) {
    return Datapoint(
      average: _s.parseJsonDouble(json['Average']),
      extendedStatistics: (json['ExtendedStatistics'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, _s.parseJsonDouble(e)!)),
      maximum: _s.parseJsonDouble(json['Maximum']),
      minimum: _s.parseJsonDouble(json['Minimum']),
      sampleCount: _s.parseJsonDouble(json['SampleCount']),
      sum: _s.parseJsonDouble(json['Sum']),
      timestamp: timeStampFromJson(json['Timestamp']),
      unit: (json['Unit'] as String?)?.let(StandardUnit.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final average = this.average;
    final extendedStatistics = this.extendedStatistics;
    final maximum = this.maximum;
    final minimum = this.minimum;
    final sampleCount = this.sampleCount;
    final sum = this.sum;
    final timestamp = this.timestamp;
    final unit = this.unit;
    return {
      if (average != null) 'Average': _s.encodeJsonDouble(average),
      if (extendedStatistics != null)
        'ExtendedStatistics': extendedStatistics
            .map((k, e) => MapEntry(k, _s.encodeJsonDouble(e))),
      if (maximum != null) 'Maximum': _s.encodeJsonDouble(maximum),
      if (minimum != null) 'Minimum': _s.encodeJsonDouble(minimum),
      if (sampleCount != null) 'SampleCount': _s.encodeJsonDouble(sampleCount),
      if (sum != null) 'Sum': _s.encodeJsonDouble(sum),
      if (timestamp != null) 'Timestamp': unixTimestampToJson(timestamp),
      if (unit != null) 'Unit': unit.value,
    };
  }
}

/// A message returned by the <code>GetMetricData</code>API, including a code
/// and a description.
///
/// If a cross-Region <code>GetMetricData</code> operation fails with a code of
/// <code>Forbidden</code> and a value of <code>Authentication too complex to
/// retrieve cross region data</code>, you can correct the problem by running
/// the <code>GetMetricData</code> operation in the same Region where the metric
/// data is.
///
/// @nodoc
class MessageData {
  /// The error code or status code associated with the message.
  final String? code;

  /// The message text.
  final String? value;

  MessageData({
    this.code,
    this.value,
  });

  factory MessageData.fromJson(Map<String, dynamic> json) {
    return MessageData(
      code: json['Code'] as String?,
      value: json['Value'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final code = this.code;
    final value = this.value;
    return {
      if (code != null) 'Code': code,
      if (value != null) 'Value': value,
    };
  }
}

/// A <code>GetMetricData</code> call returns an array of
/// <code>MetricDataResult</code> structures. Each of these structures includes
/// the data points for that metric, along with the timestamps of those data
/// points and other identifying information.
///
/// @nodoc
class MetricDataResult {
  /// The short name you specified to represent this metric.
  final String? id;

  /// The human-readable label associated with the data.
  final String? label;

  /// A list of messages with additional information about the data returned.
  final List<MessageData>? messages;

  /// The status of the returned data. <code>Complete</code> indicates that all
  /// data points in the requested time range were returned.
  /// <code>PartialData</code> means that an incomplete set of data points were
  /// returned. You can use the <code>NextToken</code> value that was returned and
  /// repeat your request to get more data points. <code>NextToken</code> is not
  /// returned if you are performing a math expression. <code>InternalError</code>
  /// indicates that an error occurred. Retry your request using
  /// <code>NextToken</code>, if present.
  final StatusCode? statusCode;

  /// The timestamps for the data points, formatted in Unix timestamp format. The
  /// number of timestamps always matches the number of values and the value for
  /// Timestamps\[x\] is Values\[x\].
  final List<DateTime>? timestamps;

  /// The data points for the metric corresponding to <code>Timestamps</code>. The
  /// number of values always matches the number of timestamps and the timestamp
  /// for Values\[x\] is Timestamps\[x\].
  final List<double>? values;

  MetricDataResult({
    this.id,
    this.label,
    this.messages,
    this.statusCode,
    this.timestamps,
    this.values,
  });

  factory MetricDataResult.fromJson(Map<String, dynamic> json) {
    return MetricDataResult(
      id: json['Id'] as String?,
      label: json['Label'] as String?,
      messages: (json['Messages'] as List?)
          ?.nonNulls
          .map((e) => MessageData.fromJson(e as Map<String, dynamic>))
          .toList(),
      statusCode: (json['StatusCode'] as String?)?.let(StatusCode.fromString),
      timestamps: (json['Timestamps'] as List?)
          ?.nonNulls
          .map(nonNullableTimeStampFromJson)
          .toList(),
      values: (json['Values'] as List?)
          ?.nonNulls
          .map((e) => _s.parseJsonDouble(e)!)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    final label = this.label;
    final messages = this.messages;
    final statusCode = this.statusCode;
    final timestamps = this.timestamps;
    final values = this.values;
    return {
      if (id != null) 'Id': id,
      if (label != null) 'Label': label,
      if (messages != null) 'Messages': messages,
      if (statusCode != null) 'StatusCode': statusCode.value,
      if (timestamps != null)
        'Timestamps': timestamps.map(unixTimestampToJson).toList(),
      if (values != null) 'Values': values.map(_s.encodeJsonDouble).toList(),
    };
  }
}

/// @nodoc
class StatusCode {
  static const complete = StatusCode._('Complete');
  static const internalError = StatusCode._('InternalError');
  static const partialData = StatusCode._('PartialData');
  static const forbidden = StatusCode._('Forbidden');

  final String value;

  const StatusCode._(this.value);

  static const values = [complete, internalError, partialData, forbidden];

  static StatusCode fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => StatusCode._(value));

  @override
  bool operator ==(other) => other is StatusCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ScanBy {
  static const timestampDescending = ScanBy._('TimestampDescending');
  static const timestampAscending = ScanBy._('TimestampAscending');

  final String value;

  const ScanBy._(this.value);

  static const values = [timestampDescending, timestampAscending];

  static ScanBy fromString(String value) =>
      values.firstWhere((e) => e.value == value, orElse: () => ScanBy._(value));

  @override
  bool operator ==(other) => other is ScanBy && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// This structure includes the <code>Timezone</code> parameter, which you can
/// use to specify your time zone so that the labels that are associated with
/// returned metrics display the correct time for your time zone.
///
/// The <code>Timezone</code> value affects a label only if you have a
/// time-based dynamic expression in the label. For more information about
/// dynamic expressions in labels, see <a
/// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/graph-dynamic-labels.html">Using
/// Dynamic Labels</a>.
///
/// @nodoc
class LabelOptions {
  /// The time zone to use for metric data return in this operation. The format is
  /// <code>+</code> or <code>-</code> followed by four digits. The first two
  /// digits indicate the number of hours ahead or behind of UTC, and the final
  /// two digits are the number of minutes. For example, +0130 indicates a time
  /// zone that is 1 hour and 30 minutes ahead of UTC. The default is +0000.
  final String? timezone;

  LabelOptions({
    this.timezone,
  });

  Map<String, dynamic> toJson() {
    final timezone = this.timezone;
    return {
      if (timezone != null) 'Timezone': timezone,
    };
  }
}

/// One data point from the metric time series returned in a Contributor
/// Insights rule report.
///
/// For more information, see <a
/// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetInsightRuleReport.html">GetInsightRuleReport</a>.
///
/// @nodoc
class InsightRuleMetricDatapoint {
  /// The timestamp of the data point.
  final DateTime timestamp;

  /// The average value from all contributors during the time period represented
  /// by that data point.
  ///
  /// This statistic is returned only if you included it in the
  /// <code>Metrics</code> array in your request.
  final double? average;

  /// The maximum value provided by one contributor during this timestamp. Each
  /// timestamp is evaluated separately, so the identity of the max contributor
  /// could be different for each timestamp.
  ///
  /// This statistic is returned only if you included it in the
  /// <code>Metrics</code> array in your request.
  final double? maxContributorValue;

  /// The maximum value from a single occurence from a single contributor during
  /// the time period represented by that data point.
  ///
  /// This statistic is returned only if you included it in the
  /// <code>Metrics</code> array in your request.
  final double? maximum;

  /// The minimum value from a single contributor during the time period
  /// represented by that data point.
  ///
  /// This statistic is returned only if you included it in the
  /// <code>Metrics</code> array in your request.
  final double? minimum;

  /// The number of occurrences that matched the rule during this data point.
  ///
  /// This statistic is returned only if you included it in the
  /// <code>Metrics</code> array in your request.
  final double? sampleCount;

  /// The sum of the values from all contributors during the time period
  /// represented by that data point.
  ///
  /// This statistic is returned only if you included it in the
  /// <code>Metrics</code> array in your request.
  final double? sum;

  /// The number of unique contributors who published data during this timestamp.
  ///
  /// This statistic is returned only if you included it in the
  /// <code>Metrics</code> array in your request.
  final double? uniqueContributors;

  InsightRuleMetricDatapoint({
    required this.timestamp,
    this.average,
    this.maxContributorValue,
    this.maximum,
    this.minimum,
    this.sampleCount,
    this.sum,
    this.uniqueContributors,
  });

  factory InsightRuleMetricDatapoint.fromJson(Map<String, dynamic> json) {
    return InsightRuleMetricDatapoint(
      timestamp: nonNullableTimeStampFromJson(json['Timestamp'] ?? 0),
      average: _s.parseJsonDouble(json['Average']),
      maxContributorValue: _s.parseJsonDouble(json['MaxContributorValue']),
      maximum: _s.parseJsonDouble(json['Maximum']),
      minimum: _s.parseJsonDouble(json['Minimum']),
      sampleCount: _s.parseJsonDouble(json['SampleCount']),
      sum: _s.parseJsonDouble(json['Sum']),
      uniqueContributors: _s.parseJsonDouble(json['UniqueContributors']),
    );
  }

  Map<String, dynamic> toJson() {
    final timestamp = this.timestamp;
    final average = this.average;
    final maxContributorValue = this.maxContributorValue;
    final maximum = this.maximum;
    final minimum = this.minimum;
    final sampleCount = this.sampleCount;
    final sum = this.sum;
    final uniqueContributors = this.uniqueContributors;
    return {
      'Timestamp': unixTimestampToJson(timestamp),
      if (average != null) 'Average': _s.encodeJsonDouble(average),
      if (maxContributorValue != null)
        'MaxContributorValue': _s.encodeJsonDouble(maxContributorValue),
      if (maximum != null) 'Maximum': _s.encodeJsonDouble(maximum),
      if (minimum != null) 'Minimum': _s.encodeJsonDouble(minimum),
      if (sampleCount != null) 'SampleCount': _s.encodeJsonDouble(sampleCount),
      if (sum != null) 'Sum': _s.encodeJsonDouble(sum),
      if (uniqueContributors != null)
        'UniqueContributors': _s.encodeJsonDouble(uniqueContributors),
    };
  }
}

/// One of the unique contributors found by a Contributor Insights rule. If the
/// rule contains multiple keys, then a unique contributor is a unique
/// combination of values from all the keys in the rule.
///
/// If the rule contains a single key, then each unique contributor is each
/// unique value for this key.
///
/// For more information, see <a
/// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetInsightRuleReport.html">GetInsightRuleReport</a>.
///
/// @nodoc
class InsightRuleContributor {
  /// An approximation of the aggregate value that comes from this contributor.
  final double approximateAggregateValue;

  /// An array of the data points where this contributor is present. Only the data
  /// points when this contributor appeared are included in the array.
  final List<InsightRuleContributorDatapoint> datapoints;

  /// One of the log entry field keywords that is used to define contributors for
  /// this rule.
  final List<String> keys;

  InsightRuleContributor({
    required this.approximateAggregateValue,
    required this.datapoints,
    required this.keys,
  });

  factory InsightRuleContributor.fromJson(Map<String, dynamic> json) {
    return InsightRuleContributor(
      approximateAggregateValue:
          _s.parseJsonDouble(json['ApproximateAggregateValue']) ?? 0,
      datapoints: ((json['Datapoints'] as List?) ?? const [])
          .nonNulls
          .map((e) => InsightRuleContributorDatapoint.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      keys: ((json['Keys'] as List?) ?? const [])
          .nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final approximateAggregateValue = this.approximateAggregateValue;
    final datapoints = this.datapoints;
    final keys = this.keys;
    return {
      'ApproximateAggregateValue':
          _s.encodeJsonDouble(approximateAggregateValue),
      'Datapoints': datapoints,
      'Keys': keys,
    };
  }
}

/// One data point related to one contributor.
///
/// For more information, see <a
/// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_GetInsightRuleReport.html">GetInsightRuleReport</a>
/// and <a
/// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_InsightRuleContributor.html">InsightRuleContributor</a>.
///
/// @nodoc
class InsightRuleContributorDatapoint {
  /// The approximate value that this contributor added during this timestamp.
  final double approximateValue;

  /// The timestamp of the data point.
  final DateTime timestamp;

  InsightRuleContributorDatapoint({
    required this.approximateValue,
    required this.timestamp,
  });

  factory InsightRuleContributorDatapoint.fromJson(Map<String, dynamic> json) {
    return InsightRuleContributorDatapoint(
      approximateValue: _s.parseJsonDouble(json['ApproximateValue']) ?? 0,
      timestamp: nonNullableTimeStampFromJson(json['Timestamp'] ?? 0),
    );
  }

  Map<String, dynamic> toJson() {
    final approximateValue = this.approximateValue;
    final timestamp = this.timestamp;
    return {
      'ApproximateValue': _s.encodeJsonDouble(approximateValue),
      'Timestamp': unixTimestampToJson(timestamp),
    };
  }
}

/// This structure contains the definition for a Contributor Insights rule. For
/// more information about this rule, see<a
/// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/ContributorInsights.html">
/// Using Constributor Insights to analyze high-cardinality data</a> in the
/// <i>Amazon CloudWatch User Guide</i>.
///
/// @nodoc
class InsightRule {
  /// The definition of the rule, as a JSON object. The definition contains the
  /// keywords used to define contributors, the value to aggregate on if this rule
  /// returns a sum instead of a count, and the filters. For details on the valid
  /// syntax, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/ContributorInsights-RuleSyntax.html">Contributor
  /// Insights Rule Syntax</a>.
  final String definition;

  /// The name of the rule.
  final String name;

  /// For rules that you create, this is always <code>{"Name":
  /// "CloudWatchLogRule", "Version": 1}</code>. For managed rules, this is
  /// <code>{"Name": "ServiceLogRule", "Version": 1}</code>
  final String schema;

  /// Indicates whether the rule is enabled or disabled.
  final String state;

  /// Displays whether the rule is evaluated on the transformed versions of logs,
  /// for log groups that have <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation.html">Log
  /// transformation</a> enabled. If this is <code>false</code>, log events are
  /// evaluated before they are transformed.
  final bool? applyOnTransformedLogs;

  /// An optional built-in rule that Amazon Web Services manages.
  final bool? managedRule;

  InsightRule({
    required this.definition,
    required this.name,
    required this.schema,
    required this.state,
    this.applyOnTransformedLogs,
    this.managedRule,
  });

  factory InsightRule.fromJson(Map<String, dynamic> json) {
    return InsightRule(
      definition: (json['Definition'] as String?) ?? '',
      name: (json['Name'] as String?) ?? '',
      schema: (json['Schema'] as String?) ?? '',
      state: (json['State'] as String?) ?? '',
      applyOnTransformedLogs: json['ApplyOnTransformedLogs'] as bool?,
      managedRule: json['ManagedRule'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final definition = this.definition;
    final name = this.name;
    final schema = this.schema;
    final state = this.state;
    final applyOnTransformedLogs = this.applyOnTransformedLogs;
    final managedRule = this.managedRule;
    return {
      'Definition': definition,
      'Name': name,
      'Schema': schema,
      'State': state,
      if (applyOnTransformedLogs != null)
        'ApplyOnTransformedLogs': applyOnTransformedLogs,
      if (managedRule != null) 'ManagedRule': managedRule,
    };
  }
}

/// An anomaly detection model associated with a particular CloudWatch metric,
/// statistic, or metric math expression. You can use the model to display a
/// band of expected, normal values when the metric is graphed.
///
/// If you have enabled unified cross-account observability, and this account is
/// a monitoring account, the metric can be in the same account or a source
/// account.
///
/// @nodoc
class AnomalyDetector {
  /// The unique identifier of the anomaly detector.
  /// <note>
  /// The identifier does not restrict access to a specific anomaly detector in an
  /// IAM policy. Permissions for anomaly detector operations apply to all anomaly
  /// detectors in the account.
  /// </note>
  final String? anomalyDetectorId;

  /// The configuration specifies details about how the anomaly detection model is
  /// to be trained, including time ranges to exclude from use for training the
  /// model, and the time zone to use for the metric.
  final AnomalyDetectorConfiguration? configuration;

  /// The metric dimensions associated with the anomaly detection model.
  final List<Dimension>? dimensions;

  /// This object includes parameters that you can use to provide information
  /// about your metric to CloudWatch to help it build more accurate anomaly
  /// detection models. Currently, it includes the <code>PeriodicSpikes</code>
  /// parameter.
  final MetricCharacteristics? metricCharacteristics;

  /// The CloudWatch metric math expression for this anomaly detector.
  final MetricMathAnomalyDetector? metricMathAnomalyDetector;

  /// The name of the metric associated with the anomaly detection model.
  final String? metricName;

  /// The namespace of the metric associated with the anomaly detection model.
  final String? namespace;

  /// The CloudWatch metric and statistic for this anomaly detector.
  final SingleMetricAnomalyDetector? singleMetricAnomalyDetector;

  /// The statistic associated with the anomaly detection model.
  final String? stat;

  /// The current status of the anomaly detector's training.
  final AnomalyDetectorStateValue? stateValue;

  AnomalyDetector({
    this.anomalyDetectorId,
    this.configuration,
    this.dimensions,
    this.metricCharacteristics,
    this.metricMathAnomalyDetector,
    this.metricName,
    this.namespace,
    this.singleMetricAnomalyDetector,
    this.stat,
    this.stateValue,
  });

  factory AnomalyDetector.fromJson(Map<String, dynamic> json) {
    return AnomalyDetector(
      anomalyDetectorId: json['AnomalyDetectorId'] as String?,
      configuration: json['Configuration'] != null
          ? AnomalyDetectorConfiguration.fromJson(
              json['Configuration'] as Map<String, dynamic>)
          : null,
      dimensions: (json['Dimensions'] as List?)
          ?.nonNulls
          .map((e) => Dimension.fromJson(e as Map<String, dynamic>))
          .toList(),
      metricCharacteristics: json['MetricCharacteristics'] != null
          ? MetricCharacteristics.fromJson(
              json['MetricCharacteristics'] as Map<String, dynamic>)
          : null,
      metricMathAnomalyDetector: json['MetricMathAnomalyDetector'] != null
          ? MetricMathAnomalyDetector.fromJson(
              json['MetricMathAnomalyDetector'] as Map<String, dynamic>)
          : null,
      metricName: json['MetricName'] as String?,
      namespace: json['Namespace'] as String?,
      singleMetricAnomalyDetector: json['SingleMetricAnomalyDetector'] != null
          ? SingleMetricAnomalyDetector.fromJson(
              json['SingleMetricAnomalyDetector'] as Map<String, dynamic>)
          : null,
      stat: json['Stat'] as String?,
      stateValue: (json['StateValue'] as String?)
          ?.let(AnomalyDetectorStateValue.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final anomalyDetectorId = this.anomalyDetectorId;
    final configuration = this.configuration;
    final dimensions = this.dimensions;
    final metricCharacteristics = this.metricCharacteristics;
    final metricMathAnomalyDetector = this.metricMathAnomalyDetector;
    final metricName = this.metricName;
    final namespace = this.namespace;
    final singleMetricAnomalyDetector = this.singleMetricAnomalyDetector;
    final stat = this.stat;
    final stateValue = this.stateValue;
    return {
      if (anomalyDetectorId != null) 'AnomalyDetectorId': anomalyDetectorId,
      if (configuration != null) 'Configuration': configuration,
      if (dimensions != null) 'Dimensions': dimensions,
      if (metricCharacteristics != null)
        'MetricCharacteristics': metricCharacteristics,
      if (metricMathAnomalyDetector != null)
        'MetricMathAnomalyDetector': metricMathAnomalyDetector,
      if (metricName != null) 'MetricName': metricName,
      if (namespace != null) 'Namespace': namespace,
      if (singleMetricAnomalyDetector != null)
        'SingleMetricAnomalyDetector': singleMetricAnomalyDetector,
      if (stat != null) 'Stat': stat,
      if (stateValue != null) 'StateValue': stateValue.value,
    };
  }
}

/// @nodoc
class AnomalyDetectorStateValue {
  static const pendingTraining =
      AnomalyDetectorStateValue._('PENDING_TRAINING');
  static const trainedInsufficientData =
      AnomalyDetectorStateValue._('TRAINED_INSUFFICIENT_DATA');
  static const trained = AnomalyDetectorStateValue._('TRAINED');

  final String value;

  const AnomalyDetectorStateValue._(this.value);

  static const values = [pendingTraining, trainedInsufficientData, trained];

  static AnomalyDetectorStateValue fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AnomalyDetectorStateValue._(value));

  @override
  bool operator ==(other) =>
      other is AnomalyDetectorStateValue && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class AnomalyDetectorType {
  static const singleMetric = AnomalyDetectorType._('SINGLE_METRIC');
  static const metricMath = AnomalyDetectorType._('METRIC_MATH');

  final String value;

  const AnomalyDetectorType._(this.value);

  static const values = [singleMetric, metricMath];

  static AnomalyDetectorType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AnomalyDetectorType._(value));

  @override
  bool operator ==(other) =>
      other is AnomalyDetectorType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The details about a metric alarm.
///
/// @nodoc
class MetricAlarm {
  /// Indicates whether actions should be executed during any changes to the alarm
  /// state.
  final bool? actionsEnabled;

  /// The actions to execute when this alarm transitions to the <code>ALARM</code>
  /// state from any other state. Each action is specified as an Amazon Resource
  /// Name (ARN).
  final List<String>? alarmActions;

  /// The Amazon Resource Name (ARN) of the alarm.
  final String? alarmArn;

  /// The time stamp of the last update to the alarm configuration.
  final DateTime? alarmConfigurationUpdatedTimestamp;

  /// The description of the alarm.
  final String? alarmDescription;

  /// The name of the alarm.
  final String? alarmName;

  /// The arithmetic operation to use when comparing the specified statistic and
  /// threshold. The specified statistic value is used as the first operand.
  final ComparisonOperator? comparisonOperator;

  /// The number of data points that must be breaching to trigger the alarm.
  final int? datapointsToAlarm;

  /// The dimensions for the metric associated with the alarm.
  final List<Dimension>? dimensions;

  /// Used only for alarms based on percentiles. If <code>ignore</code>, the alarm
  /// state does not change during periods with too few data points to be
  /// statistically significant. If <code>evaluate</code> or this parameter is not
  /// used, the alarm is always evaluated and possibly changes state no matter how
  /// many data points are available.
  final String? evaluateLowSampleCountPercentile;

  /// The evaluation criteria for the alarm.
  final EvaluationCriteria? evaluationCriteria;

  /// The frequency, in seconds, at which the alarm is evaluated.
  final int? evaluationInterval;

  /// The number of periods over which data is compared to the specified
  /// threshold.
  final int? evaluationPeriods;

  /// If the value of this field is <code>PARTIAL_DATA</code>, it indicates that
  /// not all the available data was able to be retrieved due to quota
  /// limitations. For more information, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/Create_Metrics_Insights_Alarm.html">Create
  /// alarms on Metrics Insights queries</a>.
  ///
  /// If the value of this field is <code>EVALUATION_ERROR</code>, it indicates
  /// configuration errors in alarm setup that require review and correction.
  /// Refer to StateReason field of the alarm for more details.
  ///
  /// If the value of this field is <code>EVALUATION_FAILURE</code>, it indicates
  /// temporary CloudWatch issues. We recommend manual monitoring until the issue
  /// is resolved
  final EvaluationState? evaluationState;

  /// The evaluation window that the alarm uses to select the range of metric data
  /// that it evaluates. This is either a sliding window or a wall clock window.
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/alarm-evaluation-window.html">Alarm
  /// evaluation windows</a> in the <i>CloudWatch User Guide</i>.
  final EvaluationWindow? evaluationWindow;

  /// The percentile statistic for the metric associated with the alarm. Specify a
  /// value between p0.0 and p100.
  final String? extendedStatistic;

  /// The actions to execute when this alarm transitions to the
  /// <code>INSUFFICIENT_DATA</code> state from any other state. Each action is
  /// specified as an Amazon Resource Name (ARN).
  final List<String>? insufficientDataActions;

  /// The name of the metric associated with the alarm, if this is an alarm based
  /// on a single metric.
  final String? metricName;

  /// An array of MetricDataQuery structures, used in an alarm based on a metric
  /// math expression. Each structure either retrieves a metric or performs a math
  /// expression. One item in the Metrics array is the math expression that the
  /// alarm watches. This expression by designated by having
  /// <code>ReturnData</code> set to true.
  final List<MetricDataQuery>? metrics;

  /// The namespace of the metric associated with the alarm.
  final String? namespace;

  /// The actions to execute when this alarm transitions to the <code>OK</code>
  /// state from any other state. Each action is specified as an Amazon Resource
  /// Name (ARN).
  final List<String>? oKActions;

  /// The period, in seconds, over which the statistic is applied.
  final int? period;

  /// An explanation for the alarm state, in text format.
  final String? stateReason;

  /// An explanation for the alarm state, in JSON format.
  final String? stateReasonData;

  /// The date and time that the alarm's <code>StateValue</code> most recently
  /// changed.
  final DateTime? stateTransitionedTimestamp;

  /// The time stamp of the last update to the value of either the
  /// <code>StateValue</code> or <code>EvaluationState</code> parameters.
  final DateTime? stateUpdatedTimestamp;

  /// The state value for the alarm.
  final StateValue? stateValue;

  /// The statistic for the metric associated with the alarm, other than
  /// percentile. For percentile statistics, use <code>ExtendedStatistic</code>.
  final Statistic? statistic;

  /// The value to compare with the specified statistic.
  final double? threshold;

  /// In an alarm based on an anomaly detection model, this is the ID of the
  /// <code>ANOMALY_DETECTION_BAND</code> function used as the threshold for the
  /// alarm.
  final String? thresholdMetricId;

  /// Sets how this alarm is to handle missing data points. The valid values are
  /// <code>breaching</code>, <code>notBreaching</code>, <code>ignore</code>, and
  /// <code>missing</code>. For more information, see <a
  /// href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/AlarmThatSendsEmail.html#alarms-and-missing-data">Configuring
  /// how CloudWatch alarms treat missing data</a>.
  ///
  /// If this parameter is omitted, the default behavior of <code>missing</code>
  /// is used.
  /// <note>
  /// This parameter is not applicable to PromQL alarms.
  /// </note>
  final String? treatMissingData;

  /// The unit of the metric associated with the alarm.
  final StandardUnit? unit;

  MetricAlarm({
    this.actionsEnabled,
    this.alarmActions,
    this.alarmArn,
    this.alarmConfigurationUpdatedTimestamp,
    this.alarmDescription,
    this.alarmName,
    this.comparisonOperator,
    this.datapointsToAlarm,
    this.dimensions,
    this.evaluateLowSampleCountPercentile,
    this.evaluationCriteria,
    this.evaluationInterval,
    this.evaluationPeriods,
    this.evaluationState,
    this.evaluationWindow,
    this.extendedStatistic,
    this.insufficientDataActions,
    this.metricName,
    this.metrics,
    this.namespace,
    this.oKActions,
    this.period,
    this.stateReason,
    this.stateReasonData,
    this.stateTransitionedTimestamp,
    this.stateUpdatedTimestamp,
    this.stateValue,
    this.statistic,
    this.threshold,
    this.thresholdMetricId,
    this.treatMissingData,
    this.unit,
  });

  factory MetricAlarm.fromJson(Map<String, dynamic> json) {
    return MetricAlarm(
      actionsEnabled: json['ActionsEnabled'] as bool?,
      alarmActions: (json['AlarmActions'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      alarmArn: json['AlarmArn'] as String?,
      alarmConfigurationUpdatedTimestamp:
          timeStampFromJson(json['AlarmConfigurationUpdatedTimestamp']),
      alarmDescription: json['AlarmDescription'] as String?,
      alarmName: json['AlarmName'] as String?,
      comparisonOperator: (json['ComparisonOperator'] as String?)
          ?.let(ComparisonOperator.fromString),
      datapointsToAlarm: json['DatapointsToAlarm'] as int?,
      dimensions: (json['Dimensions'] as List?)
          ?.nonNulls
          .map((e) => Dimension.fromJson(e as Map<String, dynamic>))
          .toList(),
      evaluateLowSampleCountPercentile:
          json['EvaluateLowSampleCountPercentile'] as String?,
      evaluationCriteria: json['EvaluationCriteria'] != null
          ? EvaluationCriteria.fromJson(
              json['EvaluationCriteria'] as Map<String, dynamic>)
          : null,
      evaluationInterval: json['EvaluationInterval'] as int?,
      evaluationPeriods: json['EvaluationPeriods'] as int?,
      evaluationState:
          (json['EvaluationState'] as String?)?.let(EvaluationState.fromString),
      evaluationWindow: json['EvaluationWindow'] != null
          ? EvaluationWindow.fromJson(
              json['EvaluationWindow'] as Map<String, dynamic>)
          : null,
      extendedStatistic: json['ExtendedStatistic'] as String?,
      insufficientDataActions: (json['InsufficientDataActions'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      metricName: json['MetricName'] as String?,
      metrics: (json['Metrics'] as List?)
          ?.nonNulls
          .map((e) => MetricDataQuery.fromJson(e as Map<String, dynamic>))
          .toList(),
      namespace: json['Namespace'] as String?,
      oKActions: (json['OKActions'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      period: json['Period'] as int?,
      stateReason: json['StateReason'] as String?,
      stateReasonData: json['StateReasonData'] as String?,
      stateTransitionedTimestamp:
          timeStampFromJson(json['StateTransitionedTimestamp']),
      stateUpdatedTimestamp: timeStampFromJson(json['StateUpdatedTimestamp']),
      stateValue: (json['StateValue'] as String?)?.let(StateValue.fromString),
      statistic: (json['Statistic'] as String?)?.let(Statistic.fromString),
      threshold: _s.parseJsonDouble(json['Threshold']),
      thresholdMetricId: json['ThresholdMetricId'] as String?,
      treatMissingData: json['TreatMissingData'] as String?,
      unit: (json['Unit'] as String?)?.let(StandardUnit.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final actionsEnabled = this.actionsEnabled;
    final alarmActions = this.alarmActions;
    final alarmArn = this.alarmArn;
    final alarmConfigurationUpdatedTimestamp =
        this.alarmConfigurationUpdatedTimestamp;
    final alarmDescription = this.alarmDescription;
    final alarmName = this.alarmName;
    final comparisonOperator = this.comparisonOperator;
    final datapointsToAlarm = this.datapointsToAlarm;
    final dimensions = this.dimensions;
    final evaluateLowSampleCountPercentile =
        this.evaluateLowSampleCountPercentile;
    final evaluationCriteria = this.evaluationCriteria;
    final evaluationInterval = this.evaluationInterval;
    final evaluationPeriods = this.evaluationPeriods;
    final evaluationState = this.evaluationState;
    final evaluationWindow = this.evaluationWindow;
    final extendedStatistic = this.extendedStatistic;
    final insufficientDataActions = this.insufficientDataActions;
    final metricName = this.metricName;
    final metrics = this.metrics;
    final namespace = this.namespace;
    final oKActions = this.oKActions;
    final period = this.period;
    final stateReason = this.stateReason;
    final stateReasonData = this.stateReasonData;
    final stateTransitionedTimestamp = this.stateTransitionedTimestamp;
    final stateUpdatedTimestamp = this.stateUpdatedTimestamp;
    final stateValue = this.stateValue;
    final statistic = this.statistic;
    final threshold = this.threshold;
    final thresholdMetricId = this.thresholdMetricId;
    final treatMissingData = this.treatMissingData;
    final unit = this.unit;
    return {
      if (actionsEnabled != null) 'ActionsEnabled': actionsEnabled,
      if (alarmActions != null) 'AlarmActions': alarmActions,
      if (alarmArn != null) 'AlarmArn': alarmArn,
      if (alarmConfigurationUpdatedTimestamp != null)
        'AlarmConfigurationUpdatedTimestamp':
            unixTimestampToJson(alarmConfigurationUpdatedTimestamp),
      if (alarmDescription != null) 'AlarmDescription': alarmDescription,
      if (alarmName != null) 'AlarmName': alarmName,
      if (comparisonOperator != null)
        'ComparisonOperator': comparisonOperator.value,
      if (datapointsToAlarm != null) 'DatapointsToAlarm': datapointsToAlarm,
      if (dimensions != null) 'Dimensions': dimensions,
      if (evaluateLowSampleCountPercentile != null)
        'EvaluateLowSampleCountPercentile': evaluateLowSampleCountPercentile,
      if (evaluationCriteria != null) 'EvaluationCriteria': evaluationCriteria,
      if (evaluationInterval != null) 'EvaluationInterval': evaluationInterval,
      if (evaluationPeriods != null) 'EvaluationPeriods': evaluationPeriods,
      if (evaluationState != null) 'EvaluationState': evaluationState.value,
      if (evaluationWindow != null) 'EvaluationWindow': evaluationWindow,
      if (extendedStatistic != null) 'ExtendedStatistic': extendedStatistic,
      if (insufficientDataActions != null)
        'InsufficientDataActions': insufficientDataActions,
      if (metricName != null) 'MetricName': metricName,
      if (metrics != null) 'Metrics': metrics,
      if (namespace != null) 'Namespace': namespace,
      if (oKActions != null) 'OKActions': oKActions,
      if (period != null) 'Period': period,
      if (stateReason != null) 'StateReason': stateReason,
      if (stateReasonData != null) 'StateReasonData': stateReasonData,
      if (stateTransitionedTimestamp != null)
        'StateTransitionedTimestamp':
            unixTimestampToJson(stateTransitionedTimestamp),
      if (stateUpdatedTimestamp != null)
        'StateUpdatedTimestamp': unixTimestampToJson(stateUpdatedTimestamp),
      if (stateValue != null) 'StateValue': stateValue.value,
      if (statistic != null) 'Statistic': statistic.value,
      if (threshold != null) 'Threshold': _s.encodeJsonDouble(threshold),
      if (thresholdMetricId != null) 'ThresholdMetricId': thresholdMetricId,
      if (treatMissingData != null) 'TreatMissingData': treatMissingData,
      if (unit != null) 'Unit': unit.value,
    };
  }
}

/// @nodoc
class EvaluationState {
  static const partialData = EvaluationState._('PARTIAL_DATA');
  static const evaluationFailure = EvaluationState._('EVALUATION_FAILURE');
  static const evaluationError = EvaluationState._('EVALUATION_ERROR');

  final String value;

  const EvaluationState._(this.value);

  static const values = [partialData, evaluationFailure, evaluationError];

  static EvaluationState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => EvaluationState._(value));

  @override
  bool operator ==(other) => other is EvaluationState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The details about a log alarm.
///
/// @nodoc
class LogAlarm {
  /// The number of log lines from the most recent scheduled query execution that
  /// are included in alarm action notifications. Valid range is 0 through 50. A
  /// value of 0 means no log lines are included.
  final int? actionLogLineCount;

  /// The Amazon Resource Name (ARN) of the IAM role that CloudWatch assumes to
  /// retrieve log events for inclusion in alarm action notifications. Set when
  /// <code>ActionLogLineCount</code> is greater than 0.
  final String? actionLogLineRoleArn;

  /// Indicates whether actions should be executed during any changes to the alarm
  /// state.
  final bool? actionsEnabled;

  /// The actions to execute when this alarm transitions to the <code>ALARM</code>
  /// state from any other state. Each action is specified as an Amazon Resource
  /// Name (ARN).
  final List<String>? alarmActions;

  /// The Amazon Resource Name (ARN) of the alarm.
  final String? alarmArn;

  /// The time stamp of the last update to the alarm configuration.
  final DateTime? alarmConfigurationUpdatedTimestamp;

  /// The description of the alarm.
  final String? alarmDescription;

  /// The name of the alarm.
  final String? alarmName;

  /// The arithmetic operation to use when comparing the aggregated query result
  /// and the threshold. The aggregated query result is used as the first operand.
  final ComparisonOperator? comparisonOperator;

  /// If the value of this field is <code>EVALUATION_ERROR</code>, it indicates
  /// configuration errors in the alarm setup that require review and correction.
  /// Refer to the <code>StateReason</code> field of the alarm for more details.
  ///
  /// If the value of this field is <code>EVALUATION_FAILURE</code>, it indicates
  /// temporary CloudWatch issues. We recommend manual monitoring until the issue
  /// is resolved.
  ///
  /// If the value of this field is <code>PARTIAL_DATA</code>, it indicates that
  /// the query returned the maximum 500 contributor groups but more matched. The
  /// alarm evaluates the available contributors, but results might be incomplete.
  final EvaluationState? evaluationState;

  /// The actions to execute when this alarm transitions to the
  /// <code>INSUFFICIENT_DATA</code> state from any other state. Each action is
  /// specified as an Amazon Resource Name (ARN).
  final List<String>? insufficientDataActions;

  /// The actions to execute when this alarm transitions to the <code>OK</code>
  /// state from any other state. Each action is specified as an Amazon Resource
  /// Name (ARN).
  final List<String>? oKActions;

  /// The number of query results, out of the most recent
  /// <code>QueryResultsToEvaluate</code> results, that must breach the threshold
  /// to trigger the alarm to transition to <code>ALARM</code> (the M in M-of-N
  /// evaluation).
  final int? queryResultsToAlarm;

  /// The number of most recent scheduled query results that the alarm evaluates
  /// against the threshold (the N in M-of-N evaluation).
  final int? queryResultsToEvaluate;

  /// The configuration of the underlying CloudWatch Logs scheduled query,
  /// including the query string, log groups, schedule, aggregation expression,
  /// and the ARN of the managed scheduled query.
  final ScheduledQueryConfiguration? scheduledQueryConfiguration;

  /// An explanation for the alarm state, in text format.
  final String? stateReason;

  /// An explanation for the alarm state, in JSON format.
  final String? stateReasonData;

  /// The date and time that the alarm's <code>StateValue</code> most recently
  /// changed.
  final DateTime? stateTransitionedTimestamp;

  /// The time stamp of the last update to the value of either the
  /// <code>StateValue</code> or <code>EvaluationState</code> parameters.
  final DateTime? stateUpdatedTimestamp;

  /// The state value for the alarm.
  final StateValue? stateValue;

  /// The value to compare with the aggregated query result.
  final double? threshold;

  /// How this alarm handles missing data points. Valid values are
  /// <code>breaching</code>, <code>notBreaching</code>, <code>ignore</code>, and
  /// <code>missing</code>.
  final String? treatMissingData;

  LogAlarm({
    this.actionLogLineCount,
    this.actionLogLineRoleArn,
    this.actionsEnabled,
    this.alarmActions,
    this.alarmArn,
    this.alarmConfigurationUpdatedTimestamp,
    this.alarmDescription,
    this.alarmName,
    this.comparisonOperator,
    this.evaluationState,
    this.insufficientDataActions,
    this.oKActions,
    this.queryResultsToAlarm,
    this.queryResultsToEvaluate,
    this.scheduledQueryConfiguration,
    this.stateReason,
    this.stateReasonData,
    this.stateTransitionedTimestamp,
    this.stateUpdatedTimestamp,
    this.stateValue,
    this.threshold,
    this.treatMissingData,
  });

  factory LogAlarm.fromJson(Map<String, dynamic> json) {
    return LogAlarm(
      actionLogLineCount: json['ActionLogLineCount'] as int?,
      actionLogLineRoleArn: json['ActionLogLineRoleArn'] as String?,
      actionsEnabled: json['ActionsEnabled'] as bool?,
      alarmActions: (json['AlarmActions'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      alarmArn: json['AlarmArn'] as String?,
      alarmConfigurationUpdatedTimestamp:
          timeStampFromJson(json['AlarmConfigurationUpdatedTimestamp']),
      alarmDescription: json['AlarmDescription'] as String?,
      alarmName: json['AlarmName'] as String?,
      comparisonOperator: (json['ComparisonOperator'] as String?)
          ?.let(ComparisonOperator.fromString),
      evaluationState:
          (json['EvaluationState'] as String?)?.let(EvaluationState.fromString),
      insufficientDataActions: (json['InsufficientDataActions'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      oKActions: (json['OKActions'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      queryResultsToAlarm: json['QueryResultsToAlarm'] as int?,
      queryResultsToEvaluate: json['QueryResultsToEvaluate'] as int?,
      scheduledQueryConfiguration: json['ScheduledQueryConfiguration'] != null
          ? ScheduledQueryConfiguration.fromJson(
              json['ScheduledQueryConfiguration'] as Map<String, dynamic>)
          : null,
      stateReason: json['StateReason'] as String?,
      stateReasonData: json['StateReasonData'] as String?,
      stateTransitionedTimestamp:
          timeStampFromJson(json['StateTransitionedTimestamp']),
      stateUpdatedTimestamp: timeStampFromJson(json['StateUpdatedTimestamp']),
      stateValue: (json['StateValue'] as String?)?.let(StateValue.fromString),
      threshold: _s.parseJsonDouble(json['Threshold']),
      treatMissingData: json['TreatMissingData'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final actionLogLineCount = this.actionLogLineCount;
    final actionLogLineRoleArn = this.actionLogLineRoleArn;
    final actionsEnabled = this.actionsEnabled;
    final alarmActions = this.alarmActions;
    final alarmArn = this.alarmArn;
    final alarmConfigurationUpdatedTimestamp =
        this.alarmConfigurationUpdatedTimestamp;
    final alarmDescription = this.alarmDescription;
    final alarmName = this.alarmName;
    final comparisonOperator = this.comparisonOperator;
    final evaluationState = this.evaluationState;
    final insufficientDataActions = this.insufficientDataActions;
    final oKActions = this.oKActions;
    final queryResultsToAlarm = this.queryResultsToAlarm;
    final queryResultsToEvaluate = this.queryResultsToEvaluate;
    final scheduledQueryConfiguration = this.scheduledQueryConfiguration;
    final stateReason = this.stateReason;
    final stateReasonData = this.stateReasonData;
    final stateTransitionedTimestamp = this.stateTransitionedTimestamp;
    final stateUpdatedTimestamp = this.stateUpdatedTimestamp;
    final stateValue = this.stateValue;
    final threshold = this.threshold;
    final treatMissingData = this.treatMissingData;
    return {
      if (actionLogLineCount != null) 'ActionLogLineCount': actionLogLineCount,
      if (actionLogLineRoleArn != null)
        'ActionLogLineRoleArn': actionLogLineRoleArn,
      if (actionsEnabled != null) 'ActionsEnabled': actionsEnabled,
      if (alarmActions != null) 'AlarmActions': alarmActions,
      if (alarmArn != null) 'AlarmArn': alarmArn,
      if (alarmConfigurationUpdatedTimestamp != null)
        'AlarmConfigurationUpdatedTimestamp':
            unixTimestampToJson(alarmConfigurationUpdatedTimestamp),
      if (alarmDescription != null) 'AlarmDescription': alarmDescription,
      if (alarmName != null) 'AlarmName': alarmName,
      if (comparisonOperator != null)
        'ComparisonOperator': comparisonOperator.value,
      if (evaluationState != null) 'EvaluationState': evaluationState.value,
      if (insufficientDataActions != null)
        'InsufficientDataActions': insufficientDataActions,
      if (oKActions != null) 'OKActions': oKActions,
      if (queryResultsToAlarm != null)
        'QueryResultsToAlarm': queryResultsToAlarm,
      if (queryResultsToEvaluate != null)
        'QueryResultsToEvaluate': queryResultsToEvaluate,
      if (scheduledQueryConfiguration != null)
        'ScheduledQueryConfiguration': scheduledQueryConfiguration,
      if (stateReason != null) 'StateReason': stateReason,
      if (stateReasonData != null) 'StateReasonData': stateReasonData,
      if (stateTransitionedTimestamp != null)
        'StateTransitionedTimestamp':
            unixTimestampToJson(stateTransitionedTimestamp),
      if (stateUpdatedTimestamp != null)
        'StateUpdatedTimestamp': unixTimestampToJson(stateUpdatedTimestamp),
      if (stateValue != null) 'StateValue': stateValue.value,
      if (threshold != null) 'Threshold': _s.encodeJsonDouble(threshold),
      if (treatMissingData != null) 'TreatMissingData': treatMissingData,
    };
  }
}

/// The details about a composite alarm.
///
/// @nodoc
class CompositeAlarm {
  /// Indicates whether actions should be executed during any changes to the alarm
  /// state.
  final bool? actionsEnabled;

  /// When the value is <code>ALARM</code>, it means that the actions are
  /// suppressed because the suppressor alarm is in <code>ALARM</code> When the
  /// value is <code>WaitPeriod</code>, it means that the actions are suppressed
  /// because the composite alarm is waiting for the suppressor alarm to go into
  /// into the <code>ALARM</code> state. The maximum waiting time is as specified
  /// in <code>ActionsSuppressorWaitPeriod</code>. After this time, the composite
  /// alarm performs its actions. When the value is <code>ExtensionPeriod</code>,
  /// it means that the actions are suppressed because the composite alarm is
  /// waiting after the suppressor alarm went out of the <code>ALARM</code> state.
  /// The maximum waiting time is as specified in
  /// <code>ActionsSuppressorExtensionPeriod</code>. After this time, the
  /// composite alarm performs its actions.
  final ActionsSuppressedBy? actionsSuppressedBy;

  /// Captures the reason for action suppression.
  final String? actionsSuppressedReason;

  /// Actions will be suppressed if the suppressor alarm is in the
  /// <code>ALARM</code> state. <code>ActionsSuppressor</code> can be an AlarmName
  /// or an Amazon Resource Name (ARN) from an existing alarm.
  final String? actionsSuppressor;

  /// The maximum time in seconds that the composite alarm waits after suppressor
  /// alarm goes out of the <code>ALARM</code> state. After this time, the
  /// composite alarm performs its actions.
  /// <important>
  /// <code>ExtensionPeriod</code> is required only when
  /// <code>ActionsSuppressor</code> is specified.
  /// </important>
  final int? actionsSuppressorExtensionPeriod;

  /// The maximum time in seconds that the composite alarm waits for the
  /// suppressor alarm to go into the <code>ALARM</code> state. After this time,
  /// the composite alarm performs its actions.
  /// <important>
  /// <code>WaitPeriod</code> is required only when <code>ActionsSuppressor</code>
  /// is specified.
  /// </important>
  final int? actionsSuppressorWaitPeriod;

  /// The actions to execute when this alarm transitions to the ALARM state from
  /// any other state. Each action is specified as an Amazon Resource Name (ARN).
  final List<String>? alarmActions;

  /// The Amazon Resource Name (ARN) of the alarm.
  final String? alarmArn;

  /// The time stamp of the last update to the alarm configuration.
  final DateTime? alarmConfigurationUpdatedTimestamp;

  /// The description of the alarm.
  final String? alarmDescription;

  /// The name of the alarm.
  final String? alarmName;

  /// The rule that this alarm uses to evaluate its alarm state.
  final String? alarmRule;

  /// The actions to execute when this alarm transitions to the INSUFFICIENT_DATA
  /// state from any other state. Each action is specified as an Amazon Resource
  /// Name (ARN).
  final List<String>? insufficientDataActions;

  /// The actions to execute when this alarm transitions to the OK state from any
  /// other state. Each action is specified as an Amazon Resource Name (ARN).
  final List<String>? oKActions;

  /// An explanation for the alarm state, in text format.
  final String? stateReason;

  /// An explanation for the alarm state, in JSON format.
  final String? stateReasonData;

  /// The timestamp of the last change to the alarm's <code>StateValue</code>.
  final DateTime? stateTransitionedTimestamp;

  /// Tracks the timestamp of any state update, even if <code>StateValue</code>
  /// doesn't change.
  final DateTime? stateUpdatedTimestamp;

  /// The state value for the alarm.
  final StateValue? stateValue;

  CompositeAlarm({
    this.actionsEnabled,
    this.actionsSuppressedBy,
    this.actionsSuppressedReason,
    this.actionsSuppressor,
    this.actionsSuppressorExtensionPeriod,
    this.actionsSuppressorWaitPeriod,
    this.alarmActions,
    this.alarmArn,
    this.alarmConfigurationUpdatedTimestamp,
    this.alarmDescription,
    this.alarmName,
    this.alarmRule,
    this.insufficientDataActions,
    this.oKActions,
    this.stateReason,
    this.stateReasonData,
    this.stateTransitionedTimestamp,
    this.stateUpdatedTimestamp,
    this.stateValue,
  });

  factory CompositeAlarm.fromJson(Map<String, dynamic> json) {
    return CompositeAlarm(
      actionsEnabled: json['ActionsEnabled'] as bool?,
      actionsSuppressedBy: (json['ActionsSuppressedBy'] as String?)
          ?.let(ActionsSuppressedBy.fromString),
      actionsSuppressedReason: json['ActionsSuppressedReason'] as String?,
      actionsSuppressor: json['ActionsSuppressor'] as String?,
      actionsSuppressorExtensionPeriod:
          json['ActionsSuppressorExtensionPeriod'] as int?,
      actionsSuppressorWaitPeriod: json['ActionsSuppressorWaitPeriod'] as int?,
      alarmActions: (json['AlarmActions'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      alarmArn: json['AlarmArn'] as String?,
      alarmConfigurationUpdatedTimestamp:
          timeStampFromJson(json['AlarmConfigurationUpdatedTimestamp']),
      alarmDescription: json['AlarmDescription'] as String?,
      alarmName: json['AlarmName'] as String?,
      alarmRule: json['AlarmRule'] as String?,
      insufficientDataActions: (json['InsufficientDataActions'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      oKActions: (json['OKActions'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      stateReason: json['StateReason'] as String?,
      stateReasonData: json['StateReasonData'] as String?,
      stateTransitionedTimestamp:
          timeStampFromJson(json['StateTransitionedTimestamp']),
      stateUpdatedTimestamp: timeStampFromJson(json['StateUpdatedTimestamp']),
      stateValue: (json['StateValue'] as String?)?.let(StateValue.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final actionsEnabled = this.actionsEnabled;
    final actionsSuppressedBy = this.actionsSuppressedBy;
    final actionsSuppressedReason = this.actionsSuppressedReason;
    final actionsSuppressor = this.actionsSuppressor;
    final actionsSuppressorExtensionPeriod =
        this.actionsSuppressorExtensionPeriod;
    final actionsSuppressorWaitPeriod = this.actionsSuppressorWaitPeriod;
    final alarmActions = this.alarmActions;
    final alarmArn = this.alarmArn;
    final alarmConfigurationUpdatedTimestamp =
        this.alarmConfigurationUpdatedTimestamp;
    final alarmDescription = this.alarmDescription;
    final alarmName = this.alarmName;
    final alarmRule = this.alarmRule;
    final insufficientDataActions = this.insufficientDataActions;
    final oKActions = this.oKActions;
    final stateReason = this.stateReason;
    final stateReasonData = this.stateReasonData;
    final stateTransitionedTimestamp = this.stateTransitionedTimestamp;
    final stateUpdatedTimestamp = this.stateUpdatedTimestamp;
    final stateValue = this.stateValue;
    return {
      if (actionsEnabled != null) 'ActionsEnabled': actionsEnabled,
      if (actionsSuppressedBy != null)
        'ActionsSuppressedBy': actionsSuppressedBy.value,
      if (actionsSuppressedReason != null)
        'ActionsSuppressedReason': actionsSuppressedReason,
      if (actionsSuppressor != null) 'ActionsSuppressor': actionsSuppressor,
      if (actionsSuppressorExtensionPeriod != null)
        'ActionsSuppressorExtensionPeriod': actionsSuppressorExtensionPeriod,
      if (actionsSuppressorWaitPeriod != null)
        'ActionsSuppressorWaitPeriod': actionsSuppressorWaitPeriod,
      if (alarmActions != null) 'AlarmActions': alarmActions,
      if (alarmArn != null) 'AlarmArn': alarmArn,
      if (alarmConfigurationUpdatedTimestamp != null)
        'AlarmConfigurationUpdatedTimestamp':
            unixTimestampToJson(alarmConfigurationUpdatedTimestamp),
      if (alarmDescription != null) 'AlarmDescription': alarmDescription,
      if (alarmName != null) 'AlarmName': alarmName,
      if (alarmRule != null) 'AlarmRule': alarmRule,
      if (insufficientDataActions != null)
        'InsufficientDataActions': insufficientDataActions,
      if (oKActions != null) 'OKActions': oKActions,
      if (stateReason != null) 'StateReason': stateReason,
      if (stateReasonData != null) 'StateReasonData': stateReasonData,
      if (stateTransitionedTimestamp != null)
        'StateTransitionedTimestamp':
            unixTimestampToJson(stateTransitionedTimestamp),
      if (stateUpdatedTimestamp != null)
        'StateUpdatedTimestamp': unixTimestampToJson(stateUpdatedTimestamp),
      if (stateValue != null) 'StateValue': stateValue.value,
    };
  }
}

/// @nodoc
class ActionsSuppressedBy {
  static const waitPeriod = ActionsSuppressedBy._('WaitPeriod');
  static const extensionPeriod = ActionsSuppressedBy._('ExtensionPeriod');
  static const alarm = ActionsSuppressedBy._('Alarm');

  final String value;

  const ActionsSuppressedBy._(this.value);

  static const values = [waitPeriod, extensionPeriod, alarm];

  static ActionsSuppressedBy fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ActionsSuppressedBy._(value));

  @override
  bool operator ==(other) =>
      other is ActionsSuppressedBy && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class AlarmType {
  static const compositeAlarm = AlarmType._('CompositeAlarm');
  static const metricAlarm = AlarmType._('MetricAlarm');
  static const logAlarm = AlarmType._('LogAlarm');

  final String value;

  const AlarmType._(this.value);

  static const values = [compositeAlarm, metricAlarm, logAlarm];

  static AlarmType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => AlarmType._(value));

  @override
  bool operator ==(other) => other is AlarmType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Represents the history of a specific alarm.
///
/// @nodoc
class AlarmHistoryItem {
  /// A map of attributes that describe the alarm contributor associated with this
  /// history item, providing context about the contributor's characteristics at
  /// the time of the event.
  final Map<String, String>? alarmContributorAttributes;

  /// The unique identifier of the alarm contributor associated with this history
  /// item, if applicable.
  final String? alarmContributorId;

  /// The descriptive name for the alarm.
  final String? alarmName;

  /// The type of alarm, either metric alarm or composite alarm.
  final AlarmType? alarmType;

  /// Data about the alarm, in JSON format.
  final String? historyData;

  /// The type of alarm history item.
  final HistoryItemType? historyItemType;

  /// A summary of the alarm history, in text format.
  final String? historySummary;

  /// The time stamp for the alarm history item.
  final DateTime? timestamp;

  AlarmHistoryItem({
    this.alarmContributorAttributes,
    this.alarmContributorId,
    this.alarmName,
    this.alarmType,
    this.historyData,
    this.historyItemType,
    this.historySummary,
    this.timestamp,
  });

  factory AlarmHistoryItem.fromJson(Map<String, dynamic> json) {
    return AlarmHistoryItem(
      alarmContributorAttributes:
          (json['AlarmContributorAttributes'] as Map<String, dynamic>?)
              ?.map((k, e) => MapEntry(k, e as String)),
      alarmContributorId: json['AlarmContributorId'] as String?,
      alarmName: json['AlarmName'] as String?,
      alarmType: (json['AlarmType'] as String?)?.let(AlarmType.fromString),
      historyData: json['HistoryData'] as String?,
      historyItemType:
          (json['HistoryItemType'] as String?)?.let(HistoryItemType.fromString),
      historySummary: json['HistorySummary'] as String?,
      timestamp: timeStampFromJson(json['Timestamp']),
    );
  }

  Map<String, dynamic> toJson() {
    final alarmContributorAttributes = this.alarmContributorAttributes;
    final alarmContributorId = this.alarmContributorId;
    final alarmName = this.alarmName;
    final alarmType = this.alarmType;
    final historyData = this.historyData;
    final historyItemType = this.historyItemType;
    final historySummary = this.historySummary;
    final timestamp = this.timestamp;
    return {
      if (alarmContributorAttributes != null)
        'AlarmContributorAttributes': alarmContributorAttributes,
      if (alarmContributorId != null) 'AlarmContributorId': alarmContributorId,
      if (alarmName != null) 'AlarmName': alarmName,
      if (alarmType != null) 'AlarmType': alarmType.value,
      if (historyData != null) 'HistoryData': historyData,
      if (historyItemType != null) 'HistoryItemType': historyItemType.value,
      if (historySummary != null) 'HistorySummary': historySummary,
      if (timestamp != null) 'Timestamp': unixTimestampToJson(timestamp),
    };
  }
}

/// @nodoc
class HistoryItemType {
  static const configurationUpdate = HistoryItemType._('ConfigurationUpdate');
  static const stateUpdate = HistoryItemType._('StateUpdate');
  static const action = HistoryItemType._('Action');
  static const alarmContributorStateUpdate =
      HistoryItemType._('AlarmContributorStateUpdate');
  static const alarmContributorAction =
      HistoryItemType._('AlarmContributorAction');

  final String value;

  const HistoryItemType._(this.value);

  static const values = [
    configurationUpdate,
    stateUpdate,
    action,
    alarmContributorStateUpdate,
    alarmContributorAction
  ];

  static HistoryItemType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => HistoryItemType._(value));

  @override
  bool operator ==(other) => other is HistoryItemType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Represents an individual contributor to a multi-timeseries alarm, containing
/// information about a specific time series and its contribution to the alarm's
/// state.
///
/// @nodoc
class AlarmContributor {
  /// A map of attributes that describe the contributor, such as metric dimensions
  /// and other identifying characteristics.
  final Map<String, String> contributorAttributes;

  /// The unique identifier for this alarm contributor.
  final String contributorId;

  /// An explanation for the contributor's current state, providing context about
  /// why it is in its current condition.
  final String stateReason;

  /// The timestamp when the contributor last transitioned to its current state.
  final DateTime? stateTransitionedTimestamp;

  AlarmContributor({
    required this.contributorAttributes,
    required this.contributorId,
    required this.stateReason,
    this.stateTransitionedTimestamp,
  });

  factory AlarmContributor.fromJson(Map<String, dynamic> json) {
    return AlarmContributor(
      contributorAttributes:
          ((json['ContributorAttributes'] as Map<String, dynamic>?) ??
                  const <String, dynamic>{})
              .map((k, e) => MapEntry(k, e as String)),
      contributorId: (json['ContributorId'] as String?) ?? '',
      stateReason: (json['StateReason'] as String?) ?? '',
      stateTransitionedTimestamp:
          timeStampFromJson(json['StateTransitionedTimestamp']),
    );
  }

  Map<String, dynamic> toJson() {
    final contributorAttributes = this.contributorAttributes;
    final contributorId = this.contributorId;
    final stateReason = this.stateReason;
    final stateTransitionedTimestamp = this.stateTransitionedTimestamp;
    return {
      'ContributorAttributes': contributorAttributes,
      'ContributorId': contributorId,
      'StateReason': stateReason,
      if (stateTransitionedTimestamp != null)
        'StateTransitionedTimestamp':
            unixTimestampToJson(stateTransitionedTimestamp),
    };
  }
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
class DashboardInvalidInputError extends _s.GenericAwsException {
  DashboardInvalidInputError({String? type, String? message})
      : super(type: type, code: 'DashboardInvalidInputError', message: message);
}

/// @nodoc
class DashboardNotFoundError extends _s.GenericAwsException {
  DashboardNotFoundError({String? type, String? message})
      : super(type: type, code: 'DashboardNotFoundError', message: message);
}

/// @nodoc
class InternalServiceFault extends _s.GenericAwsException {
  InternalServiceFault({String? type, String? message})
      : super(type: type, code: 'InternalServiceFault', message: message);
}

/// @nodoc
class InvalidFormatFault extends _s.GenericAwsException {
  InvalidFormatFault({String? type, String? message})
      : super(type: type, code: 'InvalidFormatFault', message: message);
}

/// @nodoc
class InvalidNextToken extends _s.GenericAwsException {
  InvalidNextToken({String? type, String? message})
      : super(type: type, code: 'InvalidNextToken', message: message);
}

/// @nodoc
class InvalidParameterCombinationException extends _s.GenericAwsException {
  InvalidParameterCombinationException({String? type, String? message})
      : super(
            type: type,
            code: 'InvalidParameterCombinationException',
            message: message);
}

/// @nodoc
class InvalidParameterValueException extends _s.GenericAwsException {
  InvalidParameterValueException({String? type, String? message})
      : super(
            type: type,
            code: 'InvalidParameterValueException',
            message: message);
}

/// @nodoc
class KmsAccessDeniedException extends _s.GenericAwsException {
  KmsAccessDeniedException({String? type, String? message})
      : super(type: type, code: 'KmsAccessDeniedException', message: message);
}

/// @nodoc
class KmsKeyDisabledException extends _s.GenericAwsException {
  KmsKeyDisabledException({String? type, String? message})
      : super(type: type, code: 'KmsKeyDisabledException', message: message);
}

/// @nodoc
class KmsKeyNotFoundException extends _s.GenericAwsException {
  KmsKeyNotFoundException({String? type, String? message})
      : super(type: type, code: 'KmsKeyNotFoundException', message: message);
}

/// @nodoc
class LimitExceededException extends _s.GenericAwsException {
  LimitExceededException({String? type, String? message})
      : super(type: type, code: 'LimitExceededException', message: message);
}

/// @nodoc
class LimitExceededFault extends _s.GenericAwsException {
  LimitExceededFault({String? type, String? message})
      : super(type: type, code: 'LimitExceededFault', message: message);
}

/// @nodoc
class MissingRequiredParameterException extends _s.GenericAwsException {
  MissingRequiredParameterException({String? type, String? message})
      : super(
            type: type,
            code: 'MissingRequiredParameterException',
            message: message);
}

/// @nodoc
class ResourceConflict extends _s.GenericAwsException {
  ResourceConflict({String? type, String? message})
      : super(type: type, code: 'ResourceConflict', message: message);
}

/// @nodoc
class ResourceNotFound extends _s.GenericAwsException {
  ResourceNotFound({String? type, String? message})
      : super(type: type, code: 'ResourceNotFound', message: message);
}

/// @nodoc
class ResourceNotFoundException extends _s.GenericAwsException {
  ResourceNotFoundException({String? type, String? message})
      : super(type: type, code: 'ResourceNotFoundException', message: message);
}

final _exceptionFns = <String, _s.AwsExceptionFn>{
  'ConcurrentModificationException': (type, message) =>
      ConcurrentModificationException(type: type, message: message),
  'ConflictException': (type, message) =>
      ConflictException(type: type, message: message),
  'DashboardInvalidInputError': (type, message) =>
      DashboardInvalidInputError(type: type, message: message),
  'DashboardNotFoundError': (type, message) =>
      DashboardNotFoundError(type: type, message: message),
  'InternalServiceFault': (type, message) =>
      InternalServiceFault(type: type, message: message),
  'InvalidFormatFault': (type, message) =>
      InvalidFormatFault(type: type, message: message),
  'InvalidNextToken': (type, message) =>
      InvalidNextToken(type: type, message: message),
  'InvalidParameterCombinationException': (type, message) =>
      InvalidParameterCombinationException(type: type, message: message),
  'InvalidParameterValueException': (type, message) =>
      InvalidParameterValueException(type: type, message: message),
  'KmsAccessDeniedException': (type, message) =>
      KmsAccessDeniedException(type: type, message: message),
  'KmsKeyDisabledException': (type, message) =>
      KmsKeyDisabledException(type: type, message: message),
  'KmsKeyNotFoundException': (type, message) =>
      KmsKeyNotFoundException(type: type, message: message),
  'LimitExceededException': (type, message) =>
      LimitExceededException(type: type, message: message),
  'LimitExceededFault': (type, message) =>
      LimitExceededFault(type: type, message: message),
  'MissingRequiredParameterException': (type, message) =>
      MissingRequiredParameterException(type: type, message: message),
  'ResourceConflict': (type, message) =>
      ResourceConflict(type: type, message: message),
  'ResourceNotFound': (type, message) =>
      ResourceNotFound(type: type, message: message),
  'ResourceNotFoundException': (type, message) =>
      ResourceNotFoundException(type: type, message: message),
};
