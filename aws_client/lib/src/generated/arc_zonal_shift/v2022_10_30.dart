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

import 'v2022_10_30.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// Welcome to the API Reference Guide for zonal shift and zonal autoshift in
/// Amazon Application Recovery Controller (ARC).
///
/// You can start a zonal shift to move traffic for a load balancer resource
/// away from an Availability Zone to help your application recover quickly from
/// an impairment in an Availability Zone. For example, you can recover your
/// application from a developer's bad code deployment or from an Amazon Web
/// Services infrastructure failure in a single Availability Zone.
///
/// You can also configure zonal autoshift for supported load balancer
/// resources. Zonal autoshift is a capability in ARC where you authorize Amazon
/// Web Services to shift away application resource traffic from an Availability
/// Zone during events, on your behalf, to help reduce your time to recovery.
/// Amazon Web Services starts an autoshift when internal telemetry indicates
/// that there is an Availability Zone impairment that could potentially impact
/// customers.
///
/// For more information about using zonal shift and zonal autoshift, see the <a
/// href="https://docs.aws.amazon.com/r53recovery/latest/dg/what-is-route53-recovery.html">Amazon
/// Application Recovery Controller Developer Guide</a>.
class ArcZonalShift {
  final _s.RestJsonProtocol _protocol;
  factory ArcZonalShift({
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
      endpointPrefix: 'arc-zonal-shift',
    );
    return ArcZonalShift._(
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
  ArcZonalShift._({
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

  /// Returns the autoshifts for an Amazon Web Services Region. By default, the
  /// call returns only <code>ACTIVE</code> autoshifts. Optionally, you can
  /// specify the <code>status</code> parameter to return <code>COMPLETED</code>
  /// autoshifts.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [maxResults] :
  /// The number of objects that you want to return with this call.
  ///
  /// Parameter [nextToken] :
  /// Specifies that you want to receive the next page of results. Valid only if
  /// you received a <code>nextToken</code> response in the previous request. If
  /// you did, it indicates that more output is available. Set this parameter to
  /// the value provided by the previous call's <code>nextToken</code> response
  /// to request the next page of results.
  ///
  /// Parameter [status] :
  /// The status of the autoshift.
  Future<ListAutoshiftsResponse> listAutoshifts({
    int? maxResults,
    String? nextToken,
    AutoshiftExecutionStatus? status,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
      if (status != null) 'status': [status.value],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/autoshifts',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListAutoshiftsResponse.fromJson(response);
  }

  /// Returns the status of the autoshift observer notification. Autoshift
  /// observer notifications notify you through Amazon EventBridge when there is
  /// an autoshift event for zonal autoshift. The status can be
  /// <code>ENABLED</code> or <code>DISABLED</code>. When <code>ENABLED</code>,
  /// a notification is sent when an autoshift is triggered. When
  /// <code>DISABLED</code>, notifications are not sent.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  Future<GetAutoshiftObserverNotificationStatusResponse>
      getAutoshiftObserverNotificationStatus() async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/autoshift-observer-notification',
      exceptionFnMap: _exceptionFns,
    );
    return GetAutoshiftObserverNotificationStatusResponse.fromJson(response);
  }

  /// Update the status of autoshift observer notification. Autoshift observer
  /// notification enables you to be notified, through Amazon EventBridge, when
  /// there is an autoshift event for zonal autoshift.
  ///
  /// If the status is <code>ENABLED</code>, ARC includes all autoshift events
  /// when you use the EventBridge pattern <code>Autoshift In Progress</code>.
  /// When the status is <code>DISABLED</code>, ARC includes only autoshift
  /// events for autoshifts when one or more of your resources is included in
  /// the autoshift.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.how-it-works.html#ZAShiftNotification">
  /// Notifications for practice runs and autoshifts</a> in the Amazon
  /// Application Recovery Controller Developer Guide.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [status] :
  /// The status to set for autoshift observer notification. If the status is
  /// <code>ENABLED</code>, ARC includes all autoshift events when you use the
  /// Amazon EventBridge pattern <code>Autoshift In Progress</code>. When the
  /// status is <code>DISABLED</code>, ARC includes only autoshift events for
  /// autoshifts when one or more of your resources is included in the
  /// autoshift.
  Future<UpdateAutoshiftObserverNotificationStatusResponse>
      updateAutoshiftObserverNotificationStatus({
    required AutoshiftObserverNotificationStatus status,
  }) async {
    final $payload = <String, dynamic>{
      'status': status.value,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/autoshift-observer-notification',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateAutoshiftObserverNotificationStatusResponse.fromJson(response);
  }

  /// Get information about a resource that's been registered for zonal shifts
  /// with Amazon Application Recovery Controller in this Amazon Web Services
  /// Region. Resources that are registered for zonal shifts are managed
  /// resources in ARC. You can start zonal shifts and configure zonal autoshift
  /// for managed resources.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [resourceIdentifier] :
  /// The identifier for the resource that Amazon Web Services shifts traffic
  /// for. The identifier is the Amazon Resource Name (ARN) for the resource.
  ///
  /// Amazon Application Recovery Controller currently supports enabling the
  /// following resources for zonal shift and zonal autoshift:
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.ec2-auto-scaling-groups.html">Amazon
  /// EC2 Auto Scaling groups</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.eks.html">Amazon
  /// Elastic Kubernetes Service</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.app-load-balancers.html">Application
  /// Load Balancer</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.network-load-balancers.html">Network
  /// Load Balancer</a>
  /// </li>
  /// </ul>
  Future<GetManagedResourceResponse> getManagedResource({
    required String resourceIdentifier,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/managedresources/${Uri.encodeComponent(resourceIdentifier)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetManagedResourceResponse.fromJson(response);
  }

  /// Lists all the resources in your Amazon Web Services account in this Amazon
  /// Web Services Region that are managed for zonal shifts in Amazon
  /// Application Recovery Controller, and information about them. The
  /// information includes the zonal autoshift status for the resource, as well
  /// as the Amazon Resource Name (ARN), the Availability Zones that each
  /// resource is deployed in, and the resource name.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [maxResults] :
  /// The number of objects that you want to return with this call.
  ///
  /// Parameter [nextToken] :
  /// Specifies that you want to receive the next page of results. Valid only if
  /// you received a <code>nextToken</code> response in the previous request. If
  /// you did, it indicates that more output is available. Set this parameter to
  /// the value provided by the previous call's <code>nextToken</code> response
  /// to request the next page of results.
  Future<ListManagedResourcesResponse> listManagedResources({
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/managedresources',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListManagedResourcesResponse.fromJson(response);
  }

  /// The zonal autoshift configuration for a resource includes the practice run
  /// configuration and the status for running autoshifts, zonal autoshift
  /// status. When a resource has a practice run configuration, ARC starts
  /// weekly zonal shifts for the resource, to shift traffic away from an
  /// Availability Zone. Weekly practice runs help you to make sure that your
  /// application can continue to operate normally with the loss of one
  /// Availability Zone.
  ///
  /// You can update the zonal autoshift status to enable or disable zonal
  /// autoshift. When zonal autoshift is <code>ENABLED</code>, you authorize
  /// Amazon Web Services to shift away resource traffic for an application from
  /// an Availability Zone during events, on your behalf, to help reduce time to
  /// recovery. Traffic is also shifted away for the required weekly practice
  /// runs.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [resourceIdentifier] :
  /// The identifier for the resource that you want to update the zonal
  /// autoshift configuration for. The identifier is the Amazon Resource Name
  /// (ARN) for the resource.
  ///
  /// Parameter [zonalAutoshiftStatus] :
  /// The zonal autoshift status for the resource that you want to update the
  /// zonal autoshift configuration for. Choose <code>ENABLED</code> to
  /// authorize Amazon Web Services to shift away resource traffic for an
  /// application from an Availability Zone during events, on your behalf, to
  /// help reduce time to recovery.
  Future<UpdateZonalAutoshiftConfigurationResponse>
      updateZonalAutoshiftConfiguration({
    required String resourceIdentifier,
    required ZonalAutoshiftStatus zonalAutoshiftStatus,
  }) async {
    final $payload = <String, dynamic>{
      'zonalAutoshiftStatus': zonalAutoshiftStatus.value,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri:
          '/managedresources/${Uri.encodeComponent(resourceIdentifier)}',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateZonalAutoshiftConfigurationResponse.fromJson(response);
  }

  /// Update a practice run configuration to change one or more of the
  /// following: add, change, or remove the blocking alarm; change the outcome
  /// alarm; or add, change, or remove blocking dates or time windows.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [resourceIdentifier] :
  /// The identifier for the resource that you want to update the practice run
  /// configuration for. The identifier is the Amazon Resource Name (ARN) for
  /// the resource.
  ///
  /// Parameter [allowedWindows] :
  /// Add, change, or remove windows of days and times for when you can,
  /// optionally, allow ARC to start a practice run for a resource.
  ///
  /// The format for allowed windows is: DAY:HH:SS-DAY:HH:SS. Keep in mind, when
  /// you specify dates, that dates and times for practice runs are in UTC.
  /// Also, be aware of potential time adjustments that might be required for
  /// daylight saving time differences. Separate multiple allowed windows with
  /// spaces.
  ///
  /// For example, say you want to allow practice runs only on Wednesdays and
  /// Fridays from noon to 5 p.m. For this scenario, you could set the following
  /// recurring days and times as allowed windows, for example:
  /// <code>Wed-12:00-Wed:17:00 Fri-12:00-Fri:17:00</code>.
  /// <important>
  /// The <code>allowedWindows</code> have to start and end on the same day.
  /// Windows that span multiple days aren't supported.
  /// </important>
  ///
  /// Parameter [blockedDates] :
  /// Add, change, or remove blocked dates for a practice run in zonal
  /// autoshift.
  ///
  /// Optionally, you can block practice runs for specific calendar dates. The
  /// format for blocked dates is: YYYY-MM-DD. Keep in mind, when you specify
  /// dates, that dates and times for practice runs are in UTC. Separate
  /// multiple blocked dates with spaces.
  ///
  /// For example, if you have an application update scheduled to launch on May
  /// 1, 2024, and you don't want practice runs to shift traffic away at that
  /// time, you could set a blocked date for <code>2024-05-01</code>.
  ///
  /// Parameter [blockedWindows] :
  /// Add, change, or remove windows of days and times for when you can,
  /// optionally, block ARC from starting a practice run for a resource.
  ///
  /// The format for blocked windows is: DAY:HH:SS-DAY:HH:SS. Keep in mind, when
  /// you specify dates, that dates and times for practice runs are in UTC.
  /// Also, be aware of potential time adjustments that might be required for
  /// daylight saving time differences. Separate multiple blocked windows with
  /// spaces.
  ///
  /// For example, say you run business report summaries three days a week. For
  /// this scenario, you might set the following recurring days and times as
  /// blocked windows, for example: <code>MON-20:30-21:30 WED-20:30-21:30
  /// FRI-20:30-21:30</code>.
  ///
  /// Parameter [blockingAlarms] :
  /// Add, change, or remove the Amazon CloudWatch alarms that you optionally
  /// specify as the blocking alarms for practice runs.
  ///
  /// Parameter [outcomeAlarms] :
  /// Specify one or more Amazon CloudWatch alarms as the outcome alarms for
  /// practice runs.
  Future<UpdatePracticeRunConfigurationResponse>
      updatePracticeRunConfiguration({
    required String resourceIdentifier,
    List<String>? allowedWindows,
    List<String>? blockedDates,
    List<String>? blockedWindows,
    List<ControlCondition>? blockingAlarms,
    List<ControlCondition>? outcomeAlarms,
  }) async {
    final $payload = <String, dynamic>{
      if (allowedWindows != null) 'allowedWindows': allowedWindows,
      if (blockedDates != null) 'blockedDates': blockedDates,
      if (blockedWindows != null) 'blockedWindows': blockedWindows,
      if (blockingAlarms != null) 'blockingAlarms': blockingAlarms,
      if (outcomeAlarms != null) 'outcomeAlarms': outcomeAlarms,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PATCH',
      requestUri: '/configuration/${Uri.encodeComponent(resourceIdentifier)}',
      exceptionFnMap: _exceptionFns,
    );
    return UpdatePracticeRunConfigurationResponse.fromJson(response);
  }

  /// Deletes the practice run configuration for a resource. Before you can
  /// delete a practice run configuration for a resource., you must disable
  /// zonal autoshift for the resource. Practice runs must be configured for
  /// zonal autoshift to be enabled.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [resourceIdentifier] :
  /// The identifier for the resource that you want to delete the practice run
  /// configuration for. The identifier is the Amazon Resource Name (ARN) for
  /// the resource.
  Future<DeletePracticeRunConfigurationResponse>
      deletePracticeRunConfiguration({
    required String resourceIdentifier,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/configuration/${Uri.encodeComponent(resourceIdentifier)}',
      exceptionFnMap: _exceptionFns,
    );
    return DeletePracticeRunConfigurationResponse.fromJson(response);
  }

  /// A practice run configuration for zonal autoshift is required when you
  /// enable zonal autoshift. A practice run configuration includes
  /// specifications for blocked dates and blocked time windows, and for Amazon
  /// CloudWatch alarms that you create to use with practice runs. The alarms
  /// that you specify are an <i>outcome alarm</i>, to monitor application
  /// health during practice runs and, optionally, a <i>blocking alarm</i>, to
  /// block practice runs from starting.
  ///
  /// When a resource has a practice run configuration, ARC starts zonal shifts
  /// for the resource weekly, to shift traffic for practice runs. Practice runs
  /// help you to ensure that shifting away traffic from an Availability Zone
  /// during an autoshift is safe for your application.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.considerations.html">
  /// Considerations when you configure zonal autoshift</a> in the Amazon
  /// Application Recovery Controller Developer Guide.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [outcomeAlarms] :
  /// <i>Outcome alarms</i> for practice runs are alarms that you specify that
  /// end a practice run when one or more of the alarms is in an
  /// <code>ALARM</code> state.
  ///
  /// Configure one or more of these alarms to monitor the health of your
  /// application when traffic is shifted away from an Availability Zone during
  /// each practice run. You should configure these alarms to go into an
  /// <code>ALARM</code> state if you want to stop a zonal shift, to let traffic
  /// for the resource return to the original Availability Zone.
  ///
  /// Parameter [resourceIdentifier] :
  /// The identifier of the resource that Amazon Web Services shifts traffic for
  /// with a practice run zonal shift. The identifier is the Amazon Resource
  /// Name (ARN) for the resource.
  ///
  /// Amazon Application Recovery Controller currently supports enabling the
  /// following resources for zonal shift and zonal autoshift:
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.ec2-auto-scaling-groups.html">Amazon
  /// EC2 Auto Scaling groups</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.eks.html">Amazon
  /// Elastic Kubernetes Service</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.app-load-balancers.html">Application
  /// Load Balancer</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.network-load-balancers.html">Network
  /// Load Balancer</a>
  /// </li>
  /// </ul>
  ///
  /// Parameter [allowedWindows] :
  /// Optionally, you can allow ARC to start practice runs for specific windows
  /// of days and times.
  ///
  /// The format for allowed windows is: DAY:HH:SS-DAY:HH:SS. Keep in mind, when
  /// you specify dates, that dates and times for practice runs are in UTC.
  /// Also, be aware of potential time adjustments that might be required for
  /// daylight saving time differences. Separate multiple allowed windows with
  /// spaces.
  ///
  /// For example, say you want to allow practice runs only on Wednesdays and
  /// Fridays from noon to 5 p.m. For this scenario, you could set the following
  /// recurring days and times as allowed windows, for example:
  /// <code>Wed-12:00-Wed:17:00 Fri-12:00-Fri:17:00</code>.
  /// <important>
  /// The <code>allowedWindows</code> have to start and end on the same day.
  /// Windows that span multiple days aren't supported.
  /// </important>
  ///
  /// Parameter [blockedDates] :
  /// Optionally, you can block ARC from starting practice runs for a resource
  /// on specific calendar dates.
  ///
  /// The format for blocked dates is: YYYY-MM-DD. Keep in mind, when you
  /// specify dates, that dates and times for practice runs are in UTC. Separate
  /// multiple blocked dates with spaces.
  ///
  /// For example, if you have an application update scheduled to launch on May
  /// 1, 2024, and you don't want practice runs to shift traffic away at that
  /// time, you could set a blocked date for <code>2024-05-01</code>.
  ///
  /// Parameter [blockedWindows] :
  /// Optionally, you can block ARC from starting practice runs for specific
  /// windows of days and times.
  ///
  /// The format for blocked windows is: DAY:HH:SS-DAY:HH:SS. Keep in mind, when
  /// you specify dates, that dates and times for practice runs are in UTC.
  /// Also, be aware of potential time adjustments that might be required for
  /// daylight saving time differences. Separate multiple blocked windows with
  /// spaces.
  ///
  /// For example, say you run business report summaries three days a week. For
  /// this scenario, you could set the following recurring days and times as
  /// blocked windows, for example: <code>Mon:00:00-Mon:10:00
  /// Wed-20:30-Wed:21:30 Fri-20:30-Fri:21:30</code>.
  /// <important>
  /// The <code>blockedWindows</code> have to start and end on the same day.
  /// Windows that span multiple days aren't supported.
  /// </important>
  ///
  /// Parameter [blockingAlarms] :
  /// <i>Blocking alarms</i> for practice runs are optional alarms that you can
  /// specify that block practice runs when one or more of the alarms is in an
  /// <code>ALARM</code> state.
  Future<CreatePracticeRunConfigurationResponse>
      createPracticeRunConfiguration({
    required List<ControlCondition> outcomeAlarms,
    required String resourceIdentifier,
    List<String>? allowedWindows,
    List<String>? blockedDates,
    List<String>? blockedWindows,
    List<ControlCondition>? blockingAlarms,
  }) async {
    final $payload = <String, dynamic>{
      'outcomeAlarms': outcomeAlarms,
      'resourceIdentifier': resourceIdentifier,
      if (allowedWindows != null) 'allowedWindows': allowedWindows,
      if (blockedDates != null) 'blockedDates': blockedDates,
      if (blockedWindows != null) 'blockedWindows': blockedWindows,
      if (blockingAlarms != null) 'blockingAlarms': blockingAlarms,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/configuration',
      exceptionFnMap: _exceptionFns,
    );
    return CreatePracticeRunConfigurationResponse.fromJson(response);
  }

  /// Cancel an in-progress practice run zonal shift in Amazon Application
  /// Recovery Controller.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [zonalShiftId] :
  /// The identifier of a practice run zonal shift in Amazon Application
  /// Recovery Controller that you want to cancel.
  Future<CancelPracticeRunResponse> cancelPracticeRun({
    required String zonalShiftId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/practiceruns/${Uri.encodeComponent(zonalShiftId)}',
      exceptionFnMap: _exceptionFns,
    );
    return CancelPracticeRunResponse.fromJson(response);
  }

  /// Cancel a zonal shift in Amazon Application Recovery Controller. To cancel
  /// the zonal shift, specify the zonal shift ID.
  ///
  /// A zonal shift can be one that you've started for a resource in your Amazon
  /// Web Services account in an Amazon Web Services Region, or it can be a
  /// zonal shift started by a practice run with zonal autoshift.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [zonalShiftId] :
  /// The internally-generated identifier of a zonal shift.
  Future<ZonalShift> cancelZonalShift({
    required String zonalShiftId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/zonalshifts/${Uri.encodeComponent(zonalShiftId)}',
      exceptionFnMap: _exceptionFns,
    );
    return ZonalShift.fromJson(response);
  }

  /// Update an active zonal shift in Amazon Application Recovery Controller in
  /// your Amazon Web Services account. You can update a zonal shift to set a
  /// new expiration, or edit or replace the comment for the zonal shift.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [zonalShiftId] :
  /// The identifier of a zonal shift.
  ///
  /// Parameter [comment] :
  /// A comment that you enter about the zonal shift. Only the latest comment is
  /// retained; no comment history is maintained. A new comment overwrites any
  /// existing comment string.
  ///
  /// Parameter [expiresIn] :
  /// The length of time that you want a zonal shift to be active, which ARC
  /// converts to an expiry time (expiration time). Zonal shifts are temporary.
  /// You can set a zonal shift to be active initially for up to three days (72
  /// hours).
  ///
  /// If you want to still keep traffic away from an Availability Zone, you can
  /// update the zonal shift and set a new expiration. You can also cancel a
  /// zonal shift, before it expires, for example, if you're ready to restore
  /// traffic to the Availability Zone.
  ///
  /// To set a length of time for a zonal shift to be active, specify a whole
  /// number, and then one of the following, with no space:
  ///
  /// <ul>
  /// <li>
  /// <b>A lowercase letter m:</b> To specify that the value is in minutes.
  /// </li>
  /// <li>
  /// <b>A lowercase letter h:</b> To specify that the value is in hours.
  /// </li>
  /// </ul>
  /// For example: <code>20h</code> means the zonal shift expires in 20 hours.
  /// <code>120m</code> means the zonal shift expires in 120 minutes (2 hours).
  Future<ZonalShift> updateZonalShift({
    required String zonalShiftId,
    String? comment,
    String? expiresIn,
  }) async {
    final $payload = <String, dynamic>{
      if (comment != null) 'comment': comment,
      if (expiresIn != null) 'expiresIn': expiresIn,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PATCH',
      requestUri: '/zonalshifts/${Uri.encodeComponent(zonalShiftId)}',
      exceptionFnMap: _exceptionFns,
    );
    return ZonalShift.fromJson(response);
  }

  /// Lists all active and completed zonal shifts in Amazon Application Recovery
  /// Controller in your Amazon Web Services account in this Amazon Web Services
  /// Region. <code>ListZonalShifts</code> returns customer-initiated zonal
  /// shifts, as well as practice run zonal shifts that ARC started on your
  /// behalf for zonal autoshift.
  ///
  /// For more information about listing autoshifts, see <a
  /// href="https://docs.aws.amazon.com/arc-zonal-shift/latest/api/API_ListAutoshifts.html">"&gt;ListAutoshifts</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalServerException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [maxResults] :
  /// The number of objects that you want to return with this call.
  ///
  /// Parameter [nextToken] :
  /// Specifies that you want to receive the next page of results. Valid only if
  /// you received a <code>nextToken</code> response in the previous request. If
  /// you did, it indicates that more output is available. Set this parameter to
  /// the value provided by the previous call's <code>nextToken</code> response
  /// to request the next page of results.
  ///
  /// Parameter [resourceIdentifier] :
  /// The identifier for the resource that you want to list zonal shifts for.
  /// The identifier is the Amazon Resource Name (ARN) for the resource.
  ///
  /// Parameter [status] :
  /// A status for a zonal shift.
  ///
  /// The <code>Status</code> for a zonal shift can have one of the following
  /// values:
  ///
  /// <ul>
  /// <li>
  /// <b>ACTIVE</b>: The zonal shift has been started and is active.
  /// </li>
  /// <li>
  /// <b>EXPIRED</b>: The zonal shift has expired (the expiry time was
  /// exceeded).
  /// </li>
  /// <li>
  /// <b>CANCELED</b>: The zonal shift was canceled.
  /// </li>
  /// </ul>
  Future<ListZonalShiftsResponse> listZonalShifts({
    int? maxResults,
    String? nextToken,
    String? resourceIdentifier,
    ZonalShiftStatus? status,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
      if (resourceIdentifier != null)
        'resourceIdentifier': [resourceIdentifier],
      if (status != null) 'status': [status.value],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/zonalshifts',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListZonalShiftsResponse.fromJson(response);
  }

  /// Start an on-demand practice run zonal shift in Amazon Application Recovery
  /// Controller. With zonal autoshift enabled, you can start an on-demand
  /// practice run to verify preparedness at any time. Amazon Web Services also
  /// runs automated practice runs about weekly when you have enabled zonal
  /// autoshift.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.considerations.html">
  /// Considerations when you configure zonal autoshift</a> in the Amazon
  /// Application Recovery Controller Developer Guide.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [awayFrom] :
  /// The Availability Zone (for example, <code>use1-az1</code>) that traffic is
  /// shifted away from for the resource that you specify for the practice run.
  ///
  /// Parameter [comment] :
  /// The initial comment that you enter about the practice run. Be aware that
  /// this comment can be overwritten by Amazon Web Services if the automatic
  /// check for balanced capacity fails. For more information, see <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.how-it-works.capacity-check.html">
  /// Capacity checks for practice runs</a> in the Amazon Application Recovery
  /// Controller Developer Guide.
  ///
  /// Parameter [resourceIdentifier] :
  /// The identifier for the resource that you want to start a practice run
  /// zonal shift for. The identifier is the Amazon Resource Name (ARN) for the
  /// resource.
  Future<StartPracticeRunResponse> startPracticeRun({
    required String awayFrom,
    required String comment,
    required String resourceIdentifier,
  }) async {
    final $payload = <String, dynamic>{
      'awayFrom': awayFrom,
      'comment': comment,
      'resourceIdentifier': resourceIdentifier,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/practiceruns',
      exceptionFnMap: _exceptionFns,
    );
    return StartPracticeRunResponse.fromJson(response);
  }

  /// You start a zonal shift to temporarily move load balancer traffic away
  /// from an Availability Zone in an Amazon Web Services Region, to help your
  /// application recover immediately, for example, from a developer's bad code
  /// deployment or from an Amazon Web Services infrastructure failure in a
  /// single Availability Zone. You can start a zonal shift in ARC only for
  /// managed resources in your Amazon Web Services account in an Amazon Web
  /// Services Region. Resources are automatically registered with ARC by Amazon
  /// Web Services services.
  ///
  /// Amazon Application Recovery Controller currently supports enabling the
  /// following resources for zonal shift and zonal autoshift:
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.ec2-auto-scaling-groups.html">Amazon
  /// EC2 Auto Scaling groups</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.eks.html">Amazon
  /// Elastic Kubernetes Service</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.app-load-balancers.html">Application
  /// Load Balancer</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.network-load-balancers.html">Network
  /// Load Balancer</a>
  /// </li>
  /// </ul>
  /// When you start a zonal shift, traffic for the resource is no longer routed
  /// to the Availability Zone. The zonal shift is created immediately in ARC.
  /// However, it can take a short time, typically up to a few minutes, for
  /// existing, in-progress connections in the Availability Zone to complete.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.html">Zonal
  /// shift</a> in the Amazon Application Recovery Controller Developer Guide.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictException].
  /// May throw [InternalServerException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [awayFrom] :
  /// The Availability Zone (for example, <code>use1-az1</code>) that traffic is
  /// moved away from for a resource when you start a zonal shift. Until the
  /// zonal shift expires or you cancel it, traffic for the resource is instead
  /// moved to other Availability Zones in the Amazon Web Services Region.
  ///
  /// Parameter [comment] :
  /// A comment that you enter about the zonal shift. Only the latest comment is
  /// retained; no comment history is maintained. A new comment overwrites any
  /// existing comment string.
  ///
  /// Parameter [expiresIn] :
  /// The length of time that you want a zonal shift to be active, which ARC
  /// converts to an expiry time (expiration time). Zonal shifts are temporary.
  /// You can set a zonal shift to be active initially for up to three days (72
  /// hours).
  ///
  /// If you want to still keep traffic away from an Availability Zone, you can
  /// update the zonal shift and set a new expiration. You can also cancel a
  /// zonal shift, before it expires, for example, if you're ready to restore
  /// traffic to the Availability Zone.
  ///
  /// To set a length of time for a zonal shift to be active, specify a whole
  /// number, and then one of the following, with no space:
  ///
  /// <ul>
  /// <li>
  /// <b>A lowercase letter m:</b> To specify that the value is in minutes.
  /// </li>
  /// <li>
  /// <b>A lowercase letter h:</b> To specify that the value is in hours.
  /// </li>
  /// </ul>
  /// For example: <code>20h</code> means the zonal shift expires in 20 hours.
  /// <code>120m</code> means the zonal shift expires in 120 minutes (2 hours).
  ///
  /// Parameter [resourceIdentifier] :
  /// The identifier for the resource that Amazon Web Services shifts traffic
  /// for. The identifier is the Amazon Resource Name (ARN) for the resource.
  ///
  /// Amazon Application Recovery Controller currently supports enabling the
  /// following resources for zonal shift and zonal autoshift:
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.ec2-auto-scaling-groups.html">Amazon
  /// EC2 Auto Scaling groups</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.eks.html">Amazon
  /// Elastic Kubernetes Service</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.app-load-balancers.html">Application
  /// Load Balancer</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.network-load-balancers.html">Network
  /// Load Balancer</a>
  /// </li>
  /// </ul>
  Future<ZonalShift> startZonalShift({
    required String awayFrom,
    required String comment,
    required String expiresIn,
    required String resourceIdentifier,
  }) async {
    final $payload = <String, dynamic>{
      'awayFrom': awayFrom,
      'comment': comment,
      'expiresIn': expiresIn,
      'resourceIdentifier': resourceIdentifier,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/zonalshifts',
      exceptionFnMap: _exceptionFns,
    );
    return ZonalShift.fromJson(response);
  }
}

/// @nodoc
class ListAutoshiftsResponse {
  /// The items in the response list.
  final List<AutoshiftSummary>? items;

  /// Specifies that you want to receive the next page of results. Valid only if
  /// you received a <code>nextToken</code> response in the previous request. If
  /// you did, it indicates that more output is available. Set this parameter to
  /// the value provided by the previous call's <code>nextToken</code> response to
  /// request the next page of results.
  final String? nextToken;

  ListAutoshiftsResponse({
    this.items,
    this.nextToken,
  });

  factory ListAutoshiftsResponse.fromJson(Map<String, dynamic> json) {
    return ListAutoshiftsResponse(
      items: (json['items'] as List?)
          ?.nonNulls
          .map((e) => AutoshiftSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      if (items != null) 'items': items,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class GetAutoshiftObserverNotificationStatusResponse {
  /// The status of autoshift observer notification. If the status is
  /// <code>ENABLED</code>, ARC includes all autoshift events when you use the
  /// Amazon EventBridge pattern <code>Autoshift In Progress</code>. When the
  /// status is <code>DISABLED</code>, ARC includes only autoshift events for
  /// autoshifts when one or more of your resources is included in the autoshift.
  final AutoshiftObserverNotificationStatus status;

  GetAutoshiftObserverNotificationStatusResponse({
    required this.status,
  });

  factory GetAutoshiftObserverNotificationStatusResponse.fromJson(
      Map<String, dynamic> json) {
    return GetAutoshiftObserverNotificationStatusResponse(
      status: AutoshiftObserverNotificationStatus.fromString(
          (json['status'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    return {
      'status': status.value,
    };
  }
}

/// @nodoc
class UpdateAutoshiftObserverNotificationStatusResponse {
  /// The status for autoshift observer notification.
  final AutoshiftObserverNotificationStatus status;

  UpdateAutoshiftObserverNotificationStatusResponse({
    required this.status,
  });

  factory UpdateAutoshiftObserverNotificationStatusResponse.fromJson(
      Map<String, dynamic> json) {
    return UpdateAutoshiftObserverNotificationStatusResponse(
      status: AutoshiftObserverNotificationStatus.fromString(
          (json['status'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    return {
      'status': status.value,
    };
  }
}

/// @nodoc
class GetManagedResourceResponse {
  /// A collection of key-value pairs that indicate whether resources are active
  /// in Availability Zones or not. The key name is the Availability Zone where
  /// the resource is deployed. The value is 1 or 0.
  final Map<String, double> appliedWeights;

  /// The zonal shifts that are currently active for a resource.
  final List<ZonalShiftInResource> zonalShifts;

  /// The Amazon Resource Name (ARN) for the resource.
  final String? arn;

  /// An array of the autoshifts that are active for the resource.
  final List<AutoshiftInResource>? autoshifts;

  /// The name of the resource.
  final String? name;

  /// The practice run configuration for zonal autoshift that's associated with
  /// the resource.
  final PracticeRunConfiguration? practiceRunConfiguration;

  /// The status for zonal autoshift for a resource. When the autoshift status is
  /// <code>ENABLED</code>, Amazon Web Services shifts traffic for a resource away
  /// from an Availability Zone, on your behalf, when Amazon Web Services
  /// determines that there's an issue in the Availability Zone that could
  /// potentially affect customers.
  final ZonalAutoshiftStatus? zonalAutoshiftStatus;

  GetManagedResourceResponse({
    required this.appliedWeights,
    required this.zonalShifts,
    this.arn,
    this.autoshifts,
    this.name,
    this.practiceRunConfiguration,
    this.zonalAutoshiftStatus,
  });

  factory GetManagedResourceResponse.fromJson(Map<String, dynamic> json) {
    return GetManagedResourceResponse(
      appliedWeights: ((json['appliedWeights'] as Map<String, dynamic>?) ??
              const <String, dynamic>{})
          .map((k, e) => MapEntry(k, _s.parseJsonDouble(e)!)),
      zonalShifts: ((json['zonalShifts'] as List?) ?? const [])
          .nonNulls
          .map((e) => ZonalShiftInResource.fromJson(e as Map<String, dynamic>))
          .toList(),
      arn: json['arn'] as String?,
      autoshifts: (json['autoshifts'] as List?)
          ?.nonNulls
          .map((e) => AutoshiftInResource.fromJson(e as Map<String, dynamic>))
          .toList(),
      name: json['name'] as String?,
      practiceRunConfiguration: json['practiceRunConfiguration'] != null
          ? PracticeRunConfiguration.fromJson(
              json['practiceRunConfiguration'] as Map<String, dynamic>)
          : null,
      zonalAutoshiftStatus: (json['zonalAutoshiftStatus'] as String?)
          ?.let(ZonalAutoshiftStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final appliedWeights = this.appliedWeights;
    final zonalShifts = this.zonalShifts;
    final arn = this.arn;
    final autoshifts = this.autoshifts;
    final name = this.name;
    final practiceRunConfiguration = this.practiceRunConfiguration;
    final zonalAutoshiftStatus = this.zonalAutoshiftStatus;
    return {
      'appliedWeights':
          appliedWeights.map((k, e) => MapEntry(k, _s.encodeJsonDouble(e))),
      'zonalShifts': zonalShifts,
      if (arn != null) 'arn': arn,
      if (autoshifts != null) 'autoshifts': autoshifts,
      if (name != null) 'name': name,
      if (practiceRunConfiguration != null)
        'practiceRunConfiguration': practiceRunConfiguration,
      if (zonalAutoshiftStatus != null)
        'zonalAutoshiftStatus': zonalAutoshiftStatus.value,
    };
  }
}

/// @nodoc
class ListManagedResourcesResponse {
  /// The items in the response list.
  final List<ManagedResourceSummary> items;

  /// Specifies that you want to receive the next page of results. Valid only if
  /// you received a <code>nextToken</code> response in the previous request. If
  /// you did, it indicates that more output is available. Set this parameter to
  /// the value provided by the previous call's <code>nextToken</code> response to
  /// request the next page of results.
  final String? nextToken;

  ListManagedResourcesResponse({
    required this.items,
    this.nextToken,
  });

  factory ListManagedResourcesResponse.fromJson(Map<String, dynamic> json) {
    return ListManagedResourcesResponse(
      items: ((json['items'] as List?) ?? const [])
          .nonNulls
          .map(
              (e) => ManagedResourceSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      'items': items,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class UpdateZonalAutoshiftConfigurationResponse {
  /// The identifier for the resource that you updated the zonal autoshift
  /// configuration for. The identifier is the Amazon Resource Name (ARN) for the
  /// resource.
  final String resourceIdentifier;

  /// The updated zonal autoshift status for the resource.
  final ZonalAutoshiftStatus zonalAutoshiftStatus;

  UpdateZonalAutoshiftConfigurationResponse({
    required this.resourceIdentifier,
    required this.zonalAutoshiftStatus,
  });

  factory UpdateZonalAutoshiftConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return UpdateZonalAutoshiftConfigurationResponse(
      resourceIdentifier: (json['resourceIdentifier'] as String?) ?? '',
      zonalAutoshiftStatus: ZonalAutoshiftStatus.fromString(
          (json['zonalAutoshiftStatus'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final resourceIdentifier = this.resourceIdentifier;
    final zonalAutoshiftStatus = this.zonalAutoshiftStatus;
    return {
      'resourceIdentifier': resourceIdentifier,
      'zonalAutoshiftStatus': zonalAutoshiftStatus.value,
    };
  }
}

/// @nodoc
class UpdatePracticeRunConfigurationResponse {
  /// The Amazon Resource Name (ARN) of the resource that you updated the practice
  /// run for.
  final String arn;

  /// The name of the resource that you updated the practice run for.
  final String name;

  /// The practice run configuration that was updated.
  final PracticeRunConfiguration practiceRunConfiguration;

  /// The zonal autoshift status for the resource that you updated the practice
  /// run for.
  final ZonalAutoshiftStatus zonalAutoshiftStatus;

  UpdatePracticeRunConfigurationResponse({
    required this.arn,
    required this.name,
    required this.practiceRunConfiguration,
    required this.zonalAutoshiftStatus,
  });

  factory UpdatePracticeRunConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return UpdatePracticeRunConfigurationResponse(
      arn: (json['arn'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      practiceRunConfiguration: PracticeRunConfiguration.fromJson(
          (json['practiceRunConfiguration'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      zonalAutoshiftStatus: ZonalAutoshiftStatus.fromString(
          (json['zonalAutoshiftStatus'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final name = this.name;
    final practiceRunConfiguration = this.practiceRunConfiguration;
    final zonalAutoshiftStatus = this.zonalAutoshiftStatus;
    return {
      'arn': arn,
      'name': name,
      'practiceRunConfiguration': practiceRunConfiguration,
      'zonalAutoshiftStatus': zonalAutoshiftStatus.value,
    };
  }
}

/// @nodoc
class DeletePracticeRunConfigurationResponse {
  /// The Amazon Resource Name (ARN) of the resource that you deleted the practice
  /// run for.
  final String arn;

  /// The name of the resource that you deleted the practice run for.
  final String name;

  /// The status of zonal autoshift for the resource.
  final ZonalAutoshiftStatus zonalAutoshiftStatus;

  DeletePracticeRunConfigurationResponse({
    required this.arn,
    required this.name,
    required this.zonalAutoshiftStatus,
  });

  factory DeletePracticeRunConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return DeletePracticeRunConfigurationResponse(
      arn: (json['arn'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      zonalAutoshiftStatus: ZonalAutoshiftStatus.fromString(
          (json['zonalAutoshiftStatus'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final name = this.name;
    final zonalAutoshiftStatus = this.zonalAutoshiftStatus;
    return {
      'arn': arn,
      'name': name,
      'zonalAutoshiftStatus': zonalAutoshiftStatus.value,
    };
  }
}

/// @nodoc
class CreatePracticeRunConfigurationResponse {
  /// The Amazon Resource Name (ARN) of the resource that you configured the
  /// practice run for.
  final String arn;

  /// The name of the resource that you configured the practice run for.
  final String name;

  /// A practice run configuration for a resource. Configurations include the
  /// outcome alarm that you specify for practice runs, and, optionally, a
  /// blocking alarm and blocking dates and windows.
  final PracticeRunConfiguration practiceRunConfiguration;

  /// The status for zonal autoshift for a resource. When you specify
  /// <code>ENABLED</code> for the autoshift status, Amazon Web Services shifts
  /// traffic away from shifts away application resource traffic from an
  /// Availability Zone, on your behalf, when internal telemetry indicates that
  /// there is an Availability Zone impairment that could potentially impact
  /// customers.
  ///
  /// When you enable zonal autoshift, you must also configure practice runs for
  /// the resource.
  final ZonalAutoshiftStatus zonalAutoshiftStatus;

  CreatePracticeRunConfigurationResponse({
    required this.arn,
    required this.name,
    required this.practiceRunConfiguration,
    required this.zonalAutoshiftStatus,
  });

  factory CreatePracticeRunConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return CreatePracticeRunConfigurationResponse(
      arn: (json['arn'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      practiceRunConfiguration: PracticeRunConfiguration.fromJson(
          (json['practiceRunConfiguration'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      zonalAutoshiftStatus: ZonalAutoshiftStatus.fromString(
          (json['zonalAutoshiftStatus'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final name = this.name;
    final practiceRunConfiguration = this.practiceRunConfiguration;
    final zonalAutoshiftStatus = this.zonalAutoshiftStatus;
    return {
      'arn': arn,
      'name': name,
      'practiceRunConfiguration': practiceRunConfiguration,
      'zonalAutoshiftStatus': zonalAutoshiftStatus.value,
    };
  }
}

/// @nodoc
class CancelPracticeRunResponse {
  /// The Availability Zone (for example, <code>use1-az1</code>) that traffic was
  /// moved away from for a resource that you specified for the practice run.
  final String awayFrom;

  /// The initial comment that you entered about the practice run. Be aware that
  /// this comment can be overwritten by Amazon Web Services if the automatic
  /// check for balanced capacity fails. For more information, see <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.how-it-works.capacity-check.html">
  /// Capacity checks for practice runs</a> in the Amazon Application Recovery
  /// Controller Developer Guide.
  final String comment;

  /// The expiry time (expiration time) for an on-demand practice run zonal shift
  /// is 30 minutes from the time when you start the practice run, unless you
  /// cancel it before that time. However, be aware that the
  /// <code>expiryTime</code> field for practice run zonal shifts always has a
  /// value of 1 minute.
  final DateTime expiryTime;

  /// The identifier for the resource that you canceled a practice run zonal shift
  /// for. The identifier is the Amazon Resource Name (ARN) for the resource.
  final String resourceIdentifier;

  /// The time (UTC) when the zonal shift starts.
  final DateTime startTime;

  /// A status for the practice run that you canceled (expected status is
  /// <b>CANCELED</b>).
  ///
  /// The <code>Status</code> for a practice run zonal shift can have one of the
  /// following values:
  final ZonalShiftStatus status;

  /// The identifier of the practice run zonal shift in Amazon Application
  /// Recovery Controller that was canceled.
  final String zonalShiftId;

  CancelPracticeRunResponse({
    required this.awayFrom,
    required this.comment,
    required this.expiryTime,
    required this.resourceIdentifier,
    required this.startTime,
    required this.status,
    required this.zonalShiftId,
  });

  factory CancelPracticeRunResponse.fromJson(Map<String, dynamic> json) {
    return CancelPracticeRunResponse(
      awayFrom: (json['awayFrom'] as String?) ?? '',
      comment: (json['comment'] as String?) ?? '',
      expiryTime: nonNullableTimeStampFromJson(json['expiryTime'] ?? 0),
      resourceIdentifier: (json['resourceIdentifier'] as String?) ?? '',
      startTime: nonNullableTimeStampFromJson(json['startTime'] ?? 0),
      status: ZonalShiftStatus.fromString((json['status'] as String?) ?? ''),
      zonalShiftId: (json['zonalShiftId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final awayFrom = this.awayFrom;
    final comment = this.comment;
    final expiryTime = this.expiryTime;
    final resourceIdentifier = this.resourceIdentifier;
    final startTime = this.startTime;
    final status = this.status;
    final zonalShiftId = this.zonalShiftId;
    return {
      'awayFrom': awayFrom,
      'comment': comment,
      'expiryTime': unixTimestampToJson(expiryTime),
      'resourceIdentifier': resourceIdentifier,
      'startTime': unixTimestampToJson(startTime),
      'status': status.value,
      'zonalShiftId': zonalShiftId,
    };
  }
}

/// @nodoc
class ZonalShift {
  /// The Availability Zone (for example, <code>use1-az1</code>) that traffic is
  /// moved away from for a resource when you start a zonal shift. Until the zonal
  /// shift expires or you cancel it, traffic for the resource is instead moved to
  /// other Availability Zones in the Amazon Web Services Region.
  final String awayFrom;

  /// A comment that you enter about the zonal shift. Only the latest comment is
  /// retained; no comment history is maintained. A new comment overwrites any
  /// existing comment string.
  final String comment;

  /// The expiry time (expiration time) for a customer-initiated zonal shift. A
  /// zonal shift is temporary and must be set to expire when you start the zonal
  /// shift. You can initially set a zonal shift to expire in a maximum of three
  /// days (72 hours). However, you can update a zonal shift to set a new
  /// expiration at any time.
  ///
  /// When you start a zonal shift, you specify how long you want it to be active,
  /// which ARC converts to an expiry time (expiration time). You can cancel a
  /// zonal shift when you're ready to restore traffic to the Availability Zone,
  /// or just wait for it to expire. Or you can update the zonal shift to specify
  /// another length of time to expire in.
  final DateTime expiryTime;

  /// The identifier for the resource that Amazon Web Services shifts traffic for.
  /// The identifier is the Amazon Resource Name (ARN) for the resource.
  ///
  /// Amazon Application Recovery Controller currently supports enabling the
  /// following resources for zonal shift and zonal autoshift:
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.ec2-auto-scaling-groups.html">Amazon
  /// EC2 Auto Scaling groups</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.eks.html">Amazon
  /// Elastic Kubernetes Service</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.app-load-balancers.html">Application
  /// Load Balancer</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.network-load-balancers.html">Network
  /// Load Balancer</a>
  /// </li>
  /// </ul>
  final String resourceIdentifier;

  /// The time (UTC) when the zonal shift starts.
  final DateTime startTime;

  /// A status for a zonal shift.
  ///
  /// The <code>Status</code> for a zonal shift can have one of the following
  /// values:
  ///
  /// <ul>
  /// <li>
  /// <b>ACTIVE:</b> The zonal shift has been started and is active.
  /// </li>
  /// <li>
  /// <b>EXPIRED:</b> The zonal shift has expired (the expiry time was exceeded).
  /// </li>
  /// <li>
  /// <b>CANCELED:</b> The zonal shift was canceled.
  /// </li>
  /// </ul>
  final ZonalShiftStatus status;

  /// The identifier of a zonal shift.
  final String zonalShiftId;

  ZonalShift({
    required this.awayFrom,
    required this.comment,
    required this.expiryTime,
    required this.resourceIdentifier,
    required this.startTime,
    required this.status,
    required this.zonalShiftId,
  });

  factory ZonalShift.fromJson(Map<String, dynamic> json) {
    return ZonalShift(
      awayFrom: (json['awayFrom'] as String?) ?? '',
      comment: (json['comment'] as String?) ?? '',
      expiryTime: nonNullableTimeStampFromJson(json['expiryTime'] ?? 0),
      resourceIdentifier: (json['resourceIdentifier'] as String?) ?? '',
      startTime: nonNullableTimeStampFromJson(json['startTime'] ?? 0),
      status: ZonalShiftStatus.fromString((json['status'] as String?) ?? ''),
      zonalShiftId: (json['zonalShiftId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final awayFrom = this.awayFrom;
    final comment = this.comment;
    final expiryTime = this.expiryTime;
    final resourceIdentifier = this.resourceIdentifier;
    final startTime = this.startTime;
    final status = this.status;
    final zonalShiftId = this.zonalShiftId;
    return {
      'awayFrom': awayFrom,
      'comment': comment,
      'expiryTime': unixTimestampToJson(expiryTime),
      'resourceIdentifier': resourceIdentifier,
      'startTime': unixTimestampToJson(startTime),
      'status': status.value,
      'zonalShiftId': zonalShiftId,
    };
  }
}

/// @nodoc
class ListZonalShiftsResponse {
  /// The items in the response list.
  final List<ZonalShiftSummary>? items;

  /// Specifies that you want to receive the next page of results. Valid only if
  /// you received a <code>nextToken</code> response in the previous request. If
  /// you did, it indicates that more output is available. Set this parameter to
  /// the value provided by the previous call's <code>nextToken</code> response to
  /// request the next page of results.
  final String? nextToken;

  ListZonalShiftsResponse({
    this.items,
    this.nextToken,
  });

  factory ListZonalShiftsResponse.fromJson(Map<String, dynamic> json) {
    return ListZonalShiftsResponse(
      items: (json['items'] as List?)
          ?.nonNulls
          .map((e) => ZonalShiftSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final items = this.items;
    final nextToken = this.nextToken;
    return {
      if (items != null) 'items': items,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class StartPracticeRunResponse {
  /// The Availability Zone (for example, <code>use1-az1</code>) that traffic is
  /// shifted away from for the resource that you specify for the practice run.
  final String awayFrom;

  /// The initial comment that you enter about the practice run. Be aware that
  /// this comment can be overwritten by Amazon Web Services if the automatic
  /// check for balanced capacity fails. For more information, see <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.how-it-works.capacity-check.html">
  /// Capacity checks for practice runs</a> in the Amazon Application Recovery
  /// Controller Developer Guide.
  final String comment;

  /// The expiry time (expiration time) for an on-demand practice run zonal shift
  /// is 30 minutes from the time when you start the practice run, unless you
  /// cancel it before that time. However, be aware that the
  /// <code>expiryTime</code> field for practice run zonal shifts always has a
  /// value of 1 minute.
  final DateTime expiryTime;

  /// The identifier for the resource that you want to shift traffic for. The
  /// identifier is the Amazon Resource Name (ARN) for the resource.
  final String resourceIdentifier;

  /// The time (UTC) when the zonal shift starts.
  final DateTime startTime;

  /// A status for the practice run (expected status is <b>ACTIVE</b>).
  final ZonalShiftStatus status;

  /// The identifier of a practice run zonal shift.
  final String zonalShiftId;

  StartPracticeRunResponse({
    required this.awayFrom,
    required this.comment,
    required this.expiryTime,
    required this.resourceIdentifier,
    required this.startTime,
    required this.status,
    required this.zonalShiftId,
  });

  factory StartPracticeRunResponse.fromJson(Map<String, dynamic> json) {
    return StartPracticeRunResponse(
      awayFrom: (json['awayFrom'] as String?) ?? '',
      comment: (json['comment'] as String?) ?? '',
      expiryTime: nonNullableTimeStampFromJson(json['expiryTime'] ?? 0),
      resourceIdentifier: (json['resourceIdentifier'] as String?) ?? '',
      startTime: nonNullableTimeStampFromJson(json['startTime'] ?? 0),
      status: ZonalShiftStatus.fromString((json['status'] as String?) ?? ''),
      zonalShiftId: (json['zonalShiftId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final awayFrom = this.awayFrom;
    final comment = this.comment;
    final expiryTime = this.expiryTime;
    final resourceIdentifier = this.resourceIdentifier;
    final startTime = this.startTime;
    final status = this.status;
    final zonalShiftId = this.zonalShiftId;
    return {
      'awayFrom': awayFrom,
      'comment': comment,
      'expiryTime': unixTimestampToJson(expiryTime),
      'resourceIdentifier': resourceIdentifier,
      'startTime': unixTimestampToJson(startTime),
      'status': status.value,
      'zonalShiftId': zonalShiftId,
    };
  }
}

/// @nodoc
class ZonalShiftStatus {
  static const active = ZonalShiftStatus._('ACTIVE');
  static const expired = ZonalShiftStatus._('EXPIRED');
  static const canceled = ZonalShiftStatus._('CANCELED');

  final String value;

  const ZonalShiftStatus._(this.value);

  static const values = [active, expired, canceled];

  static ZonalShiftStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ZonalShiftStatus._(value));

  @override
  bool operator ==(other) => other is ZonalShiftStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Lists information about zonal shifts in Amazon Application Recovery
/// Controller, including zonal shifts that you start yourself and zonal shifts
/// that ARC starts on your behalf for practice runs with zonal autoshift.
///
/// Zonal shifts are temporary, including customer-initiated zonal shifts and
/// the zonal autoshift practice run zonal shifts that ARC starts weekly, on
/// your behalf. A zonal shift that a customer starts can be active for up to
/// three days (72 hours). A practice run zonal shift has a 30 minute duration.
///
/// @nodoc
class ZonalShiftSummary {
  /// The Availability Zone (for example, <code>use1-az1</code>) that traffic is
  /// moved away from for a resource when you start a zonal shift. Until the zonal
  /// shift expires or you cancel it, traffic for the resource is instead moved to
  /// other Availability Zones in the Amazon Web Services Region.
  final String awayFrom;

  /// A comment that you enter about the zonal shift. Only the latest comment is
  /// retained; no comment history is maintained. That is, a new comment
  /// overwrites any existing comment string.
  final String comment;

  /// The expiry time (expiration time) for a customer-initiated zonal shift. A
  /// zonal shift is temporary and must be set to expire when you start the zonal
  /// shift. You can initially set a zonal shift to expire in a maximum of three
  /// days (72 hours). However, you can update a zonal shift to set a new
  /// expiration at any time.
  ///
  /// When you start a zonal shift, you specify how long you want it to be active,
  /// which ARC converts to an expiry time (expiration time). You can cancel a
  /// zonal shift when you're ready to restore traffic to the Availability Zone,
  /// or just wait for it to expire. Or you can update the zonal shift to specify
  /// another length of time to expire in.
  final DateTime expiryTime;

  /// The identifier for the resource to include in a zonal shift. The identifier
  /// is the Amazon Resource Name (ARN) for the resource.
  ///
  /// Amazon Application Recovery Controller currently supports enabling the
  /// following resources for zonal shift and zonal autoshift:
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.ec2-auto-scaling-groups.html">Amazon
  /// EC2 Auto Scaling groups</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.eks.html">Amazon
  /// Elastic Kubernetes Service</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.app-load-balancers.html">Application
  /// Load Balancers</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.network-load-balancers.html">Network
  /// Load Balancers</a>
  /// </li>
  /// </ul>
  final String resourceIdentifier;

  /// The time (UTC) when the zonal shift starts.
  final DateTime startTime;

  /// A status for a zonal shift.
  ///
  /// The <code>Status</code> for a zonal shift can have one of the following
  /// values:
  ///
  /// <ul>
  /// <li>
  /// <b>ACTIVE:</b> The zonal shift has been started and is active.
  /// </li>
  /// <li>
  /// <b>EXPIRED:</b> The zonal shift has expired (the expiry time was exceeded).
  /// </li>
  /// <li>
  /// <b>CANCELED:</b> The zonal shift was canceled.
  /// </li>
  /// </ul>
  final ZonalShiftStatus status;

  /// The identifier of a zonal shift.
  final String zonalShiftId;

  /// The outcome, or end state, of a practice run. The following values can be
  /// returned:
  ///
  /// <ul>
  /// <li>
  /// <b>PENDING:</b> Outcome value when the practice run is in progress.
  /// </li>
  /// <li>
  /// <b>SUCCEEDED:</b> Outcome value when the outcome alarm specified for the
  /// practice run configuration does not go into an <code>ALARM</code> state
  /// during the practice run, and the practice run was not interrupted before it
  /// completed.
  /// </li>
  /// <li>
  /// <b>INTERRUPTED:</b> Outcome value when the practice run did not run for the
  /// expected 30 minutes or there was another problem with the practice run that
  /// created an inconclusive outcome.
  /// </li>
  /// <li>
  /// <b>FAILED:</b> Outcome value when the outcome alarm specified for the
  /// practice run configuration goes into an <code>ALARM</code> state during the
  /// practice run, and the practice run was not interrupted before it completed.
  /// </li>
  /// <li>
  /// <b>CAPACITY_CHECK_FAILED:</b> The check for balanced capacity across
  /// Availability Zones for your load balancing and Auto Scaling group resources
  /// failed.
  /// </li>
  /// </ul>
  /// For more information about practice run outcomes, see <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.configure.html">
  /// Considerations when you configure zonal autoshift</a> in the Amazon
  /// Application Recovery Controller Developer Guide.
  final PracticeRunOutcome? practiceRunOutcome;

  /// Defines the zonal shift type.
  final ShiftType? shiftType;

  ZonalShiftSummary({
    required this.awayFrom,
    required this.comment,
    required this.expiryTime,
    required this.resourceIdentifier,
    required this.startTime,
    required this.status,
    required this.zonalShiftId,
    this.practiceRunOutcome,
    this.shiftType,
  });

  factory ZonalShiftSummary.fromJson(Map<String, dynamic> json) {
    return ZonalShiftSummary(
      awayFrom: (json['awayFrom'] as String?) ?? '',
      comment: (json['comment'] as String?) ?? '',
      expiryTime: nonNullableTimeStampFromJson(json['expiryTime'] ?? 0),
      resourceIdentifier: (json['resourceIdentifier'] as String?) ?? '',
      startTime: nonNullableTimeStampFromJson(json['startTime'] ?? 0),
      status: ZonalShiftStatus.fromString((json['status'] as String?) ?? ''),
      zonalShiftId: (json['zonalShiftId'] as String?) ?? '',
      practiceRunOutcome: (json['practiceRunOutcome'] as String?)
          ?.let(PracticeRunOutcome.fromString),
      shiftType: (json['shiftType'] as String?)?.let(ShiftType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final awayFrom = this.awayFrom;
    final comment = this.comment;
    final expiryTime = this.expiryTime;
    final resourceIdentifier = this.resourceIdentifier;
    final startTime = this.startTime;
    final status = this.status;
    final zonalShiftId = this.zonalShiftId;
    final practiceRunOutcome = this.practiceRunOutcome;
    final shiftType = this.shiftType;
    return {
      'awayFrom': awayFrom,
      'comment': comment,
      'expiryTime': unixTimestampToJson(expiryTime),
      'resourceIdentifier': resourceIdentifier,
      'startTime': unixTimestampToJson(startTime),
      'status': status.value,
      'zonalShiftId': zonalShiftId,
      if (practiceRunOutcome != null)
        'practiceRunOutcome': practiceRunOutcome.value,
      if (shiftType != null) 'shiftType': shiftType.value,
    };
  }
}

/// @nodoc
class ShiftType {
  static const zonalShift = ShiftType._('ZONAL_SHIFT');
  static const practiceRun = ShiftType._('PRACTICE_RUN');
  static const fisExperiment = ShiftType._('FIS_EXPERIMENT');
  static const zonalAutoshift = ShiftType._('ZONAL_AUTOSHIFT');

  final String value;

  const ShiftType._(this.value);

  static const values = [
    zonalShift,
    practiceRun,
    fisExperiment,
    zonalAutoshift
  ];

  static ShiftType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ShiftType._(value));

  @override
  bool operator ==(other) => other is ShiftType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class PracticeRunOutcome {
  static const failed = PracticeRunOutcome._('FAILED');
  static const interrupted = PracticeRunOutcome._('INTERRUPTED');
  static const pending = PracticeRunOutcome._('PENDING');
  static const succeeded = PracticeRunOutcome._('SUCCEEDED');
  static const capacityCheckFailed =
      PracticeRunOutcome._('CAPACITY_CHECK_FAILED');

  final String value;

  const PracticeRunOutcome._(this.value);

  static const values = [
    failed,
    interrupted,
    pending,
    succeeded,
    capacityCheckFailed
  ];

  static PracticeRunOutcome fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PracticeRunOutcome._(value));

  @override
  bool operator ==(other) =>
      other is PracticeRunOutcome && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ZonalAutoshiftStatus {
  static const enabled = ZonalAutoshiftStatus._('ENABLED');
  static const disabled = ZonalAutoshiftStatus._('DISABLED');

  final String value;

  const ZonalAutoshiftStatus._(this.value);

  static const values = [enabled, disabled];

  static ZonalAutoshiftStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ZonalAutoshiftStatus._(value));

  @override
  bool operator ==(other) =>
      other is ZonalAutoshiftStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A practice run configuration for a resource includes the Amazon CloudWatch
/// alarms that you've specified for a practice run, as well as any blocked
/// dates or blocked windows for the practice run. When a resource has a
/// practice run configuration, ARC shifts traffic for the resource weekly for
/// practice runs.
///
/// Practice runs are required for zonal autoshift. The zonal shifts that ARC
/// starts for practice runs help you to ensure that shifting away traffic from
/// an Availability Zone during an autoshift is safe for your application.
///
/// You can update or delete a practice run configuration. Before you delete a
/// practice run configuration, you must disable zonal autoshift for the
/// resource. A practice run configuration is required when zonal autoshift is
/// enabled.
///
/// @nodoc
class PracticeRunConfiguration {
  /// <i>Outcome alarms</i> for practice runs are alarms that you specify that end
  /// a practice run when one or more of the alarms is in an <code>ALARM</code>
  /// state.
  final List<ControlCondition> outcomeAlarms;

  /// An array of one or more windows of days and times that you can allow ARC to
  /// start practice runs for a resource.
  ///
  /// For example, say you want to allow practice runs only on Wednesdays and
  /// Fridays from noon to 5 p.m. For this scenario, you could set the following
  /// recurring days and times as allowed windows, for example:
  /// <code>Wed-12:00-Wed:17:00 Fri-12:00-Fri:17:00</code>.
  ///
  /// The <code>allowedWindows</code> have to start and end on the same day.
  /// Windows that span multiple days aren't supported.
  final List<String>? allowedWindows;

  /// An array of one or more dates that you can specify when Amazon Web Services
  /// does not start practice runs for a resource.
  ///
  /// Specify blocked dates, in UTC, in the format <code>YYYY-MM-DD</code>,
  /// separated by spaces.
  final List<String>? blockedDates;

  /// An array of one or more windows of days and times that you can block ARC
  /// from starting practice runs for a resource.
  ///
  /// Specify the blocked windows in UTC, using the format
  /// <code>DAY:HH:MM-DAY:HH:MM</code>, separated by spaces. For example,
  /// <code>MON:18:30-MON:19:30 TUE:18:30-TUE:19:30</code>.
  ///
  /// The <code>blockedWindows</code> have to start and end on the same day.
  /// Windows that span multiple days aren't supported.
  final List<String>? blockedWindows;

  /// <i>Blocking alarms</i> for practice runs are optional alarms that you can
  /// specify that block practice runs when one or more of the alarms is in an
  /// <code>ALARM</code> state.
  final List<ControlCondition>? blockingAlarms;

  PracticeRunConfiguration({
    required this.outcomeAlarms,
    this.allowedWindows,
    this.blockedDates,
    this.blockedWindows,
    this.blockingAlarms,
  });

  factory PracticeRunConfiguration.fromJson(Map<String, dynamic> json) {
    return PracticeRunConfiguration(
      outcomeAlarms: ((json['outcomeAlarms'] as List?) ?? const [])
          .nonNulls
          .map((e) => ControlCondition.fromJson(e as Map<String, dynamic>))
          .toList(),
      allowedWindows: (json['allowedWindows'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      blockedDates: (json['blockedDates'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      blockedWindows: (json['blockedWindows'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      blockingAlarms: (json['blockingAlarms'] as List?)
          ?.nonNulls
          .map((e) => ControlCondition.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final outcomeAlarms = this.outcomeAlarms;
    final allowedWindows = this.allowedWindows;
    final blockedDates = this.blockedDates;
    final blockedWindows = this.blockedWindows;
    final blockingAlarms = this.blockingAlarms;
    return {
      'outcomeAlarms': outcomeAlarms,
      if (allowedWindows != null) 'allowedWindows': allowedWindows,
      if (blockedDates != null) 'blockedDates': blockedDates,
      if (blockedWindows != null) 'blockedWindows': blockedWindows,
      if (blockingAlarms != null) 'blockingAlarms': blockingAlarms,
    };
  }
}

/// A control condition is an alarm that you specify for a practice run. When
/// you configure practice runs with zonal autoshift for a resource, you specify
/// Amazon CloudWatch alarms, which you create in CloudWatch to use with the
/// practice run. The alarms that you specify are an <i>outcome alarm</i>, to
/// monitor application health during practice runs and, optionally, a
/// <i>blocking alarm</i>, to block practice runs from starting or to interrupt
/// a practice run in progress.
///
/// Control condition alarms do not apply for autoshifts.
///
/// For more information, see <a
/// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.considerations.html">
/// Considerations when you configure zonal autoshift</a> in the Amazon
/// Application Recovery Controller Developer Guide.
///
/// @nodoc
class ControlCondition {
  /// The Amazon Resource Name (ARN) for an Amazon CloudWatch alarm that you
  /// specify as a control condition for a practice run.
  final String alarmIdentifier;

  /// The type of alarm specified for a practice run. You can only specify Amazon
  /// CloudWatch alarms for practice runs, so the only valid value is
  /// <code>CLOUDWATCH</code>.
  final ControlConditionType type;

  ControlCondition({
    required this.alarmIdentifier,
    required this.type,
  });

  factory ControlCondition.fromJson(Map<String, dynamic> json) {
    return ControlCondition(
      alarmIdentifier: (json['alarmIdentifier'] as String?) ?? '',
      type: ControlConditionType.fromString((json['type'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final alarmIdentifier = this.alarmIdentifier;
    final type = this.type;
    return {
      'alarmIdentifier': alarmIdentifier,
      'type': type.value,
    };
  }
}

/// @nodoc
class ControlConditionType {
  static const cloudwatch = ControlConditionType._('CLOUDWATCH');

  final String value;

  const ControlConditionType._(this.value);

  static const values = [cloudwatch];

  static ControlConditionType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ControlConditionType._(value));

  @override
  bool operator ==(other) =>
      other is ControlConditionType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A complex structure for a managed resource in an Amazon Web Services account
/// with information about zonal shifts and autoshifts.
///
/// You can start a zonal shift in ARC for a managed resource to temporarily
/// move traffic for the resource away from an Availability Zone in an Amazon
/// Web Services Region. You can also configure zonal autoshift for a managed
/// resource.
/// <note>
/// At this time, managed resources are Amazon EC2 Auto Scaling groups, Amazon
/// Elastic Kubernetes Service, Network Load Balancers, and Application Load
/// Balancer.
/// </note>
///
/// @nodoc
class ManagedResourceSummary {
  /// The Availability Zones that a resource is deployed in.
  final List<String> availabilityZones;

  /// A collection of key-value pairs that indicate whether resources are active
  /// in Availability Zones or not. The key name is the Availability Zone where
  /// the resource is deployed. The value is 1 or 0.
  final Map<String, double>? appliedWeights;

  /// The Amazon Resource Name (ARN) for the managed resource.
  final String? arn;

  /// An array of the autoshifts that have been completed for a resource.
  final List<AutoshiftInResource>? autoshifts;

  /// The name of the managed resource.
  final String? name;

  /// This status tracks whether a practice run configuration exists for a
  /// resource. When you configure a practice run for a resource so that a
  /// practice run configuration exists, ARC sets this value to
  /// <code>ENABLED</code>. If a you have not configured a practice run for the
  /// resource, or delete a practice run configuration, ARC sets the value to
  /// <code>DISABLED</code>.
  ///
  /// ARC updates this status; you can't set a practice run status to
  /// <code>ENABLED</code> or <code>DISABLED</code>.
  final ZonalAutoshiftStatus? practiceRunStatus;

  /// The status of autoshift for a resource. When you configure zonal autoshift
  /// for a resource, you can set the value of the status to <code>ENABLED</code>
  /// or <code>DISABLED</code>.
  final ZonalAutoshiftStatus? zonalAutoshiftStatus;

  /// An array of the zonal shifts for a resource.
  final List<ZonalShiftInResource>? zonalShifts;

  ManagedResourceSummary({
    required this.availabilityZones,
    this.appliedWeights,
    this.arn,
    this.autoshifts,
    this.name,
    this.practiceRunStatus,
    this.zonalAutoshiftStatus,
    this.zonalShifts,
  });

  factory ManagedResourceSummary.fromJson(Map<String, dynamic> json) {
    return ManagedResourceSummary(
      availabilityZones: ((json['availabilityZones'] as List?) ?? const [])
          .nonNulls
          .map((e) => e as String)
          .toList(),
      appliedWeights: (json['appliedWeights'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, _s.parseJsonDouble(e)!)),
      arn: json['arn'] as String?,
      autoshifts: (json['autoshifts'] as List?)
          ?.nonNulls
          .map((e) => AutoshiftInResource.fromJson(e as Map<String, dynamic>))
          .toList(),
      name: json['name'] as String?,
      practiceRunStatus: (json['practiceRunStatus'] as String?)
          ?.let(ZonalAutoshiftStatus.fromString),
      zonalAutoshiftStatus: (json['zonalAutoshiftStatus'] as String?)
          ?.let(ZonalAutoshiftStatus.fromString),
      zonalShifts: (json['zonalShifts'] as List?)
          ?.nonNulls
          .map((e) => ZonalShiftInResource.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final availabilityZones = this.availabilityZones;
    final appliedWeights = this.appliedWeights;
    final arn = this.arn;
    final autoshifts = this.autoshifts;
    final name = this.name;
    final practiceRunStatus = this.practiceRunStatus;
    final zonalAutoshiftStatus = this.zonalAutoshiftStatus;
    final zonalShifts = this.zonalShifts;
    return {
      'availabilityZones': availabilityZones,
      if (appliedWeights != null)
        'appliedWeights':
            appliedWeights.map((k, e) => MapEntry(k, _s.encodeJsonDouble(e))),
      if (arn != null) 'arn': arn,
      if (autoshifts != null) 'autoshifts': autoshifts,
      if (name != null) 'name': name,
      if (practiceRunStatus != null)
        'practiceRunStatus': practiceRunStatus.value,
      if (zonalAutoshiftStatus != null)
        'zonalAutoshiftStatus': zonalAutoshiftStatus.value,
      if (zonalShifts != null) 'zonalShifts': zonalShifts,
    };
  }
}

/// A complex structure that lists an autoshift that is currently active for a
/// managed resource and information about the autoshift.
///
/// For more information, see <a
/// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.how-it-works.html">How
/// zonal autoshift and practice runs work</a> in the Amazon Application
/// Recovery Controller Developer Guide.
///
/// @nodoc
class AutoshiftInResource {
  /// The <code>appliedStatus</code> field specifies which application traffic
  /// shift is in effect for a resource when there is more than one active traffic
  /// shift. There can be more than one application traffic shift in progress at
  /// the same time - that is, practice run zonal shifts, customer-initiated zonal
  /// shifts, or an autoshift. The <code>appliedStatus</code> field for a shift
  /// that is in progress for a resource can have one of two values:
  /// <code>APPLIED</code> or <code>NOT_APPLIED</code>. The zonal shift or
  /// autoshift that is currently in effect for the resource has an
  /// <code>appliedStatus</code> set to <code>APPLIED</code>.
  ///
  /// The overall principle for precedence is that zonal shifts that you start as
  /// a customer take precedence autoshifts, which take precedence over practice
  /// runs. That is, customer-initiated zonal shifts &gt; autoshifts &gt; practice
  /// run zonal shifts.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.how-it-works.html">How
  /// zonal autoshift and practice runs work</a> in the Amazon Application
  /// Recovery Controller Developer Guide.
  final AutoshiftAppliedStatus appliedStatus;

  /// The Availability Zone (for example, <code>use1-az1</code>) that traffic is
  /// shifted away from for a resource, when Amazon Web Services starts an
  /// autoshift. Until the autoshift ends, traffic for the resource is instead
  /// directed to other Availability Zones in the Amazon Web Services Region. An
  /// autoshift can end for a resource, for example, when Amazon Web Services ends
  /// the autoshift for the Availability Zone or when you disable zonal autoshift
  /// for the resource.
  final String awayFrom;

  /// The time (UTC) when the autoshift started.
  final DateTime startTime;

  AutoshiftInResource({
    required this.appliedStatus,
    required this.awayFrom,
    required this.startTime,
  });

  factory AutoshiftInResource.fromJson(Map<String, dynamic> json) {
    return AutoshiftInResource(
      appliedStatus: AutoshiftAppliedStatus.fromString(
          (json['appliedStatus'] as String?) ?? ''),
      awayFrom: (json['awayFrom'] as String?) ?? '',
      startTime: nonNullableTimeStampFromJson(json['startTime'] ?? 0),
    );
  }

  Map<String, dynamic> toJson() {
    final appliedStatus = this.appliedStatus;
    final awayFrom = this.awayFrom;
    final startTime = this.startTime;
    return {
      'appliedStatus': appliedStatus.value,
      'awayFrom': awayFrom,
      'startTime': unixTimestampToJson(startTime),
    };
  }
}

/// @nodoc
class AutoshiftAppliedStatus {
  static const applied = AutoshiftAppliedStatus._('APPLIED');
  static const notApplied = AutoshiftAppliedStatus._('NOT_APPLIED');

  final String value;

  const AutoshiftAppliedStatus._(this.value);

  static const values = [applied, notApplied];

  static AutoshiftAppliedStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AutoshiftAppliedStatus._(value));

  @override
  bool operator ==(other) =>
      other is AutoshiftAppliedStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A complex structure that lists the zonal shifts for a managed resource and
/// their statuses for the resource.
///
/// @nodoc
class ZonalShiftInResource {
  /// The <code>appliedStatus</code> field specifies which application traffic
  /// shift is in effect for a resource when there is more than one active traffic
  /// shift. There can be more than one application traffic shift in progress at
  /// the same time - that is, practice run zonal shifts, customer-initiated zonal
  /// shifts, or an autoshift. The <code>appliedStatus</code> field for a shift
  /// that is in progress for a resource can have one of two values:
  /// <code>APPLIED</code> or <code>NOT_APPLIED</code>. The zonal shift or
  /// autoshift that is currently in effect for the resource has an
  /// <code>appliedStatus</code> set to <code>APPLIED</code>.
  ///
  /// The overall principle for precedence is that zonal shifts that you start as
  /// a customer take precedence autoshifts, which take precedence over practice
  /// runs. That is, customer-initiated zonal shifts &gt; autoshifts &gt; practice
  /// run zonal shifts.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.how-it-works.html">How
  /// zonal autoshift and practice runs work</a> in the Amazon Application
  /// Recovery Controller Developer Guide.
  final AppliedStatus appliedStatus;

  /// The Availability Zone (for example, <code>use1-az1</code>) that traffic is
  /// moved away from for a resource when you start a zonal shift. Until the zonal
  /// shift expires or you cancel it, traffic for the resource is instead moved to
  /// other Availability Zones in the Amazon Web Services Region.
  final String awayFrom;

  /// A comment that you enter for a customer-initiated zonal shift. Only the
  /// latest comment is retained; no comment history is maintained. That is, a new
  /// comment overwrites any existing comment string.
  final String comment;

  /// The expiry time (expiration time) for a customer-initiated zonal shift. A
  /// zonal shift is temporary and must be set to expire when you start the zonal
  /// shift. You can initially set a zonal shift to expire in a maximum of three
  /// days (72 hours). However, you can update a zonal shift to set a new
  /// expiration at any time.
  ///
  /// When you start a zonal shift, you specify how long you want it to be active,
  /// which ARC converts to an expiry time (expiration time). You can cancel a
  /// zonal shift when you're ready to restore traffic to the Availability Zone,
  /// or just wait for it to expire. Or you can update the zonal shift to specify
  /// another length of time to expire in.
  final DateTime expiryTime;

  /// The identifier for the resource to include in a zonal shift. The identifier
  /// is the Amazon Resource Name (ARN) for the resource.
  ///
  /// Amazon Application Recovery Controller currently supports enabling the
  /// following resources for zonal shift and zonal autoshift:
  ///
  /// <ul>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.ec2-auto-scaling-groups.html">Amazon
  /// EC2 Auto Scaling groups</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.eks.html">Amazon
  /// Elastic Kubernetes Service</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.app-load-balancers.html">Application
  /// Load Balancer</a>
  /// </li>
  /// <li>
  /// <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.network-load-balancers.html">Network
  /// Load Balancer</a>
  /// </li>
  /// </ul>
  final String resourceIdentifier;

  /// The time (UTC) when the zonal shift starts.
  final DateTime startTime;

  /// The identifier of a zonal shift.
  final String zonalShiftId;

  /// The outcome, or end state, returned for a practice run. The following values
  /// can be returned:
  ///
  /// <ul>
  /// <li>
  /// <b>PENDING:</b> Outcome value when a practice run is in progress.
  /// </li>
  /// <li>
  /// <b>SUCCEEDED:</b> Outcome value when the outcome alarm specified for the
  /// practice run configuration does not go into an <code>ALARM</code> state
  /// during the practice run, and the practice run was not interrupted before it
  /// completed the expected 30 minute zonal shift.
  /// </li>
  /// <li>
  /// <b>INTERRUPTED:</b> Outcome value when the practice run was stopped before
  /// the expected 30 minute zonal shift duration, or there was another problem
  /// with the practice run that created an inconclusive outcome.
  /// </li>
  /// <li>
  /// <b>FAILED:</b> Outcome value when the outcome alarm specified for the
  /// practice run configuration goes into an <code>ALARM</code> state during the
  /// practice run, and the practice run was not interrupted before it completed.
  /// </li>
  /// <li>
  /// <b>CAPACITY_CHECK_FAILED:</b> The check for balanced capacity across
  /// Availability Zones for your load balancing and Auto Scaling group resources
  /// failed.
  /// </li>
  /// </ul>
  /// For more information about practice run outcomes, see <a
  /// href="https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.configure.html">
  /// Considerations when you configure zonal autoshift</a> in the Amazon
  /// Application Recovery Controller Developer Guide.
  final PracticeRunOutcome? practiceRunOutcome;

  /// Defines the zonal shift type.
  final ShiftType? shiftType;

  ZonalShiftInResource({
    required this.appliedStatus,
    required this.awayFrom,
    required this.comment,
    required this.expiryTime,
    required this.resourceIdentifier,
    required this.startTime,
    required this.zonalShiftId,
    this.practiceRunOutcome,
    this.shiftType,
  });

  factory ZonalShiftInResource.fromJson(Map<String, dynamic> json) {
    return ZonalShiftInResource(
      appliedStatus:
          AppliedStatus.fromString((json['appliedStatus'] as String?) ?? ''),
      awayFrom: (json['awayFrom'] as String?) ?? '',
      comment: (json['comment'] as String?) ?? '',
      expiryTime: nonNullableTimeStampFromJson(json['expiryTime'] ?? 0),
      resourceIdentifier: (json['resourceIdentifier'] as String?) ?? '',
      startTime: nonNullableTimeStampFromJson(json['startTime'] ?? 0),
      zonalShiftId: (json['zonalShiftId'] as String?) ?? '',
      practiceRunOutcome: (json['practiceRunOutcome'] as String?)
          ?.let(PracticeRunOutcome.fromString),
      shiftType: (json['shiftType'] as String?)?.let(ShiftType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final appliedStatus = this.appliedStatus;
    final awayFrom = this.awayFrom;
    final comment = this.comment;
    final expiryTime = this.expiryTime;
    final resourceIdentifier = this.resourceIdentifier;
    final startTime = this.startTime;
    final zonalShiftId = this.zonalShiftId;
    final practiceRunOutcome = this.practiceRunOutcome;
    final shiftType = this.shiftType;
    return {
      'appliedStatus': appliedStatus.value,
      'awayFrom': awayFrom,
      'comment': comment,
      'expiryTime': unixTimestampToJson(expiryTime),
      'resourceIdentifier': resourceIdentifier,
      'startTime': unixTimestampToJson(startTime),
      'zonalShiftId': zonalShiftId,
      if (practiceRunOutcome != null)
        'practiceRunOutcome': practiceRunOutcome.value,
      if (shiftType != null) 'shiftType': shiftType.value,
    };
  }
}

/// @nodoc
class AppliedStatus {
  static const applied = AppliedStatus._('APPLIED');
  static const notApplied = AppliedStatus._('NOT_APPLIED');

  final String value;

  const AppliedStatus._(this.value);

  static const values = [applied, notApplied];

  static AppliedStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AppliedStatus._(value));

  @override
  bool operator ==(other) => other is AppliedStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class AutoshiftObserverNotificationStatus {
  static const enabled = AutoshiftObserverNotificationStatus._('ENABLED');
  static const disabled = AutoshiftObserverNotificationStatus._('DISABLED');

  final String value;

  const AutoshiftObserverNotificationStatus._(this.value);

  static const values = [enabled, disabled];

  static AutoshiftObserverNotificationStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AutoshiftObserverNotificationStatus._(value));

  @override
  bool operator ==(other) =>
      other is AutoshiftObserverNotificationStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Information about an autoshift. Amazon Web Services starts an autoshift to
/// temporarily move traffic for a resource away from an Availability Zone in an
/// Amazon Web Services Region when Amazon Web Services determines that there's
/// an issue in the Availability Zone that could potentially affect customers.
/// You can configure zonal autoshift in ARC for managed resources in your
/// Amazon Web Services account in a Region. Supported Amazon Web Services
/// resources are automatically registered with ARC.
///
/// Autoshifts are temporary. When the Availability Zone recovers, Amazon Web
/// Services ends the autoshift, and traffic for the resource is no longer
/// directed to the other Availability Zones in the Region.
///
/// You can stop an autoshift for a resource by disabling zonal autoshift.
///
/// @nodoc
class AutoshiftSummary {
  /// The Availability Zone (for example, <code>use1-az1</code>) that traffic is
  /// shifted away from for a resource when Amazon Web Services starts an
  /// autoshift. Until the autoshift ends, traffic for the resource is instead
  /// directed to other Availability Zones in the Amazon Web Services Region. An
  /// autoshift can end for a resource, for example, when Amazon Web Services ends
  /// the autoshift for the Availability Zone or when you disable zonal autoshift
  /// for the resource.
  final String awayFrom;

  /// The time (in UTC) when the autoshift started.
  final DateTime startTime;

  /// The status for an autoshift.
  final AutoshiftExecutionStatus status;

  /// The time (in UTC) when the autoshift ended.
  final DateTime? endTime;

  AutoshiftSummary({
    required this.awayFrom,
    required this.startTime,
    required this.status,
    this.endTime,
  });

  factory AutoshiftSummary.fromJson(Map<String, dynamic> json) {
    return AutoshiftSummary(
      awayFrom: (json['awayFrom'] as String?) ?? '',
      startTime: nonNullableTimeStampFromJson(json['startTime'] ?? 0),
      status: AutoshiftExecutionStatus.fromString(
          (json['status'] as String?) ?? ''),
      endTime: timeStampFromJson(json['endTime']),
    );
  }

  Map<String, dynamic> toJson() {
    final awayFrom = this.awayFrom;
    final startTime = this.startTime;
    final status = this.status;
    final endTime = this.endTime;
    return {
      'awayFrom': awayFrom,
      'startTime': unixTimestampToJson(startTime),
      'status': status.value,
      if (endTime != null) 'endTime': unixTimestampToJson(endTime),
    };
  }
}

/// @nodoc
class AutoshiftExecutionStatus {
  static const active = AutoshiftExecutionStatus._('ACTIVE');
  static const completed = AutoshiftExecutionStatus._('COMPLETED');

  final String value;

  const AutoshiftExecutionStatus._(this.value);

  static const values = [active, completed];

  static AutoshiftExecutionStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AutoshiftExecutionStatus._(value));

  @override
  bool operator ==(other) =>
      other is AutoshiftExecutionStatus && other.value == value;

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
  'ThrottlingException': (type, message) =>
      ThrottlingException(type: type, message: message),
  'ValidationException': (type, message) =>
      ValidationException(type: type, message: message),
};
