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

import 'v2019_10_15.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// This CodeStar Notifications API Reference provides descriptions and usage
/// examples of the operations and data types for the CodeStar Notifications
/// API. You can use the CodeStar Notifications API to work with the following
/// objects:
///
/// Notification rules, by calling the following:
///
/// <ul>
/// <li>
/// <a>CreateNotificationRule</a>, which creates a notification rule for a
/// resource in your account.
/// </li>
/// <li>
/// <a>DeleteNotificationRule</a>, which deletes a notification rule.
/// </li>
/// <li>
/// <a>DescribeNotificationRule</a>, which provides information about a
/// notification rule.
/// </li>
/// <li>
/// <a>ListNotificationRules</a>, which lists the notification rules associated
/// with your account.
/// </li>
/// <li>
/// <a>UpdateNotificationRule</a>, which changes the name, events, or targets
/// associated with a notification rule.
/// </li>
/// <li>
/// <a>Subscribe</a>, which subscribes a target to a notification rule.
/// </li>
/// <li>
/// <a>Unsubscribe</a>, which removes a target from a notification rule.
/// </li>
/// </ul>
/// Targets, by calling the following:
///
/// <ul>
/// <li>
/// <a>DeleteTarget</a>, which removes a notification rule target from a
/// notification rule.
/// </li>
/// <li>
/// <a>ListTargets</a>, which lists the targets associated with a notification
/// rule.
/// </li>
/// </ul>
/// Events, by calling the following:
///
/// <ul>
/// <li>
/// <a>ListEventTypes</a>, which lists the event types you can include in a
/// notification rule.
/// </li>
/// </ul>
/// Tags, by calling the following:
///
/// <ul>
/// <li>
/// <a>ListTagsForResource</a>, which lists the tags already associated with a
/// notification rule in your account.
/// </li>
/// <li>
/// <a>TagResource</a>, which associates a tag you provide with a notification
/// rule in your account.
/// </li>
/// <li>
/// <a>UntagResource</a>, which removes a tag from a notification rule in your
/// account.
/// </li>
/// </ul>
/// For information about how to use CodeStar Notifications, see the <a
/// href="https://docs.aws.amazon.com/dtconsole/latest/userguide/what-is-dtconsole.html">Amazon
/// Web Services Developer Tools Console User Guide</a>.
class CodestarNotifications {
  final _s.RestJsonProtocol _protocol;
  factory CodestarNotifications({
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
      endpointPrefix: 'codestar-notifications',
    );
    return CodestarNotifications._(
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
  CodestarNotifications._({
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

  /// Creates a notification rule for a resource. The rule specifies the events
  /// you want notifications about and the targets (such as Amazon Q Developer
  /// in chat applications topics or Amazon Q Developer in chat applications
  /// clients configured for Slack) where you want to receive them.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConcurrentModificationException].
  /// May throw [ConfigurationException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ValidationException].
  ///
  /// Parameter [detailType] :
  /// The level of detail to include in the notifications for this resource.
  /// <code>BASIC</code> will include only the contents of the event as it would
  /// appear in Amazon CloudWatch. <code>FULL</code> will include any
  /// supplemental information provided by CodeStar Notifications and/or the
  /// service for the resource for which the notification is created.
  ///
  /// Parameter [eventTypeIds] :
  /// A list of event types associated with this notification rule. For a list
  /// of allowed events, see <a>EventTypeSummary</a>.
  ///
  /// Parameter [name] :
  /// The name for the notification rule. Notification rule names must be unique
  /// in your Amazon Web Services account.
  ///
  /// Parameter [resource] :
  /// The Amazon Resource Name (ARN) of the resource to associate with the
  /// notification rule. Supported resources include pipelines in CodePipeline,
  /// repositories in CodeCommit, and build projects in CodeBuild.
  ///
  /// Parameter [targets] :
  /// A list of Amazon Resource Names (ARNs) of Amazon Simple Notification
  /// Service topics and Amazon Q Developer in chat applications clients to
  /// associate with the notification rule.
  ///
  /// Parameter [clientRequestToken] :
  /// A unique, client-generated idempotency token that, when provided in a
  /// request, ensures the request cannot be repeated with a changed parameter.
  /// If a request with the same parameters is received and a token is included,
  /// the request returns information about the initial request that used that
  /// token.
  /// <note>
  /// The Amazon Web Services SDKs prepopulate client request tokens. If you are
  /// using an Amazon Web Services SDK, an idempotency token is created for you.
  /// </note>
  ///
  /// Parameter [status] :
  /// The status of the notification rule. The default value is
  /// <code>ENABLED</code>. If the status is set to <code>DISABLED</code>,
  /// notifications aren't sent for the notification rule.
  ///
  /// Parameter [tags] :
  /// A list of tags to apply to this notification rule. Key names cannot start
  /// with "<code>aws</code>".
  Future<CreateNotificationRuleResult> createNotificationRule({
    required DetailType detailType,
    required List<String> eventTypeIds,
    required String name,
    required String resource,
    required List<Target> targets,
    String? clientRequestToken,
    NotificationRuleStatus? status,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'DetailType': detailType.value,
      'EventTypeIds': eventTypeIds,
      'Name': name,
      'Resource': resource,
      'Targets': targets,
      'ClientRequestToken': clientRequestToken ?? _s.generateIdempotencyToken(),
      if (status != null) 'Status': status.value,
      if (tags != null) 'Tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/createNotificationRule',
      exceptionFnMap: _exceptionFns,
    );
    return CreateNotificationRuleResult.fromJson(response);
  }

  /// Deletes a notification rule for a resource.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [LimitExceededException].
  /// May throw [ValidationException].
  ///
  /// Parameter [arn] :
  /// The Amazon Resource Name (ARN) of the notification rule you want to
  /// delete.
  Future<DeleteNotificationRuleResult> deleteNotificationRule({
    required String arn,
  }) async {
    final $payload = <String, dynamic>{
      'Arn': arn,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/deleteNotificationRule',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteNotificationRuleResult.fromJson(response);
  }

  /// Deletes a specified target for notifications.
  ///
  /// May throw [ValidationException].
  ///
  /// Parameter [targetAddress] :
  /// The Amazon Resource Name (ARN) of the Amazon Q Developer in chat
  /// applications topic or Amazon Q Developer in chat applications client to
  /// delete.
  ///
  /// Parameter [forceUnsubscribeAll] :
  /// A Boolean value that can be used to delete all associations with this
  /// Amazon Q Developer in chat applications topic. The default value is FALSE.
  /// If set to TRUE, all associations between that target and every
  /// notification rule in your Amazon Web Services account are deleted.
  Future<void> deleteTarget({
    required String targetAddress,
    bool? forceUnsubscribeAll,
  }) async {
    final $payload = <String, dynamic>{
      'TargetAddress': targetAddress,
      if (forceUnsubscribeAll != null)
        'ForceUnsubscribeAll': forceUnsubscribeAll,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/deleteTarget',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Returns information about a specified notification rule.
  ///
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [arn] :
  /// The Amazon Resource Name (ARN) of the notification rule.
  Future<DescribeNotificationRuleResult> describeNotificationRule({
    required String arn,
  }) async {
    final $payload = <String, dynamic>{
      'Arn': arn,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/describeNotificationRule',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeNotificationRuleResult.fromJson(response);
  }

  /// Returns information about the event types available for configuring
  /// notifications.
  ///
  /// May throw [InvalidNextTokenException].
  /// May throw [ValidationException].
  ///
  /// Parameter [filters] :
  /// The filters to use to return information by service or resource type.
  ///
  /// Parameter [maxResults] :
  /// A non-negative integer used to limit the number of returned results. The
  /// default number is 50. The maximum number of results that can be returned
  /// is 100.
  ///
  /// Parameter [nextToken] :
  /// An enumeration token that, when provided in a request, returns the next
  /// batch of the results.
  Future<ListEventTypesResult> listEventTypes({
    List<ListEventTypesFilter>? filters,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $payload = <String, dynamic>{
      if (filters != null) 'Filters': filters,
      if (maxResults != null) 'MaxResults': maxResults,
      if (nextToken != null) 'NextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/listEventTypes',
      exceptionFnMap: _exceptionFns,
    );
    return ListEventTypesResult.fromJson(response);
  }

  /// Returns a list of the notification rules for an Amazon Web Services
  /// account.
  ///
  /// May throw [InvalidNextTokenException].
  /// May throw [ValidationException].
  ///
  /// Parameter [filters] :
  /// The filters to use to return information by service or resource type. For
  /// valid values, see <a>ListNotificationRulesFilter</a>.
  /// <note>
  /// A filter with the same name can appear more than once when used with OR
  /// statements. Filters with different names should be applied with AND
  /// statements.
  /// </note>
  ///
  /// Parameter [maxResults] :
  /// A non-negative integer used to limit the number of returned results. The
  /// maximum number of results that can be returned is 100.
  ///
  /// Parameter [nextToken] :
  /// An enumeration token that, when provided in a request, returns the next
  /// batch of the results.
  Future<ListNotificationRulesResult> listNotificationRules({
    List<ListNotificationRulesFilter>? filters,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $payload = <String, dynamic>{
      if (filters != null) 'Filters': filters,
      if (maxResults != null) 'MaxResults': maxResults,
      if (nextToken != null) 'NextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/listNotificationRules',
      exceptionFnMap: _exceptionFns,
    );
    return ListNotificationRulesResult.fromJson(response);
  }

  /// Returns a list of the tags associated with a notification rule.
  ///
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [arn] :
  /// The Amazon Resource Name (ARN) for the notification rule.
  Future<ListTagsForResourceResult> listTagsForResource({
    required String arn,
  }) async {
    final $payload = <String, dynamic>{
      'Arn': arn,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/listTagsForResource',
      exceptionFnMap: _exceptionFns,
    );
    return ListTagsForResourceResult.fromJson(response);
  }

  /// Returns a list of the notification rule targets for an Amazon Web Services
  /// account.
  ///
  /// May throw [InvalidNextTokenException].
  /// May throw [ValidationException].
  ///
  /// Parameter [filters] :
  /// The filters to use to return information by service or resource type.
  /// Valid filters include target type, target address, and target status.
  /// <note>
  /// A filter with the same name can appear more than once when used with OR
  /// statements. Filters with different names should be applied with AND
  /// statements.
  /// </note>
  ///
  /// Parameter [maxResults] :
  /// A non-negative integer used to limit the number of returned results. The
  /// maximum number of results that can be returned is 100.
  ///
  /// Parameter [nextToken] :
  /// An enumeration token that, when provided in a request, returns the next
  /// batch of the results.
  Future<ListTargetsResult> listTargets({
    List<ListTargetsFilter>? filters,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      100,
    );
    final $payload = <String, dynamic>{
      if (filters != null) 'Filters': filters,
      if (maxResults != null) 'MaxResults': maxResults,
      if (nextToken != null) 'NextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/listTargets',
      exceptionFnMap: _exceptionFns,
    );
    return ListTargetsResult.fromJson(response);
  }

  /// Creates an association between a notification rule and an Amazon Q
  /// Developer in chat applications topic or Amazon Q Developer in chat
  /// applications client so that the associated target can receive
  /// notifications when the events described in the rule are triggered.
  ///
  /// May throw [ConfigurationException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [arn] :
  /// The Amazon Resource Name (ARN) of the notification rule for which you want
  /// to create the association.
  ///
  /// Parameter [clientRequestToken] :
  /// An enumeration token that, when provided in a request, returns the next
  /// batch of the results.
  Future<SubscribeResult> subscribe({
    required String arn,
    required Target target,
    String? clientRequestToken,
  }) async {
    final $payload = <String, dynamic>{
      'Arn': arn,
      'Target': target,
      if (clientRequestToken != null) 'ClientRequestToken': clientRequestToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/subscribe',
      exceptionFnMap: _exceptionFns,
    );
    return SubscribeResult.fromJson(response);
  }

  /// Associates a set of provided tags with a notification rule.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [arn] :
  /// The Amazon Resource Name (ARN) of the notification rule to tag.
  ///
  /// Parameter [tags] :
  /// The list of tags to associate with the resource. Tag key names cannot
  /// start with "<code>aws</code>".
  Future<TagResourceResult> tagResource({
    required String arn,
    required Map<String, String> tags,
  }) async {
    final $payload = <String, dynamic>{
      'Arn': arn,
      'Tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/tagResource',
      exceptionFnMap: _exceptionFns,
    );
    return TagResourceResult.fromJson(response);
  }

  /// Removes an association between a notification rule and an Amazon Q
  /// Developer in chat applications topic so that subscribers to that topic
  /// stop receiving notifications when the events described in the rule are
  /// triggered.
  ///
  /// May throw [ValidationException].
  ///
  /// Parameter [arn] :
  /// The Amazon Resource Name (ARN) of the notification rule.
  ///
  /// Parameter [targetAddress] :
  /// The ARN of the Amazon Q Developer in chat applications topic to
  /// unsubscribe from the notification rule.
  Future<UnsubscribeResult> unsubscribe({
    required String arn,
    required String targetAddress,
  }) async {
    final $payload = <String, dynamic>{
      'Arn': arn,
      'TargetAddress': targetAddress,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/unsubscribe',
      exceptionFnMap: _exceptionFns,
    );
    return UnsubscribeResult.fromJson(response);
  }

  /// Removes the association between one or more provided tags and a
  /// notification rule.
  ///
  /// May throw [ConcurrentModificationException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [arn] :
  /// The Amazon Resource Name (ARN) of the notification rule from which to
  /// remove the tags.
  ///
  /// Parameter [tagKeys] :
  /// The key names of the tags to remove.
  Future<void> untagResource({
    required String arn,
    required List<String> tagKeys,
  }) async {
    final $query = <String, List<String>>{
      'tagKeys': tagKeys,
    };
    final response = await _protocol.send(
      payload: null,
      method: 'POST',
      requestUri: '/untagResource/${Uri.encodeComponent(arn)}',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Updates a notification rule for a resource. You can change the events that
  /// trigger the notification rule, the status of the rule, and the targets
  /// that receive the notifications.
  /// <note>
  /// To add or remove tags for a notification rule, you must use
  /// <a>TagResource</a> and <a>UntagResource</a>.
  /// </note>
  ///
  /// May throw [ConfigurationException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ValidationException].
  ///
  /// Parameter [arn] :
  /// The Amazon Resource Name (ARN) of the notification rule.
  ///
  /// Parameter [detailType] :
  /// The level of detail to include in the notifications for this resource.
  /// BASIC will include only the contents of the event as it would appear in
  /// Amazon CloudWatch. FULL will include any supplemental information provided
  /// by CodeStar Notifications and/or the service for the resource for which
  /// the notification is created.
  ///
  /// Parameter [eventTypeIds] :
  /// A list of event types associated with this notification rule. For a
  /// complete list of event types and IDs, see <a
  /// href="https://docs.aws.amazon.com/codestar-notifications/latest/userguide/concepts.html#concepts-api">Notification
  /// concepts</a> in the <i>Developer Tools Console User Guide</i>.
  ///
  /// Parameter [name] :
  /// The name of the notification rule.
  ///
  /// Parameter [status] :
  /// The status of the notification rule. Valid statuses include enabled
  /// (sending notifications) or disabled (not sending notifications).
  ///
  /// Parameter [targets] :
  /// The address and type of the targets to receive notifications from this
  /// notification rule.
  Future<void> updateNotificationRule({
    required String arn,
    DetailType? detailType,
    List<String>? eventTypeIds,
    String? name,
    NotificationRuleStatus? status,
    List<Target>? targets,
  }) async {
    final $payload = <String, dynamic>{
      'Arn': arn,
      if (detailType != null) 'DetailType': detailType.value,
      if (eventTypeIds != null) 'EventTypeIds': eventTypeIds,
      if (name != null) 'Name': name,
      if (status != null) 'Status': status.value,
      if (targets != null) 'Targets': targets,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/updateNotificationRule',
      exceptionFnMap: _exceptionFns,
    );
  }
}

/// @nodoc
class CreateNotificationRuleResult {
  /// The Amazon Resource Name (ARN) of the notification rule.
  final String? arn;

  CreateNotificationRuleResult({
    this.arn,
  });

  factory CreateNotificationRuleResult.fromJson(Map<String, dynamic> json) {
    return CreateNotificationRuleResult(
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
class DeleteNotificationRuleResult {
  /// The Amazon Resource Name (ARN) of the deleted notification rule.
  final String? arn;

  DeleteNotificationRuleResult({
    this.arn,
  });

  factory DeleteNotificationRuleResult.fromJson(Map<String, dynamic> json) {
    return DeleteNotificationRuleResult(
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
class DeleteTargetResult {
  DeleteTargetResult();

  factory DeleteTargetResult.fromJson(Map<String, dynamic> _) {
    return DeleteTargetResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DescribeNotificationRuleResult {
  /// The Amazon Resource Name (ARN) of the notification rule.
  final String arn;

  /// The name or email alias of the person who created the notification rule.
  final String? createdBy;

  /// The date and time the notification rule was created, in timestamp format.
  final DateTime? createdTimestamp;

  /// The level of detail included in the notifications for this resource. BASIC
  /// will include only the contents of the event as it would appear in Amazon
  /// CloudWatch. FULL will include any supplemental information provided by
  /// CodeStar Notifications and/or the service for the resource for which the
  /// notification is created.
  final DetailType? detailType;

  /// A list of the event types associated with the notification rule.
  final List<EventTypeSummary>? eventTypes;

  /// The date and time the notification rule was most recently updated, in
  /// timestamp format.
  final DateTime? lastModifiedTimestamp;

  /// The name of the notification rule.
  final String? name;

  /// The Amazon Resource Name (ARN) of the resource associated with the
  /// notification rule.
  final String? resource;

  /// The status of the notification rule. Valid statuses are on (sending
  /// notifications) or off (not sending notifications).
  final NotificationRuleStatus? status;

  /// The tags associated with the notification rule.
  final Map<String, String>? tags;

  /// A list of the Amazon Q Developer in chat applications topics and Amazon Q
  /// Developer in chat applications clients associated with the notification
  /// rule.
  final List<TargetSummary>? targets;

  DescribeNotificationRuleResult({
    required this.arn,
    this.createdBy,
    this.createdTimestamp,
    this.detailType,
    this.eventTypes,
    this.lastModifiedTimestamp,
    this.name,
    this.resource,
    this.status,
    this.tags,
    this.targets,
  });

  factory DescribeNotificationRuleResult.fromJson(Map<String, dynamic> json) {
    return DescribeNotificationRuleResult(
      arn: (json['Arn'] as String?) ?? '',
      createdBy: json['CreatedBy'] as String?,
      createdTimestamp: timeStampFromJson(json['CreatedTimestamp']),
      detailType: (json['DetailType'] as String?)?.let(DetailType.fromString),
      eventTypes: (json['EventTypes'] as List?)
          ?.nonNulls
          .map((e) => EventTypeSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      lastModifiedTimestamp: timeStampFromJson(json['LastModifiedTimestamp']),
      name: json['Name'] as String?,
      resource: json['Resource'] as String?,
      status:
          (json['Status'] as String?)?.let(NotificationRuleStatus.fromString),
      tags: (json['Tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      targets: (json['Targets'] as List?)
          ?.nonNulls
          .map((e) => TargetSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final createdBy = this.createdBy;
    final createdTimestamp = this.createdTimestamp;
    final detailType = this.detailType;
    final eventTypes = this.eventTypes;
    final lastModifiedTimestamp = this.lastModifiedTimestamp;
    final name = this.name;
    final resource = this.resource;
    final status = this.status;
    final tags = this.tags;
    final targets = this.targets;
    return {
      'Arn': arn,
      if (createdBy != null) 'CreatedBy': createdBy,
      if (createdTimestamp != null)
        'CreatedTimestamp': unixTimestampToJson(createdTimestamp),
      if (detailType != null) 'DetailType': detailType.value,
      if (eventTypes != null) 'EventTypes': eventTypes,
      if (lastModifiedTimestamp != null)
        'LastModifiedTimestamp': unixTimestampToJson(lastModifiedTimestamp),
      if (name != null) 'Name': name,
      if (resource != null) 'Resource': resource,
      if (status != null) 'Status': status.value,
      if (tags != null) 'Tags': tags,
      if (targets != null) 'Targets': targets,
    };
  }
}

/// @nodoc
class ListEventTypesResult {
  /// Information about each event, including service name, resource type, event
  /// ID, and event name.
  final List<EventTypeSummary>? eventTypes;

  /// An enumeration token that can be used in a request to return the next batch
  /// of the results.
  final String? nextToken;

  ListEventTypesResult({
    this.eventTypes,
    this.nextToken,
  });

  factory ListEventTypesResult.fromJson(Map<String, dynamic> json) {
    return ListEventTypesResult(
      eventTypes: (json['EventTypes'] as List?)
          ?.nonNulls
          .map((e) => EventTypeSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final eventTypes = this.eventTypes;
    final nextToken = this.nextToken;
    return {
      if (eventTypes != null) 'EventTypes': eventTypes,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListNotificationRulesResult {
  /// An enumeration token that can be used in a request to return the next batch
  /// of the results.
  final String? nextToken;

  /// The list of notification rules for the Amazon Web Services account, by
  /// Amazon Resource Name (ARN) and ID.
  final List<NotificationRuleSummary>? notificationRules;

  ListNotificationRulesResult({
    this.nextToken,
    this.notificationRules,
  });

  factory ListNotificationRulesResult.fromJson(Map<String, dynamic> json) {
    return ListNotificationRulesResult(
      nextToken: json['NextToken'] as String?,
      notificationRules: (json['NotificationRules'] as List?)
          ?.nonNulls
          .map((e) =>
              NotificationRuleSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final notificationRules = this.notificationRules;
    return {
      if (nextToken != null) 'NextToken': nextToken,
      if (notificationRules != null) 'NotificationRules': notificationRules,
    };
  }
}

/// @nodoc
class ListTagsForResourceResult {
  /// The tags associated with the notification rule.
  final Map<String, String>? tags;

  ListTagsForResourceResult({
    this.tags,
  });

  factory ListTagsForResourceResult.fromJson(Map<String, dynamic> json) {
    return ListTagsForResourceResult(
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
class ListTargetsResult {
  /// An enumeration token that can be used in a request to return the next batch
  /// of results.
  final String? nextToken;

  /// The list of notification rule targets.
  final List<TargetSummary>? targets;

  ListTargetsResult({
    this.nextToken,
    this.targets,
  });

  factory ListTargetsResult.fromJson(Map<String, dynamic> json) {
    return ListTargetsResult(
      nextToken: json['NextToken'] as String?,
      targets: (json['Targets'] as List?)
          ?.nonNulls
          .map((e) => TargetSummary.fromJson(e as Map<String, dynamic>))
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
class SubscribeResult {
  /// The Amazon Resource Name (ARN) of the notification rule for which you have
  /// created assocations.
  final String? arn;

  SubscribeResult({
    this.arn,
  });

  factory SubscribeResult.fromJson(Map<String, dynamic> json) {
    return SubscribeResult(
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
class TagResourceResult {
  /// The list of tags associated with the resource.
  final Map<String, String>? tags;

  TagResourceResult({
    this.tags,
  });

  factory TagResourceResult.fromJson(Map<String, dynamic> json) {
    return TagResourceResult(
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
class UnsubscribeResult {
  /// The Amazon Resource Name (ARN) of the the notification rule from which you
  /// have removed a subscription.
  final String arn;

  UnsubscribeResult({
    required this.arn,
  });

  factory UnsubscribeResult.fromJson(Map<String, dynamic> json) {
    return UnsubscribeResult(
      arn: (json['Arn'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    return {
      'Arn': arn,
    };
  }
}

/// @nodoc
class UntagResourceResult {
  UntagResourceResult();

  factory UntagResourceResult.fromJson(Map<String, dynamic> _) {
    return UntagResourceResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UpdateNotificationRuleResult {
  UpdateNotificationRuleResult();

  factory UpdateNotificationRuleResult.fromJson(Map<String, dynamic> _) {
    return UpdateNotificationRuleResult();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class NotificationRuleStatus {
  static const enabled = NotificationRuleStatus._('ENABLED');
  static const disabled = NotificationRuleStatus._('DISABLED');

  final String value;

  const NotificationRuleStatus._(this.value);

  static const values = [enabled, disabled];

  static NotificationRuleStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => NotificationRuleStatus._(value));

  @override
  bool operator ==(other) =>
      other is NotificationRuleStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class DetailType {
  static const basic = DetailType._('BASIC');
  static const full = DetailType._('FULL');

  final String value;

  const DetailType._(this.value);

  static const values = [basic, full];

  static DetailType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => DetailType._(value));

  @override
  bool operator ==(other) => other is DetailType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Information about the Amazon Q Developer in chat applications topics or
/// Amazon Q Developer in chat applications clients associated with a
/// notification rule.
///
/// @nodoc
class Target {
  /// The Amazon Resource Name (ARN) of the Amazon Q Developer in chat
  /// applications topic or Amazon Q Developer in chat applications client.
  final String? targetAddress;

  /// The target type. Can be an Amazon Q Developer in chat applications topic or
  /// Amazon Q Developer in chat applications client.
  ///
  /// <ul>
  /// <li>
  /// Amazon Q Developer in chat applications topics are specified as
  /// <code>SNS</code>.
  /// </li>
  /// <li>
  /// Amazon Q Developer in chat applications clients are specified as
  /// <code>AWSChatbotSlack</code>.
  /// </li>
  /// </ul>
  final String? targetType;

  Target({
    this.targetAddress,
    this.targetType,
  });

  Map<String, dynamic> toJson() {
    final targetAddress = this.targetAddress;
    final targetType = this.targetType;
    return {
      if (targetAddress != null) 'TargetAddress': targetAddress,
      if (targetType != null) 'TargetType': targetType,
    };
  }
}

/// Information about the targets specified for a notification rule.
///
/// @nodoc
class TargetSummary {
  /// The Amazon Resource Name (ARN) of the Amazon Q Developer in chat
  /// applications topic or Amazon Q Developer in chat applications client.
  final String? targetAddress;

  /// The status of the target.
  final TargetStatus? targetStatus;

  /// The type of the target (for example, <code>SNS</code>).
  ///
  /// <ul>
  /// <li>
  /// Amazon Q Developer in chat applications topics are specified as
  /// <code>SNS</code>.
  /// </li>
  /// <li>
  /// Amazon Q Developer in chat applications clients are specified as
  /// <code>AWSChatbotSlack</code>.
  /// </li>
  /// </ul>
  final String? targetType;

  TargetSummary({
    this.targetAddress,
    this.targetStatus,
    this.targetType,
  });

  factory TargetSummary.fromJson(Map<String, dynamic> json) {
    return TargetSummary(
      targetAddress: json['TargetAddress'] as String?,
      targetStatus:
          (json['TargetStatus'] as String?)?.let(TargetStatus.fromString),
      targetType: json['TargetType'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final targetAddress = this.targetAddress;
    final targetStatus = this.targetStatus;
    final targetType = this.targetType;
    return {
      if (targetAddress != null) 'TargetAddress': targetAddress,
      if (targetStatus != null) 'TargetStatus': targetStatus.value,
      if (targetType != null) 'TargetType': targetType,
    };
  }
}

/// @nodoc
class TargetStatus {
  static const pending = TargetStatus._('PENDING');
  static const active = TargetStatus._('ACTIVE');
  static const unreachable = TargetStatus._('UNREACHABLE');
  static const inactive = TargetStatus._('INACTIVE');
  static const deactivated = TargetStatus._('DEACTIVATED');

  final String value;

  const TargetStatus._(this.value);

  static const values = [pending, active, unreachable, inactive, deactivated];

  static TargetStatus fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => TargetStatus._(value));

  @override
  bool operator ==(other) => other is TargetStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Information about a filter to apply to the list of returned targets. You can
/// filter by target type, address, or status. For example, to filter results to
/// notification rules that have active Amazon Q Developer in chat applications
/// topics as targets, you could specify a ListTargetsFilter Name as
/// <code>TargetType</code> and a Value of <code>SNS</code>, and a Name of
/// <code>TARGET_STATUS</code> and a Value of <code>ACTIVE</code>.
///
/// @nodoc
class ListTargetsFilter {
  /// The name of the attribute you want to use to filter the returned targets.
  final ListTargetsFilterName name;

  /// The value of the attribute you want to use to filter the returned targets.
  /// For example, if you specify <code>SNS</code> for the Target type, you could
  /// specify an Amazon Resource Name (ARN) for a topic as the value.
  final String value;

  ListTargetsFilter({
    required this.name,
    required this.value,
  });

  Map<String, dynamic> toJson() {
    final name = this.name;
    final value = this.value;
    return {
      'Name': name.value,
      'Value': value,
    };
  }
}

/// @nodoc
class ListTargetsFilterName {
  static const targetType = ListTargetsFilterName._('TARGET_TYPE');
  static const targetAddress = ListTargetsFilterName._('TARGET_ADDRESS');
  static const targetStatus = ListTargetsFilterName._('TARGET_STATUS');

  final String value;

  const ListTargetsFilterName._(this.value);

  static const values = [targetType, targetAddress, targetStatus];

  static ListTargetsFilterName fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ListTargetsFilterName._(value));

  @override
  bool operator ==(other) =>
      other is ListTargetsFilterName && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Information about a specified notification rule.
///
/// @nodoc
class NotificationRuleSummary {
  /// The Amazon Resource Name (ARN) of the notification rule.
  final String? arn;

  /// The unique ID of the notification rule.
  final String? id;

  NotificationRuleSummary({
    this.arn,
    this.id,
  });

  factory NotificationRuleSummary.fromJson(Map<String, dynamic> json) {
    return NotificationRuleSummary(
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

/// Information about a filter to apply to the list of returned notification
/// rules. You can filter by event type, owner, resource, or target.
///
/// @nodoc
class ListNotificationRulesFilter {
  /// The name of the attribute you want to use to filter the returned
  /// notification rules.
  final ListNotificationRulesFilterName name;

  /// The value of the attribute you want to use to filter the returned
  /// notification rules. For example, if you specify filtering by <i>RESOURCE</i>
  /// in Name, you might specify the ARN of a pipeline in CodePipeline for the
  /// value.
  final String value;

  ListNotificationRulesFilter({
    required this.name,
    required this.value,
  });

  Map<String, dynamic> toJson() {
    final name = this.name;
    final value = this.value;
    return {
      'Name': name.value,
      'Value': value,
    };
  }
}

/// @nodoc
class ListNotificationRulesFilterName {
  static const eventTypeId = ListNotificationRulesFilterName._('EVENT_TYPE_ID');
  static const createdBy = ListNotificationRulesFilterName._('CREATED_BY');
  static const resource = ListNotificationRulesFilterName._('RESOURCE');
  static const targetAddress =
      ListNotificationRulesFilterName._('TARGET_ADDRESS');

  final String value;

  const ListNotificationRulesFilterName._(this.value);

  static const values = [eventTypeId, createdBy, resource, targetAddress];

  static ListNotificationRulesFilterName fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ListNotificationRulesFilterName._(value));

  @override
  bool operator ==(other) =>
      other is ListNotificationRulesFilterName && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Returns information about an event that has triggered a notification rule.
///
/// @nodoc
class EventTypeSummary {
  /// The system-generated ID of the event. For a complete list of event types and
  /// IDs, see <a
  /// href="https://docs.aws.amazon.com/codestar-notifications/latest/userguide/concepts.html#concepts-api">Notification
  /// concepts</a> in the <i>Developer Tools Console User Guide</i>.
  final String? eventTypeId;

  /// The name of the event.
  final String? eventTypeName;

  /// The resource type of the event.
  final String? resourceType;

  /// The name of the service for which the event applies.
  final String? serviceName;

  EventTypeSummary({
    this.eventTypeId,
    this.eventTypeName,
    this.resourceType,
    this.serviceName,
  });

  factory EventTypeSummary.fromJson(Map<String, dynamic> json) {
    return EventTypeSummary(
      eventTypeId: json['EventTypeId'] as String?,
      eventTypeName: json['EventTypeName'] as String?,
      resourceType: json['ResourceType'] as String?,
      serviceName: json['ServiceName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final eventTypeId = this.eventTypeId;
    final eventTypeName = this.eventTypeName;
    final resourceType = this.resourceType;
    final serviceName = this.serviceName;
    return {
      if (eventTypeId != null) 'EventTypeId': eventTypeId,
      if (eventTypeName != null) 'EventTypeName': eventTypeName,
      if (resourceType != null) 'ResourceType': resourceType,
      if (serviceName != null) 'ServiceName': serviceName,
    };
  }
}

/// Information about a filter to apply to the list of returned event types. You
/// can filter by resource type or service name.
///
/// @nodoc
class ListEventTypesFilter {
  /// The system-generated name of the filter type you want to filter by.
  final ListEventTypesFilterName name;

  /// The name of the resource type (for example, pipeline) or service name (for
  /// example, CodePipeline) that you want to filter by.
  final String value;

  ListEventTypesFilter({
    required this.name,
    required this.value,
  });

  Map<String, dynamic> toJson() {
    final name = this.name;
    final value = this.value;
    return {
      'Name': name.value,
      'Value': value,
    };
  }
}

/// @nodoc
class ListEventTypesFilterName {
  static const resourceType = ListEventTypesFilterName._('RESOURCE_TYPE');
  static const serviceName = ListEventTypesFilterName._('SERVICE_NAME');

  final String value;

  const ListEventTypesFilterName._(this.value);

  static const values = [resourceType, serviceName];

  static ListEventTypesFilterName fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ListEventTypesFilterName._(value));

  @override
  bool operator ==(other) =>
      other is ListEventTypesFilterName && other.value == value;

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
class ConcurrentModificationException extends _s.GenericAwsException {
  ConcurrentModificationException({String? type, String? message})
      : super(
            type: type,
            code: 'ConcurrentModificationException',
            message: message);
}

/// @nodoc
class ConfigurationException extends _s.GenericAwsException {
  ConfigurationException({String? type, String? message})
      : super(type: type, code: 'ConfigurationException', message: message);
}

/// @nodoc
class InvalidNextTokenException extends _s.GenericAwsException {
  InvalidNextTokenException({String? type, String? message})
      : super(type: type, code: 'InvalidNextTokenException', message: message);
}

/// @nodoc
class LimitExceededException extends _s.GenericAwsException {
  LimitExceededException({String? type, String? message})
      : super(type: type, code: 'LimitExceededException', message: message);
}

/// @nodoc
class ResourceAlreadyExistsException extends _s.GenericAwsException {
  ResourceAlreadyExistsException({String? type, String? message})
      : super(
            type: type,
            code: 'ResourceAlreadyExistsException',
            message: message);
}

/// @nodoc
class ResourceNotFoundException extends _s.GenericAwsException {
  ResourceNotFoundException({String? type, String? message})
      : super(type: type, code: 'ResourceNotFoundException', message: message);
}

/// @nodoc
class ValidationException extends _s.GenericAwsException {
  ValidationException({String? type, String? message})
      : super(type: type, code: 'ValidationException', message: message);
}

final _exceptionFns = <String, _s.AwsExceptionFn>{
  'AccessDeniedException': (type, message) =>
      AccessDeniedException(type: type, message: message),
  'ConcurrentModificationException': (type, message) =>
      ConcurrentModificationException(type: type, message: message),
  'ConfigurationException': (type, message) =>
      ConfigurationException(type: type, message: message),
  'InvalidNextTokenException': (type, message) =>
      InvalidNextTokenException(type: type, message: message),
  'LimitExceededException': (type, message) =>
      LimitExceededException(type: type, message: message),
  'ResourceAlreadyExistsException': (type, message) =>
      ResourceAlreadyExistsException(type: type, message: message),
  'ResourceNotFoundException': (type, message) =>
      ResourceNotFoundException(type: type, message: message),
  'ValidationException': (type, message) =>
      ValidationException(type: type, message: message),
};
