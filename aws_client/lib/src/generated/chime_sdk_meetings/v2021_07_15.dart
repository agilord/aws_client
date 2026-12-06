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

import 'v2021_07_15.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// The Amazon Chime SDK meetings APIs in this section allow software developers
/// to create Amazon Chime SDK meetings, set the Amazon Web Services Regions for
/// meetings, create and manage users, and send and receive meeting
/// notifications. For more information about the meeting APIs, see <a
/// href="https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_Operations_Amazon_Chime_SDK_Meetings.html">Amazon
/// Chime SDK meetings</a>.
class ChimeSdkMeetings {
  final _s.RestJsonProtocol _protocol;
  factory ChimeSdkMeetings({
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
      endpointPrefix: 'meetings-chime',
      signingName: 'chime',
    );
    return ChimeSdkMeetings._(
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
  ChimeSdkMeetings._({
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

  /// Creates up to 100 attendees for an active Amazon Chime SDK meeting. For
  /// more information about the Amazon Chime SDK, see <a
  /// href="https://docs.aws.amazon.com/chime-sdk/latest/dg/meetings-sdk.html">Using
  /// the Amazon Chime SDK</a> in the <i>Amazon Chime Developer Guide</i>.
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [LimitExceededException].
  /// May throw [NotFoundException].
  /// May throw [ServiceFailureException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  /// May throw [UnauthorizedException].
  /// May throw [UnprocessableEntityException].
  ///
  /// Parameter [attendees] :
  /// The attendee information, including attendees' IDs and join tokens.
  ///
  /// Parameter [meetingId] :
  /// The Amazon Chime SDK ID of the meeting to which you're adding attendees.
  Future<BatchCreateAttendeeResponse> batchCreateAttendee({
    required List<CreateAttendeeRequestItem> attendees,
    required String meetingId,
  }) async {
    final $payload = <String, dynamic>{
      'Attendees': attendees,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/meetings/${Uri.encodeComponent(meetingId)}/attendees?operation=batch-create',
      exceptionFnMap: _exceptionFns,
    );
    return BatchCreateAttendeeResponse.fromJson(response);
  }

  /// Updates <code>AttendeeCapabilities</code> except the capabilities listed
  /// in an <code>ExcludedAttendeeIds</code> table.
  /// <note>
  /// You use the capabilities with a set of values that control what the
  /// capabilities can do, such as <code>SendReceive</code> data. For more
  /// information about those values, see .
  /// </note>
  /// When using capabilities, be aware of these corner cases:
  ///
  /// <ul>
  /// <li>
  /// If you specify <code>MeetingFeatures:Video:MaxResolution:None</code> when
  /// you create a meeting, all API requests that include
  /// <code>SendReceive</code>, <code>Send</code>, or <code>Receive</code> for
  /// <code>AttendeeCapabilities:Video</code> will be rejected with
  /// <code>ValidationError 400</code>.
  /// </li>
  /// <li>
  /// If you specify <code>MeetingFeatures:Content:MaxResolution:None</code>
  /// when you create a meeting, all API requests that include
  /// <code>SendReceive</code>, <code>Send</code>, or <code>Receive</code> for
  /// <code>AttendeeCapabilities:Content</code> will be rejected with
  /// <code>ValidationError 400</code>.
  /// </li>
  /// <li>
  /// You can't set <code>content</code> capabilities to
  /// <code>SendReceive</code> or <code>Receive</code> unless you also set
  /// <code>video</code> capabilities to <code>SendReceive</code> or
  /// <code>Receive</code>. If you don't set the <code>video</code> capability
  /// to receive, the response will contain an HTTP 400 Bad Request status code.
  /// However, you can set your <code>video</code> capability to receive and you
  /// set your <code>content</code> capability to not receive.
  /// </li>
  /// <li>
  /// If meeting features is defined as <code>Video:MaxResolution:None</code>
  /// but <code>Content:MaxResolution</code> is defined as something other than
  /// <code>None</code> and attendee capabilities are not defined in the API
  /// request, then the default attendee video capability is set to
  /// <code>Receive</code> and attendee content capability is set to
  /// <code>SendReceive</code>. This is because content <code>SendReceive</code>
  /// requires video to be at least <code>Receive</code>.
  /// </li>
  /// <li>
  /// When you change an <code>audio</code> capability from <code>None</code> or
  /// <code>Receive</code> to <code>Send</code> or <code>SendReceive</code> ,
  /// and if the attendee left their microphone unmuted, audio will flow from
  /// the attendee to the other meeting participants.
  /// </li>
  /// <li>
  /// When you change a <code>video</code> or <code>content</code> capability
  /// from <code>None</code> or <code>Receive</code> to <code>Send</code> or
  /// <code>SendReceive</code> , and if the attendee turned on their video or
  /// content streams, remote attendees can receive those streams, but only
  /// after media renegotiation between the client and the Amazon Chime back-end
  /// server.
  /// </li>
  /// </ul>
  ///
  /// May throw [BadRequestException].
  /// May throw [ConflictException].
  /// May throw [ForbiddenException].
  /// May throw [NotFoundException].
  /// May throw [ServiceFailureException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [capabilities] :
  /// The capabilities (<code>audio</code>, <code>video</code>, or
  /// <code>content</code>) that you want to update.
  ///
  /// Parameter [excludedAttendeeIds] :
  /// The <code>AttendeeIDs</code> that you want to exclude from one or more
  /// capabilities.
  ///
  /// Parameter [meetingId] :
  /// The ID of the meeting associated with the update request.
  Future<void> batchUpdateAttendeeCapabilitiesExcept({
    required AttendeeCapabilities capabilities,
    required List<AttendeeIdItem> excludedAttendeeIds,
    required String meetingId,
  }) async {
    final $payload = <String, dynamic>{
      'Capabilities': capabilities,
      'ExcludedAttendeeIds': excludedAttendeeIds,
    };
    await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri:
          '/meetings/${Uri.encodeComponent(meetingId)}/attendees/capabilities?operation=batch-update-except',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Creates a new attendee for an active Amazon Chime SDK meeting. For more
  /// information about the Amazon Chime SDK, see <a
  /// href="https://docs.aws.amazon.com/chime-sdk/latest/dg/meetings-sdk.html">Using
  /// the Amazon Chime SDK</a> in the <i>Amazon Chime Developer Guide</i>.
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [LimitExceededException].
  /// May throw [NotFoundException].
  /// May throw [ServiceFailureException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  /// May throw [UnauthorizedException].
  /// May throw [UnprocessableEntityException].
  ///
  /// Parameter [externalUserId] :
  /// The Amazon Chime SDK external user ID. An idempotency token. Links the
  /// attendee to an identity managed by a builder application.
  ///
  /// Pattern: <code>\[-_&@+=,(){}\\[\\]\/«».:|'"#a-zA-Z0-9À-ÿ\s\]*</code>
  ///
  /// Values that begin with <code>aws:</code> are reserved. You can't configure
  /// a value that uses this prefix.
  ///
  /// Parameter [meetingId] :
  /// The unique ID of the meeting.
  ///
  /// Parameter [capabilities] :
  /// The capabilities (<code>audio</code>, <code>video</code>, or
  /// <code>content</code>) that you want to grant an attendee. If you don't
  /// specify capabilities, all users have send and receive capabilities on all
  /// media channels by default.
  /// <note>
  /// You use the capabilities with a set of values that control what the
  /// capabilities can do, such as <code>SendReceive</code> data. For more
  /// information about those values, see .
  /// </note>
  /// When using capabilities, be aware of these corner cases:
  ///
  /// <ul>
  /// <li>
  /// If you specify <code>MeetingFeatures:Video:MaxResolution:None</code> when
  /// you create a meeting, all API requests that include
  /// <code>SendReceive</code>, <code>Send</code>, or <code>Receive</code> for
  /// <code>AttendeeCapabilities:Video</code> will be rejected with
  /// <code>ValidationError 400</code>.
  /// </li>
  /// <li>
  /// If you specify <code>MeetingFeatures:Content:MaxResolution:None</code>
  /// when you create a meeting, all API requests that include
  /// <code>SendReceive</code>, <code>Send</code>, or <code>Receive</code> for
  /// <code>AttendeeCapabilities:Content</code> will be rejected with
  /// <code>ValidationError 400</code>.
  /// </li>
  /// <li>
  /// You can't set <code>content</code> capabilities to
  /// <code>SendReceive</code> or <code>Receive</code> unless you also set
  /// <code>video</code> capabilities to <code>SendReceive</code> or
  /// <code>Receive</code>. If you don't set the <code>video</code> capability
  /// to receive, the response will contain an HTTP 400 Bad Request status code.
  /// However, you can set your <code>video</code> capability to receive and you
  /// set your <code>content</code> capability to not receive.
  /// </li>
  /// <li>
  /// If meeting features is defined as <code>Video:MaxResolution:None</code>
  /// but <code>Content:MaxResolution</code> is defined as something other than
  /// <code>None</code> and attendee capabilities are not defined in the API
  /// request, then the default attendee video capability is set to
  /// <code>Receive</code> and attendee content capability is set to
  /// <code>SendReceive</code>. This is because content <code>SendReceive</code>
  /// requires video to be at least <code>Receive</code>.
  /// </li>
  /// <li>
  /// When you change an <code>audio</code> capability from <code>None</code> or
  /// <code>Receive</code> to <code>Send</code> or <code>SendReceive</code> ,
  /// and if the attendee left their microphone unmuted, audio will flow from
  /// the attendee to the other meeting participants.
  /// </li>
  /// <li>
  /// When you change a <code>video</code> or <code>content</code> capability
  /// from <code>None</code> or <code>Receive</code> to <code>Send</code> or
  /// <code>SendReceive</code> , and if the attendee turned on their video or
  /// content streams, remote attendees can receive those streams, but only
  /// after media renegotiation between the client and the Amazon Chime back-end
  /// server.
  /// </li>
  /// </ul>
  Future<CreateAttendeeResponse> createAttendee({
    required String externalUserId,
    required String meetingId,
    AttendeeCapabilities? capabilities,
  }) async {
    final $payload = <String, dynamic>{
      'ExternalUserId': externalUserId,
      if (capabilities != null) 'Capabilities': capabilities,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/meetings/${Uri.encodeComponent(meetingId)}/attendees',
      exceptionFnMap: _exceptionFns,
    );
    return CreateAttendeeResponse.fromJson(response);
  }

  /// Creates a new Amazon Chime SDK meeting in the specified media Region with
  /// no initial attendees. For more information about specifying media Regions,
  /// see <a
  /// href="https://docs.aws.amazon.com/chime-sdk/latest/dg/sdk-available-regions">Available
  /// Regions</a> and <a
  /// href="https://docs.aws.amazon.com/chime-sdk/latest/dg/chime-sdk-meetings-regions.html">Using
  /// meeting Regions</a>, both in the <i>Amazon Chime SDK Developer Guide</i>.
  /// For more information about the Amazon Chime SDK, see <a
  /// href="https://docs.aws.amazon.com/chime-sdk/latest/dg/meetings-sdk.html">Using
  /// the Amazon Chime SDK</a> in the <i>Amazon Chime SDK Developer Guide</i>.
  /// <note>
  /// If you use this API in conjuction with the and APIs, and you don't specify
  /// the <code>MeetingFeatures.Content.MaxResolution</code> or
  /// <code>MeetingFeatures.Video.MaxResolution</code> parameters, the following
  /// defaults are used:
  ///
  /// <ul>
  /// <li>
  /// Content.MaxResolution: FHD
  /// </li>
  /// <li>
  /// Video.MaxResolution: HD
  /// </li>
  /// </ul> </note>
  ///
  /// May throw [BadRequestException].
  /// May throw [ConflictException].
  /// May throw [ForbiddenException].
  /// May throw [LimitExceededException].
  /// May throw [ServiceFailureException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [externalMeetingId] :
  /// The external meeting ID.
  ///
  /// Pattern: <code>\[-_&@+=,(){}\\[\\]\/«».:|'"#a-zA-Z0-9À-ÿ\s\]*</code>
  ///
  /// Values that begin with <code>aws:</code> are reserved. You can't configure
  /// a value that uses this prefix. Case insensitive.
  ///
  /// Parameter [mediaRegion] :
  /// The Region in which to create the meeting.
  ///
  /// Available values: <code>af-south-1</code>, <code>ap-northeast-1</code>,
  /// <code>ap-northeast-2</code>, <code>ap-south-1</code>,
  /// <code>ap-southeast-1</code>, <code>ap-southeast-2</code>,
  /// <code>ca-central-1</code>, <code>eu-central-1</code>,
  /// <code>eu-north-1</code>, <code>eu-south-1</code>, <code>eu-west-1</code>,
  /// <code>eu-west-2</code>, <code>eu-west-3</code>, <code>sa-east-1</code>,
  /// <code>us-east-1</code>, <code>us-east-2</code>, <code>us-west-1</code>,
  /// <code>us-west-2</code>.
  ///
  /// Available values in Amazon Web Services GovCloud (US) Regions:
  /// <code>us-gov-east-1</code>, <code>us-gov-west-1</code>.
  ///
  /// Parameter [clientRequestToken] :
  /// The unique identifier for the client request. Use a different token for
  /// different meetings.
  ///
  /// Parameter [mediaPlacementNetworkType] :
  /// The type of network for the media placement. Either IPv4 only or
  /// dual-stack (IPv4 and IPv6).
  ///
  /// Parameter [meetingFeatures] :
  /// Lists the audio and video features enabled for a meeting, such as echo
  /// reduction.
  ///
  /// Parameter [meetingHostId] :
  /// Reserved.
  ///
  /// Parameter [notificationsConfiguration] :
  /// The configuration for resource targets to receive notifications when
  /// meeting and attendee events occur.
  ///
  /// Parameter [primaryMeetingId] :
  /// When specified, replicates the media from the primary meeting to the new
  /// meeting.
  ///
  /// Parameter [tags] :
  /// Applies one or more tags to an Amazon Chime SDK meeting. Note the
  /// following:
  ///
  /// <ul>
  /// <li>
  /// Not all resources have tags. For a list of services with resources that
  /// support tagging using this operation, see <a
  /// href="https://docs.aws.amazon.com/resourcegroupstagging/latest/APIReference/supported-services.html">Services
  /// that support the Resource Groups Tagging API</a>. If the resource doesn't
  /// yet support this operation, the resource's service might support tagging
  /// using its own API operations. For more information, refer to the
  /// documentation for that service.
  /// </li>
  /// <li>
  /// Each resource can have up to 50 tags. For other limits, see <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html#tag-conventions">Tag
  /// Naming and Usage Conventions</a> in the <i>AWS General Reference</i>.
  /// </li>
  /// <li>
  /// You can only tag resources that are located in the specified Amazon Web
  /// Services Region for the Amazon Web Services account.
  /// </li>
  /// <li>
  /// To add tags to a resource, you need the necessary permissions for the
  /// service that the resource belongs to as well as permissions for adding
  /// tags. For more information, see the documentation for each service.
  /// </li>
  /// </ul> <important>
  /// Do not store personally identifiable information (PII) or other
  /// confidential or sensitive information in tags. We use tags to provide you
  /// with billing and administration services. Tags are not intended to be used
  /// for private or sensitive data.
  /// </important>
  /// <b>Minimum permissions</b>
  ///
  /// In addition to the <code>tag:TagResources</code> permission required by
  /// this operation, you must also have the tagging permission defined by the
  /// service that created the resource. For example, to tag a
  /// <code>ChimeSDKMeetings</code> instance using the <code>TagResources</code>
  /// operation, you must have both of the following permissions:
  ///
  /// <code>tag:TagResources</code>
  ///
  /// <code>ChimeSDKMeetings:CreateTags</code>
  /// <note>
  /// Some services might have specific requirements for tagging some resources.
  /// For example, to tag an Amazon S3 bucket, you must also have the
  /// <code>s3:GetBucketTagging</code> permission. If the expected minimum
  /// permissions don't work, check the documentation for that service's tagging
  /// APIs for more information.
  /// </note>
  ///
  /// Parameter [tenantIds] :
  /// A consistent and opaque identifier, created and maintained by the builder
  /// to represent a segment of their users.
  Future<CreateMeetingResponse> createMeeting({
    required String externalMeetingId,
    required String mediaRegion,
    String? clientRequestToken,
    MediaPlacementNetworkType? mediaPlacementNetworkType,
    MeetingFeaturesConfiguration? meetingFeatures,
    String? meetingHostId,
    NotificationsConfiguration? notificationsConfiguration,
    String? primaryMeetingId,
    List<Tag>? tags,
    List<String>? tenantIds,
  }) async {
    final $payload = <String, dynamic>{
      'ExternalMeetingId': externalMeetingId,
      'MediaRegion': mediaRegion,
      'ClientRequestToken': clientRequestToken ?? _s.generateIdempotencyToken(),
      if (mediaPlacementNetworkType != null)
        'MediaPlacementNetworkType': mediaPlacementNetworkType.value,
      if (meetingFeatures != null) 'MeetingFeatures': meetingFeatures,
      if (meetingHostId != null) 'MeetingHostId': meetingHostId,
      if (notificationsConfiguration != null)
        'NotificationsConfiguration': notificationsConfiguration,
      if (primaryMeetingId != null) 'PrimaryMeetingId': primaryMeetingId,
      if (tags != null) 'Tags': tags,
      if (tenantIds != null) 'TenantIds': tenantIds,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/meetings',
      exceptionFnMap: _exceptionFns,
    );
    return CreateMeetingResponse.fromJson(response);
  }

  /// Creates a new Amazon Chime SDK meeting in the specified media Region, with
  /// attendees. For more information about specifying media Regions, see <a
  /// href="https://docs.aws.amazon.com/chime-sdk/latest/dg/sdk-available-regions">Available
  /// Regions</a> and <a
  /// href="https://docs.aws.amazon.com/chime-sdk/latest/dg/chime-sdk-meetings-regions.html">Using
  /// meeting Regions</a>, both in the <i>Amazon Chime SDK Developer Guide</i>.
  /// For more information about the Amazon Chime SDK, see <a
  /// href="https://docs.aws.amazon.com/chime-sdk/latest/dg/meetings-sdk.html">Using
  /// the Amazon Chime SDK</a> in the <i>Amazon Chime SDK Developer Guide</i>.
  /// <note>
  /// If you use this API in conjuction with the and APIs, and you don't specify
  /// the <code>MeetingFeatures.Content.MaxResolution</code> or
  /// <code>MeetingFeatures.Video.MaxResolution</code> parameters, the following
  /// defaults are used:
  ///
  /// <ul>
  /// <li>
  /// Content.MaxResolution: FHD
  /// </li>
  /// <li>
  /// Video.MaxResolution: HD
  /// </li>
  /// </ul> </note>
  ///
  /// May throw [BadRequestException].
  /// May throw [ConflictException].
  /// May throw [ForbiddenException].
  /// May throw [LimitExceededException].
  /// May throw [ServiceFailureException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [attendees] :
  /// The attendee information, including attendees' IDs and join tokens.
  ///
  /// Parameter [externalMeetingId] :
  /// The external meeting ID.
  ///
  /// Pattern: <code>\[-_&@+=,(){}\\[\\]\/«».:|'"#a-zA-Z0-9À-ÿ\s\]*</code>
  ///
  /// Values that begin with <code>aws:</code> are reserved. You can't configure
  /// a value that uses this prefix. Case insensitive.
  ///
  /// Parameter [mediaRegion] :
  /// The Region in which to create the meeting.
  ///
  /// Available values: <code>af-south-1</code>, <code>ap-northeast-1</code>,
  /// <code>ap-northeast-2</code>, <code>ap-south-1</code>,
  /// <code>ap-southeast-1</code>, <code>ap-southeast-2</code>,
  /// <code>ca-central-1</code>, <code>eu-central-1</code>,
  /// <code>eu-north-1</code>, <code>eu-south-1</code>, <code>eu-west-1</code>,
  /// <code>eu-west-2</code>, <code>eu-west-3</code>, <code>sa-east-1</code>,
  /// <code>us-east-1</code>, <code>us-east-2</code>, <code>us-west-1</code>,
  /// <code>us-west-2</code>.
  ///
  /// Available values in Amazon Web Services GovCloud (US) Regions:
  /// <code>us-gov-east-1</code>, <code>us-gov-west-1</code>.
  ///
  /// Parameter [clientRequestToken] :
  /// The unique identifier for the client request. Use a different token for
  /// different meetings.
  ///
  /// Parameter [mediaPlacementNetworkType] :
  /// The type of network for the media placement. Either IPv4 only or
  /// dual-stack (IPv4 and IPv6).
  ///
  /// Parameter [meetingFeatures] :
  /// Lists the audio and video features enabled for a meeting, such as echo
  /// reduction.
  ///
  /// Parameter [meetingHostId] :
  /// Reserved.
  ///
  /// Parameter [notificationsConfiguration] :
  /// The configuration for resource targets to receive notifications when
  /// meeting and attendee events occur.
  ///
  /// Parameter [primaryMeetingId] :
  /// When specified, replicates the media from the primary meeting to the new
  /// meeting.
  ///
  /// Parameter [tags] :
  /// The tags in the request.
  ///
  /// Parameter [tenantIds] :
  /// A consistent and opaque identifier, created and maintained by the builder
  /// to represent a segment of their users.
  Future<CreateMeetingWithAttendeesResponse> createMeetingWithAttendees({
    required List<CreateAttendeeRequestItem> attendees,
    required String externalMeetingId,
    required String mediaRegion,
    String? clientRequestToken,
    MediaPlacementNetworkType? mediaPlacementNetworkType,
    MeetingFeaturesConfiguration? meetingFeatures,
    String? meetingHostId,
    NotificationsConfiguration? notificationsConfiguration,
    String? primaryMeetingId,
    List<Tag>? tags,
    List<String>? tenantIds,
  }) async {
    final $payload = <String, dynamic>{
      'Attendees': attendees,
      'ExternalMeetingId': externalMeetingId,
      'MediaRegion': mediaRegion,
      'ClientRequestToken': clientRequestToken ?? _s.generateIdempotencyToken(),
      if (mediaPlacementNetworkType != null)
        'MediaPlacementNetworkType': mediaPlacementNetworkType.value,
      if (meetingFeatures != null) 'MeetingFeatures': meetingFeatures,
      if (meetingHostId != null) 'MeetingHostId': meetingHostId,
      if (notificationsConfiguration != null)
        'NotificationsConfiguration': notificationsConfiguration,
      if (primaryMeetingId != null) 'PrimaryMeetingId': primaryMeetingId,
      if (tags != null) 'Tags': tags,
      if (tenantIds != null) 'TenantIds': tenantIds,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/meetings?operation=create-attendees',
      exceptionFnMap: _exceptionFns,
    );
    return CreateMeetingWithAttendeesResponse.fromJson(response);
  }

  /// Deletes an attendee from the specified Amazon Chime SDK meeting and
  /// deletes their <code>JoinToken</code>. Attendees are automatically deleted
  /// when a Amazon Chime SDK meeting is deleted. For more information about the
  /// Amazon Chime SDK, see <a
  /// href="https://docs.aws.amazon.com/chime-sdk/latest/dg/meetings-sdk.html">Using
  /// the Amazon Chime SDK</a> in the <i>Amazon Chime Developer Guide</i>.
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [NotFoundException].
  /// May throw [ServiceFailureException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [attendeeId] :
  /// The Amazon Chime SDK attendee ID.
  ///
  /// Parameter [meetingId] :
  /// The Amazon Chime SDK meeting ID.
  Future<void> deleteAttendee({
    required String attendeeId,
    required String meetingId,
  }) async {
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/meetings/${Uri.encodeComponent(meetingId)}/attendees/${Uri.encodeComponent(attendeeId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes the specified Amazon Chime SDK meeting. The operation deletes all
  /// attendees, disconnects all clients, and prevents new clients from joining
  /// the meeting. For more information about the Amazon Chime SDK, see <a
  /// href="https://docs.aws.amazon.com/chime-sdk/latest/dg/meetings-sdk.html">Using
  /// the Amazon Chime SDK</a> in the <i>Amazon Chime Developer Guide</i>.
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [NotFoundException].
  /// May throw [ServiceFailureException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [meetingId] :
  /// The Amazon Chime SDK meeting ID.
  Future<void> deleteMeeting({
    required String meetingId,
  }) async {
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/meetings/${Uri.encodeComponent(meetingId)}',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Gets the Amazon Chime SDK attendee details for a specified meeting ID and
  /// attendee ID. For more information about the Amazon Chime SDK, see <a
  /// href="https://docs.aws.amazon.com/chime-sdk/latest/dg/meetings-sdk.html">Using
  /// the Amazon Chime SDK</a> in the <i>Amazon Chime Developer Guide</i>.
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [NotFoundException].
  /// May throw [ServiceFailureException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [attendeeId] :
  /// The Amazon Chime SDK attendee ID.
  ///
  /// Parameter [meetingId] :
  /// The Amazon Chime SDK meeting ID.
  Future<GetAttendeeResponse> getAttendee({
    required String attendeeId,
    required String meetingId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/meetings/${Uri.encodeComponent(meetingId)}/attendees/${Uri.encodeComponent(attendeeId)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetAttendeeResponse.fromJson(response);
  }

  /// Gets the Amazon Chime SDK meeting details for the specified meeting ID.
  /// For more information about the Amazon Chime SDK, see <a
  /// href="https://docs.aws.amazon.com/chime-sdk/latest/dg/meetings-sdk.html">Using
  /// the Amazon Chime SDK</a> in the <i>Amazon Chime Developer Guide</i>.
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [NotFoundException].
  /// May throw [ServiceFailureException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [meetingId] :
  /// The Amazon Chime SDK meeting ID.
  Future<GetMeetingResponse> getMeeting({
    required String meetingId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/meetings/${Uri.encodeComponent(meetingId)}',
      exceptionFnMap: _exceptionFns,
    );
    return GetMeetingResponse.fromJson(response);
  }

  /// Lists the attendees for the specified Amazon Chime SDK meeting. For more
  /// information about the Amazon Chime SDK, see <a
  /// href="https://docs.aws.amazon.com/chime-sdk/latest/dg/meetings-sdk.html">Using
  /// the Amazon Chime SDK</a> in the <i>Amazon Chime Developer Guide</i>.
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [NotFoundException].
  /// May throw [ServiceFailureException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [meetingId] :
  /// The Amazon Chime SDK meeting ID.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return in a single call.
  ///
  /// Parameter [nextToken] :
  /// The token to use to retrieve the next page of results.
  Future<ListAttendeesResponse> listAttendees({
    required String meetingId,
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
      if (maxResults != null) 'max-results': [maxResults.toString()],
      if (nextToken != null) 'next-token': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/meetings/${Uri.encodeComponent(meetingId)}/attendees',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListAttendeesResponse.fromJson(response);
  }

  /// Returns a list of the tags available for the specified resource.
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceFailureException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [resourceARN] :
  /// The ARN of the resource.
  Future<ListTagsForResourceResponse> listTagsForResource({
    required String resourceARN,
  }) async {
    final $query = <String, List<String>>{
      'arn': [resourceARN],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/tags',
      queryParams: $query,
      exceptionFnMap: _exceptionFns,
    );
    return ListTagsForResourceResponse.fromJson(response);
  }

  /// Starts transcription for the specified <code>meetingId</code>. For more
  /// information, refer to <a
  /// href="https://docs.aws.amazon.com/chime-sdk/latest/dg/meeting-transcription.html">
  /// Using Amazon Chime SDK live transcription </a> in the <i>Amazon Chime SDK
  /// Developer Guide</i>.
  ///
  /// If you specify an invalid configuration, a <code>TranscriptFailed</code>
  /// event will be sent with the contents of the
  /// <code>BadRequestException</code> generated by Amazon Transcribe. For more
  /// information on each parameter and which combinations are valid, refer to
  /// the <a
  /// href="https://docs.aws.amazon.com/transcribe/latest/APIReference/API_streaming_StartStreamTranscription.html">StartStreamTranscription</a>
  /// API in the <i>Amazon Transcribe Developer Guide</i>.
  /// <note>
  /// By default, Amazon Transcribe may use and store audio content processed by
  /// the service to develop and improve Amazon Web Services AI/ML services as
  /// further described in section 50 of the <a
  /// href="https://aws.amazon.com/service-terms/">Amazon Web Services Service
  /// Terms</a>. Using Amazon Transcribe may be subject to federal and state
  /// laws or regulations regarding the recording or interception of electronic
  /// communications. It is your and your end users’ responsibility to comply
  /// with all applicable laws regarding the recording, including properly
  /// notifying all participants in a recorded session or communication that the
  /// session or communication is being recorded, and obtaining all necessary
  /// consents. You can opt out from Amazon Web Services using audio content to
  /// develop and improve AWS AI/ML services by configuring an AI services opt
  /// out policy using Amazon Web Services Organizations.
  /// </note>
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [LimitExceededException].
  /// May throw [NotFoundException].
  /// May throw [ServiceFailureException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  /// May throw [UnauthorizedException].
  /// May throw [UnprocessableEntityException].
  ///
  /// Parameter [meetingId] :
  /// The unique ID of the meeting being transcribed.
  ///
  /// Parameter [transcriptionConfiguration] :
  /// The configuration for the current transcription operation. Must contain
  /// <code>EngineTranscribeSettings</code> or
  /// <code>EngineTranscribeMedicalSettings</code>.
  Future<void> startMeetingTranscription({
    required String meetingId,
    required TranscriptionConfiguration transcriptionConfiguration,
  }) async {
    final $payload = <String, dynamic>{
      'TranscriptionConfiguration': transcriptionConfiguration,
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/meetings/${Uri.encodeComponent(meetingId)}/transcription?operation=start',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Stops transcription for the specified <code>meetingId</code>. For more
  /// information, refer to <a
  /// href="https://docs.aws.amazon.com/chime-sdk/latest/dg/meeting-transcription.html">
  /// Using Amazon Chime SDK live transcription </a> in the <i>Amazon Chime SDK
  /// Developer Guide</i>.
  /// <important>
  /// By default, Amazon Transcribe may use and store audio content processed by
  /// the service to develop and improve Amazon Web Services AI/ML services as
  /// further described in section 50 of the <a
  /// href="https://aws.amazon.com/service-terms/">Amazon Web Services Service
  /// Terms</a>. Using Amazon Transcribe may be subject to federal and state
  /// laws or regulations regarding the recording or interception of electronic
  /// communications. It is your and your end users’ responsibility to comply
  /// with all applicable laws regarding the recording, including properly
  /// notifying all participants in a recorded session or communication that the
  /// session or communication is being recorded, and obtaining all necessary
  /// consents. You can opt out from Amazon Web Services using audio content to
  /// develop and improve Amazon Web Services AI/ML services by configuring an
  /// AI services opt out policy using Amazon Web Services Organizations.
  /// </important>
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [NotFoundException].
  /// May throw [ServiceFailureException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  /// May throw [UnauthorizedException].
  /// May throw [UnprocessableEntityException].
  ///
  /// Parameter [meetingId] :
  /// The unique ID of the meeting for which you stop transcription.
  Future<void> stopMeetingTranscription({
    required String meetingId,
  }) async {
    await _protocol.send(
      payload: null,
      method: 'POST',
      requestUri:
          '/meetings/${Uri.encodeComponent(meetingId)}/transcription?operation=stop',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// The resource that supports tags.
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceFailureException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  /// May throw [TooManyTagsException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [resourceARN] :
  /// The ARN of the resource.
  ///
  /// Parameter [tags] :
  /// Lists the requested tags.
  Future<void> tagResource({
    required String resourceARN,
    required List<Tag> tags,
  }) async {
    final $payload = <String, dynamic>{
      'ResourceARN': resourceARN,
      'Tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/tags?operation=tag-resource',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Removes the specified tags from the specified resources. When you specify
  /// a tag key, the action removes both that key and its associated value. The
  /// operation succeeds even if you attempt to remove tags from a resource that
  /// were already removed. Note the following:
  ///
  /// <ul>
  /// <li>
  /// To remove tags from a resource, you need the necessary permissions for the
  /// service that the resource belongs to as well as permissions for removing
  /// tags. For more information, see the documentation for the service whose
  /// resource you want to untag.
  /// </li>
  /// <li>
  /// You can only tag resources that are located in the specified Amazon Web
  /// Services Region for the calling Amazon Web Services account.
  /// </li>
  /// </ul>
  /// <b>Minimum permissions</b>
  ///
  /// In addition to the <code>tag:UntagResources</code> permission required by
  /// this operation, you must also have the remove tags permission defined by
  /// the service that created the resource. For example, to remove the tags
  /// from an Amazon EC2 instance using the <code>UntagResources</code>
  /// operation, you must have both of the following permissions:
  ///
  /// <code>tag:UntagResource</code>
  ///
  /// <code>ChimeSDKMeetings:DeleteTags</code>
  ///
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceFailureException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [resourceARN] :
  /// The ARN of the resource that you're removing tags from.
  ///
  /// Parameter [tagKeys] :
  /// The tag keys being removed from the resources.
  Future<void> untagResource({
    required String resourceARN,
    required List<String> tagKeys,
  }) async {
    final $payload = <String, dynamic>{
      'ResourceARN': resourceARN,
      'TagKeys': tagKeys,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/tags?operation=untag-resource',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// The capabilities that you want to update.
  /// <note>
  /// You use the capabilities with a set of values that control what the
  /// capabilities can do, such as <code>SendReceive</code> data. For more
  /// information about those values, see .
  /// </note>
  /// When using capabilities, be aware of these corner cases:
  ///
  /// <ul>
  /// <li>
  /// If you specify <code>MeetingFeatures:Video:MaxResolution:None</code> when
  /// you create a meeting, all API requests that include
  /// <code>SendReceive</code>, <code>Send</code>, or <code>Receive</code> for
  /// <code>AttendeeCapabilities:Video</code> will be rejected with
  /// <code>ValidationError 400</code>.
  /// </li>
  /// <li>
  /// If you specify <code>MeetingFeatures:Content:MaxResolution:None</code>
  /// when you create a meeting, all API requests that include
  /// <code>SendReceive</code>, <code>Send</code>, or <code>Receive</code> for
  /// <code>AttendeeCapabilities:Content</code> will be rejected with
  /// <code>ValidationError 400</code>.
  /// </li>
  /// <li>
  /// You can't set <code>content</code> capabilities to
  /// <code>SendReceive</code> or <code>Receive</code> unless you also set
  /// <code>video</code> capabilities to <code>SendReceive</code> or
  /// <code>Receive</code>. If you don't set the <code>video</code> capability
  /// to receive, the response will contain an HTTP 400 Bad Request status code.
  /// However, you can set your <code>video</code> capability to receive and you
  /// set your <code>content</code> capability to not receive.
  /// </li>
  /// <li>
  /// If meeting features is defined as <code>Video:MaxResolution:None</code>
  /// but <code>Content:MaxResolution</code> is defined as something other than
  /// <code>None</code> and attendee capabilities are not defined in the API
  /// request, then the default attendee video capability is set to
  /// <code>Receive</code> and attendee content capability is set to
  /// <code>SendReceive</code>. This is because content <code>SendReceive</code>
  /// requires video to be at least <code>Receive</code>.
  /// </li>
  /// <li>
  /// When you change an <code>audio</code> capability from <code>None</code> or
  /// <code>Receive</code> to <code>Send</code> or <code>SendReceive</code> ,
  /// and if the attendee left their microphone unmuted, audio will flow from
  /// the attendee to the other meeting participants.
  /// </li>
  /// <li>
  /// When you change a <code>video</code> or <code>content</code> capability
  /// from <code>None</code> or <code>Receive</code> to <code>Send</code> or
  /// <code>SendReceive</code> , and if the attendee turned on their video or
  /// content streams, remote attendees can receive those streams, but only
  /// after media renegotiation between the client and the Amazon Chime back-end
  /// server.
  /// </li>
  /// </ul>
  ///
  /// May throw [BadRequestException].
  /// May throw [ConflictException].
  /// May throw [ForbiddenException].
  /// May throw [NotFoundException].
  /// May throw [ServiceFailureException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [attendeeId] :
  /// The ID of the attendee associated with the update request.
  ///
  /// Parameter [capabilities] :
  /// The capabilities that you want to update.
  ///
  /// Parameter [meetingId] :
  /// The ID of the meeting associated with the update request.
  Future<UpdateAttendeeCapabilitiesResponse> updateAttendeeCapabilities({
    required String attendeeId,
    required AttendeeCapabilities capabilities,
    required String meetingId,
  }) async {
    final $payload = <String, dynamic>{
      'Capabilities': capabilities,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri:
          '/meetings/${Uri.encodeComponent(meetingId)}/attendees/${Uri.encodeComponent(attendeeId)}/capabilities',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateAttendeeCapabilitiesResponse.fromJson(response);
  }
}

/// @nodoc
class BatchCreateAttendeeResponse {
  /// The attendee information, including attendees' IDs and join tokens.
  final List<Attendee>? attendees;

  /// If the action fails for one or more of the attendees in the request, a list
  /// of the attendees is returned, along with error codes and error messages.
  final List<CreateAttendeeError>? errors;

  BatchCreateAttendeeResponse({
    this.attendees,
    this.errors,
  });

  factory BatchCreateAttendeeResponse.fromJson(Map<String, dynamic> json) {
    return BatchCreateAttendeeResponse(
      attendees: (json['Attendees'] as List?)
          ?.nonNulls
          .map((e) => Attendee.fromJson(e as Map<String, dynamic>))
          .toList(),
      errors: (json['Errors'] as List?)
          ?.nonNulls
          .map((e) => CreateAttendeeError.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final attendees = this.attendees;
    final errors = this.errors;
    return {
      if (attendees != null) 'Attendees': attendees,
      if (errors != null) 'Errors': errors,
    };
  }
}

/// @nodoc
class CreateAttendeeResponse {
  /// The attendee information, including attendee ID and join token.
  final Attendee? attendee;

  CreateAttendeeResponse({
    this.attendee,
  });

  factory CreateAttendeeResponse.fromJson(Map<String, dynamic> json) {
    return CreateAttendeeResponse(
      attendee: json['Attendee'] != null
          ? Attendee.fromJson(json['Attendee'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final attendee = this.attendee;
    return {
      if (attendee != null) 'Attendee': attendee,
    };
  }
}

/// @nodoc
class CreateMeetingResponse {
  /// The meeting information, including the meeting ID and
  /// <code>MediaPlacement</code>.
  final Meeting? meeting;

  CreateMeetingResponse({
    this.meeting,
  });

  factory CreateMeetingResponse.fromJson(Map<String, dynamic> json) {
    return CreateMeetingResponse(
      meeting: json['Meeting'] != null
          ? Meeting.fromJson(json['Meeting'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final meeting = this.meeting;
    return {
      if (meeting != null) 'Meeting': meeting,
    };
  }
}

/// @nodoc
class CreateMeetingWithAttendeesResponse {
  /// The attendee information, including attendees' IDs and join tokens.
  final List<Attendee>? attendees;

  /// If the action fails for one or more of the attendees in the request, a list
  /// of the attendees is returned, along with error codes and error messages.
  final List<CreateAttendeeError>? errors;

  /// The meeting information, including the meeting ID and
  /// <code>MediaPlacement</code>.
  final Meeting? meeting;

  CreateMeetingWithAttendeesResponse({
    this.attendees,
    this.errors,
    this.meeting,
  });

  factory CreateMeetingWithAttendeesResponse.fromJson(
      Map<String, dynamic> json) {
    return CreateMeetingWithAttendeesResponse(
      attendees: (json['Attendees'] as List?)
          ?.nonNulls
          .map((e) => Attendee.fromJson(e as Map<String, dynamic>))
          .toList(),
      errors: (json['Errors'] as List?)
          ?.nonNulls
          .map((e) => CreateAttendeeError.fromJson(e as Map<String, dynamic>))
          .toList(),
      meeting: json['Meeting'] != null
          ? Meeting.fromJson(json['Meeting'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final attendees = this.attendees;
    final errors = this.errors;
    final meeting = this.meeting;
    return {
      if (attendees != null) 'Attendees': attendees,
      if (errors != null) 'Errors': errors,
      if (meeting != null) 'Meeting': meeting,
    };
  }
}

/// @nodoc
class GetAttendeeResponse {
  /// The Amazon Chime SDK attendee information.
  final Attendee? attendee;

  GetAttendeeResponse({
    this.attendee,
  });

  factory GetAttendeeResponse.fromJson(Map<String, dynamic> json) {
    return GetAttendeeResponse(
      attendee: json['Attendee'] != null
          ? Attendee.fromJson(json['Attendee'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final attendee = this.attendee;
    return {
      if (attendee != null) 'Attendee': attendee,
    };
  }
}

/// @nodoc
class GetMeetingResponse {
  /// The Amazon Chime SDK meeting information.
  final Meeting? meeting;

  GetMeetingResponse({
    this.meeting,
  });

  factory GetMeetingResponse.fromJson(Map<String, dynamic> json) {
    return GetMeetingResponse(
      meeting: json['Meeting'] != null
          ? Meeting.fromJson(json['Meeting'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final meeting = this.meeting;
    return {
      if (meeting != null) 'Meeting': meeting,
    };
  }
}

/// @nodoc
class ListAttendeesResponse {
  /// The Amazon Chime SDK attendee information.
  final List<Attendee>? attendees;

  /// The token to use to retrieve the next page of results.
  final String? nextToken;

  ListAttendeesResponse({
    this.attendees,
    this.nextToken,
  });

  factory ListAttendeesResponse.fromJson(Map<String, dynamic> json) {
    return ListAttendeesResponse(
      attendees: (json['Attendees'] as List?)
          ?.nonNulls
          .map((e) => Attendee.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final attendees = this.attendees;
    final nextToken = this.nextToken;
    return {
      if (attendees != null) 'Attendees': attendees,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// @nodoc
class ListTagsForResourceResponse {
  /// The tags requested for the specified resource.
  final List<Tag>? tags;

  ListTagsForResourceResponse({
    this.tags,
  });

  factory ListTagsForResourceResponse.fromJson(Map<String, dynamic> json) {
    return ListTagsForResourceResponse(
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
class UpdateAttendeeCapabilitiesResponse {
  /// The updated attendee data.
  final Attendee? attendee;

  UpdateAttendeeCapabilitiesResponse({
    this.attendee,
  });

  factory UpdateAttendeeCapabilitiesResponse.fromJson(
      Map<String, dynamic> json) {
    return UpdateAttendeeCapabilitiesResponse(
      attendee: json['Attendee'] != null
          ? Attendee.fromJson(json['Attendee'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final attendee = this.attendee;
    return {
      if (attendee != null) 'Attendee': attendee,
    };
  }
}

/// An Amazon Chime SDK meeting attendee. Includes a unique
/// <code>AttendeeId</code> and <code>JoinToken</code>. The
/// <code>JoinToken</code> allows a client to authenticate and join as the
/// specified attendee. The <code>JoinToken</code> expires when the meeting
/// ends, or when <a>DeleteAttendee</a> is called. After that, the attendee is
/// unable to join the meeting.
///
/// We recommend securely transferring each <code>JoinToken</code> from your
/// server application to the client so that no other client has access to the
/// token except for the one authorized to represent the attendee.
///
/// @nodoc
class Attendee {
  /// The Amazon Chime SDK attendee ID.
  final String? attendeeId;

  /// The capabilities assigned to an attendee: audio, video, or content.
  /// <note>
  /// You use the capabilities with a set of values that control what the
  /// capabilities can do, such as <code>SendReceive</code> data. For more
  /// information about those values, see .
  /// </note>
  /// When using capabilities, be aware of these corner cases:
  ///
  /// <ul>
  /// <li>
  /// If you specify <code>MeetingFeatures:Video:MaxResolution:None</code> when
  /// you create a meeting, all API requests that include
  /// <code>SendReceive</code>, <code>Send</code>, or <code>Receive</code> for
  /// <code>AttendeeCapabilities:Video</code> will be rejected with
  /// <code>ValidationError 400</code>.
  /// </li>
  /// <li>
  /// If you specify <code>MeetingFeatures:Content:MaxResolution:None</code> when
  /// you create a meeting, all API requests that include
  /// <code>SendReceive</code>, <code>Send</code>, or <code>Receive</code> for
  /// <code>AttendeeCapabilities:Content</code> will be rejected with
  /// <code>ValidationError 400</code>.
  /// </li>
  /// <li>
  /// You can't set <code>content</code> capabilities to <code>SendReceive</code>
  /// or <code>Receive</code> unless you also set <code>video</code> capabilities
  /// to <code>SendReceive</code> or <code>Receive</code>. If you don't set the
  /// <code>video</code> capability to receive, the response will contain an HTTP
  /// 400 Bad Request status code. However, you can set your <code>video</code>
  /// capability to receive and you set your <code>content</code> capability to
  /// not receive.
  /// </li>
  /// <li>
  /// If meeting features is defined as <code>Video:MaxResolution:None</code> but
  /// <code>Content:MaxResolution</code> is defined as something other than
  /// <code>None</code> and attendee capabilities are not defined in the API
  /// request, then the default attendee video capability is set to
  /// <code>Receive</code> and attendee content capability is set to
  /// <code>SendReceive</code>. This is because content <code>SendReceive</code>
  /// requires video to be at least <code>Receive</code>.
  /// </li>
  /// <li>
  /// When you change an <code>audio</code> capability from <code>None</code> or
  /// <code>Receive</code> to <code>Send</code> or <code>SendReceive</code> , and
  /// if the attendee left their microphone unmuted, audio will flow from the
  /// attendee to the other meeting participants.
  /// </li>
  /// <li>
  /// When you change a <code>video</code> or <code>content</code> capability from
  /// <code>None</code> or <code>Receive</code> to <code>Send</code> or
  /// <code>SendReceive</code> , and if the attendee turned on their video or
  /// content streams, remote attendees can receive those streams, but only after
  /// media renegotiation between the client and the Amazon Chime back-end server.
  /// </li>
  /// </ul>
  final AttendeeCapabilities? capabilities;

  /// The Amazon Chime SDK external user ID. An idempotency token. Links the
  /// attendee to an identity managed by a builder application.
  ///
  /// Pattern: <code>\[-_&@+=,(){}\\[\\]\/«».:|'"#a-zA-Z0-9À-ÿ\s\]*</code>
  ///
  /// Values that begin with <code>aws:</code> are reserved. You can't configure a
  /// value that uses this prefix. Case insensitive.
  final String? externalUserId;

  /// The join token used by the Amazon Chime SDK attendee.
  final String? joinToken;

  Attendee({
    this.attendeeId,
    this.capabilities,
    this.externalUserId,
    this.joinToken,
  });

  factory Attendee.fromJson(Map<String, dynamic> json) {
    return Attendee(
      attendeeId: json['AttendeeId'] as String?,
      capabilities: json['Capabilities'] != null
          ? AttendeeCapabilities.fromJson(
              json['Capabilities'] as Map<String, dynamic>)
          : null,
      externalUserId: json['ExternalUserId'] as String?,
      joinToken: json['JoinToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final attendeeId = this.attendeeId;
    final capabilities = this.capabilities;
    final externalUserId = this.externalUserId;
    final joinToken = this.joinToken;
    return {
      if (attendeeId != null) 'AttendeeId': attendeeId,
      if (capabilities != null) 'Capabilities': capabilities,
      if (externalUserId != null) 'ExternalUserId': externalUserId,
      if (joinToken != null) 'JoinToken': joinToken,
    };
  }
}

/// The media capabilities of an attendee: audio, video, or content.
/// <note>
/// You use the capabilities with a set of values that control what the
/// capabilities can do, such as <code>SendReceive</code> data. For more
/// information, refer to and .
/// </note>
/// When using capabilities, be aware of these corner cases:
///
/// <ul>
/// <li>
/// If you specify <code>MeetingFeatures:Video:MaxResolution:None</code> when
/// you create a meeting, all API requests that include
/// <code>SendReceive</code>, <code>Send</code>, or <code>Receive</code> for
/// <code>AttendeeCapabilities:Video</code> will be rejected with
/// <code>ValidationError 400</code>.
/// </li>
/// <li>
/// If you specify <code>MeetingFeatures:Content:MaxResolution:None</code> when
/// you create a meeting, all API requests that include
/// <code>SendReceive</code>, <code>Send</code>, or <code>Receive</code> for
/// <code>AttendeeCapabilities:Content</code> will be rejected with
/// <code>ValidationError 400</code>.
/// </li>
/// <li>
/// You can't set <code>content</code> capabilities to <code>SendReceive</code>
/// or <code>Receive</code> unless you also set <code>video</code> capabilities
/// to <code>SendReceive</code> or <code>Receive</code>. If you don't set the
/// <code>video</code> capability to receive, the response will contain an HTTP
/// 400 Bad Request status code. However, you can set your <code>video</code>
/// capability to receive and you set your <code>content</code> capability to
/// not receive.
/// </li>
/// <li>
/// If meeting features is defined as <code>Video:MaxResolution:None</code> but
/// <code>Content:MaxResolution</code> is defined as something other than
/// <code>None</code> and attendee capabilities are not defined in the API
/// request, then the default attendee video capability is set to
/// <code>Receive</code> and attendee content capability is set to
/// <code>SendReceive</code>. This is because content <code>SendReceive</code>
/// requires video to be at least <code>Receive</code>.
/// </li>
/// <li>
/// When you change an <code>audio</code> capability from <code>None</code> or
/// <code>Receive</code> to <code>Send</code> or <code>SendReceive</code> , and
/// an attendee unmutes their microphone, audio flows from the attendee to the
/// other meeting participants.
/// </li>
/// <li>
/// When you change a <code>video</code> or <code>content</code> capability from
/// <code>None</code> or <code>Receive</code> to <code>Send</code> or
/// <code>SendReceive</code> , and the attendee turns on their video or content
/// streams, remote attendees can receive those streams, but only after media
/// renegotiation between the client and the Amazon Chime back-end server.
/// </li>
/// </ul>
///
/// @nodoc
class AttendeeCapabilities {
  /// The audio capability assigned to an attendee.
  final MediaCapabilities audio;

  /// The content capability assigned to an attendee.
  final MediaCapabilities content;

  /// The video capability assigned to an attendee.
  final MediaCapabilities video;

  AttendeeCapabilities({
    required this.audio,
    required this.content,
    required this.video,
  });

  factory AttendeeCapabilities.fromJson(Map<String, dynamic> json) {
    return AttendeeCapabilities(
      audio: MediaCapabilities.fromString((json['Audio'] as String?) ?? ''),
      content: MediaCapabilities.fromString((json['Content'] as String?) ?? ''),
      video: MediaCapabilities.fromString((json['Video'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final audio = this.audio;
    final content = this.content;
    final video = this.video;
    return {
      'Audio': audio.value,
      'Content': content.value,
      'Video': video.value,
    };
  }
}

/// @nodoc
class MediaCapabilities {
  static const sendReceive = MediaCapabilities._('SendReceive');
  static const send = MediaCapabilities._('Send');
  static const receive = MediaCapabilities._('Receive');
  static const none = MediaCapabilities._('None');

  final String value;

  const MediaCapabilities._(this.value);

  static const values = [sendReceive, send, receive, none];

  static MediaCapabilities fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => MediaCapabilities._(value));

  @override
  bool operator ==(other) => other is MediaCapabilities && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A key-value pair that you define.
///
/// @nodoc
class Tag {
  /// The tag's key.
  final String key;

  /// The tag's value.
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

/// The configuration for the current transcription operation. Must contain
/// <code>EngineTranscribeSettings</code> or
/// <code>EngineTranscribeMedicalSettings</code>.
///
/// @nodoc
class TranscriptionConfiguration {
  /// The transcription configuration settings passed to Amazon Transcribe
  /// Medical.
  final EngineTranscribeMedicalSettings? engineTranscribeMedicalSettings;

  /// The transcription configuration settings passed to Amazon Transcribe.
  final EngineTranscribeSettings? engineTranscribeSettings;

  TranscriptionConfiguration({
    this.engineTranscribeMedicalSettings,
    this.engineTranscribeSettings,
  });

  Map<String, dynamic> toJson() {
    final engineTranscribeMedicalSettings =
        this.engineTranscribeMedicalSettings;
    final engineTranscribeSettings = this.engineTranscribeSettings;
    return {
      if (engineTranscribeMedicalSettings != null)
        'EngineTranscribeMedicalSettings': engineTranscribeMedicalSettings,
      if (engineTranscribeSettings != null)
        'EngineTranscribeSettings': engineTranscribeSettings,
    };
  }
}

/// Settings specific for Amazon Transcribe as the live transcription engine.
///
/// If you specify an invalid combination of parameters, a
/// <code>TranscriptFailed</code> event will be sent with the contents of the
/// <code>BadRequestException</code> generated by Amazon Transcribe. For more
/// information on each parameter and which combinations are valid, refer to the
/// <a
/// href="https://docs.aws.amazon.com/transcribe/latest/APIReference/API_streaming_StartStreamTranscription.html">StartStreamTranscription</a>
/// API in the <i>Amazon Transcribe Developer Guide</i>.
///
/// @nodoc
class EngineTranscribeSettings {
  /// Labels all personally identifiable information (PII) identified in your
  /// transcript. If you don't include <code>PiiEntityTypes</code>, all PII is
  /// identified.
  /// <note>
  /// You can’t set <code>ContentIdentificationType</code> and
  /// <code>ContentRedactionType</code>.
  /// </note>
  final TranscribeContentIdentificationType? contentIdentificationType;

  /// Content redaction is performed at the segment level. If you don't include
  /// <code>PiiEntityTypes</code>, all PII is redacted.
  /// <note>
  /// You can’t set <code>ContentRedactionType</code> and
  /// <code>ContentIdentificationType</code>.
  /// </note>
  final TranscribeContentRedactionType? contentRedactionType;

  /// Enables partial result stabilization for your transcription. Partial result
  /// stabilization can reduce latency in your output, but may impact accuracy.
  final bool? enablePartialResultsStabilization;

  /// Enables automatic language identification for your transcription.
  ///
  /// If you include <code>IdentifyLanguage</code>, you can optionally use
  /// <code>LanguageOptions</code> to include a list of language codes that you
  /// think may be present in your audio stream. Including language options can
  /// improve transcription accuracy.
  ///
  /// You can also use <code>PreferredLanguage</code> to include a preferred
  /// language. Doing so can help Amazon Transcribe identify the language faster.
  ///
  /// You must include either <code>LanguageCode</code> or
  /// <code>IdentifyLanguage</code>.
  ///
  /// Language identification can't be combined with custom language models or
  /// redaction.
  final bool? identifyLanguage;

  /// Specify the language code that represents the language spoken.
  ///
  /// If you're unsure of the language spoken in your audio, consider using
  /// <code>IdentifyLanguage</code> to enable automatic language identification.
  final TranscribeLanguageCode? languageCode;

  /// Specify the name of the custom language model that you want to use when
  /// processing your transcription. Note that language model names are case
  /// sensitive.
  ///
  /// The language of the specified language model must match the language code.
  /// If the languages don't match, the custom language model isn't applied. There
  /// are no errors or warnings associated with a language mismatch.
  ///
  /// If you use Amazon Transcribe in multiple Regions, the custom language model
  /// must be available in Amazon Transcribe in each Region.
  final String? languageModelName;

  /// Specify two or more language codes that represent the languages you think
  /// may be present in your media; including more than five is not recommended.
  /// If you're unsure what languages are present, do not include this parameter.
  ///
  /// Including language options can improve the accuracy of language
  /// identification.
  ///
  /// If you include <code>LanguageOptions</code>, you must also include
  /// <code>IdentifyLanguage</code>.
  /// <important>
  /// You can only include one language dialect per language. For example, you
  /// cannot include <code>en-US</code> and <code>en-AU</code>.
  /// </important>
  final String? languageOptions;

  /// Specify the level of stability to use when you enable partial results
  /// stabilization (<code>EnablePartialResultsStabilization</code>).
  ///
  /// Low stability provides the highest accuracy. High stability transcribes
  /// faster, but with slightly lower accuracy.
  final TranscribePartialResultsStability? partialResultsStability;

  /// Specify which types of personally identifiable information (PII) you want to
  /// redact in your transcript. You can include as many types as you'd like, or
  /// you can select <code>ALL</code>.
  ///
  /// Values must be comma-separated and can include: <code>ADDRESS</code>,
  /// <code>BANK_ACCOUNT_NUMBER</code>, <code>BANK_ROUTING</code>,
  /// <code>CREDIT_DEBIT_CVV</code>, <code>CREDIT_DEBIT_EXPIRY</code>
  /// <code>CREDIT_DEBIT_NUMBER</code>, <code>EMAIL</code>,<code>NAME</code>,
  /// <code>PHONE</code>, <code>PIN</code>, <code>SSN</code>, or <code>ALL</code>.
  ///
  /// Note that if you include <code>PiiEntityTypes</code>, you must also include
  /// <code>ContentIdentificationType</code> or <code>ContentRedactionType</code>.
  ///
  /// If you include <code>ContentRedactionType</code> or
  /// <code>ContentIdentificationType</code>, but do not include PiiEntityTypes,
  /// all PII is redacted or identified.
  final String? piiEntityTypes;

  /// Specify a preferred language from the subset of languages codes you
  /// specified in <code>LanguageOptions</code>.
  ///
  /// You can only use this parameter if you include <code>IdentifyLanguage</code>
  /// and <code>LanguageOptions</code>.
  final TranscribeLanguageCode? preferredLanguage;

  /// The Amazon Web Services Region in which to use Amazon Transcribe.
  ///
  /// If you don't specify a Region, then the <a
  /// href="https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_meeting-chime_CreateMeeting.html">MediaRegion</a>
  /// of the meeting is used. However, if Amazon Transcribe is not available in
  /// the <code>MediaRegion</code>, then a <code>TranscriptFailed</code> event is
  /// sent.
  ///
  /// Use <code>auto</code> to use Amazon Transcribe in a Region near the
  /// meeting’s <code>MediaRegion</code>. For more information, refer to <a
  /// href="https://docs.aws.amazon.com/chime-sdk/latest/dg/transcription-options.html#choose-region">Choosing
  /// a transcription Region</a> in the <i>Amazon Chime SDK Developer Guide</i>.
  final TranscribeRegion? region;

  /// Specify how you want your vocabulary filter applied to your transcript.
  ///
  /// To replace words with <code>***</code>, choose <code>mask</code>.
  ///
  /// To delete words, choose <code>remove</code>.
  ///
  /// To flag words without changing them, choose <code>tag</code>.
  final TranscribeVocabularyFilterMethod? vocabularyFilterMethod;

  /// Specify the name of the custom vocabulary filter that you want to use when
  /// processing your transcription. Note that vocabulary filter names are case
  /// sensitive.
  ///
  /// If you use Amazon Transcribe in multiple Regions, the vocabulary filter must
  /// be available in Amazon Transcribe in each Region.
  ///
  /// If you include <code>IdentifyLanguage</code> and want to use one or more
  /// vocabulary filters with your transcription, use the
  /// <code>VocabularyFilterNames</code> parameter instead.
  final String? vocabularyFilterName;

  /// Specify the names of the custom vocabulary filters that you want to use when
  /// processing your transcription. Note that vocabulary filter names are case
  /// sensitive.
  ///
  /// If you use Amazon Transcribe in multiple Regions, the vocabulary filter must
  /// be available in Amazon Transcribe in each Region.
  ///
  /// If you're <i>not</i> including <code>IdentifyLanguage</code> and want to use
  /// a custom vocabulary filter with your transcription, use the
  /// <code>VocabularyFilterName</code> parameter instead.
  final String? vocabularyFilterNames;

  /// Specify the name of the custom vocabulary that you want to use when
  /// processing your transcription. Note that vocabulary names are case
  /// sensitive.
  ///
  /// If you use Amazon Transcribe multiple Regions, the vocabulary must be
  /// available in Amazon Transcribe in each Region.
  ///
  /// If you include <code>IdentifyLanguage</code> and want to use one or more
  /// custom vocabularies with your transcription, use the
  /// <code>VocabularyNames</code> parameter instead.
  final String? vocabularyName;

  /// Specify the names of the custom vocabularies that you want to use when
  /// processing your transcription. Note that vocabulary names are case
  /// sensitive.
  ///
  /// If you use Amazon Transcribe in multiple Regions, the vocabulary must be
  /// available in Amazon Transcribe in each Region.
  ///
  /// If you don't include <code>IdentifyLanguage</code> and want to use a custom
  /// vocabulary with your transcription, use the <code>VocabularyName</code>
  /// parameter instead.
  final String? vocabularyNames;

  EngineTranscribeSettings({
    this.contentIdentificationType,
    this.contentRedactionType,
    this.enablePartialResultsStabilization,
    this.identifyLanguage,
    this.languageCode,
    this.languageModelName,
    this.languageOptions,
    this.partialResultsStability,
    this.piiEntityTypes,
    this.preferredLanguage,
    this.region,
    this.vocabularyFilterMethod,
    this.vocabularyFilterName,
    this.vocabularyFilterNames,
    this.vocabularyName,
    this.vocabularyNames,
  });

  Map<String, dynamic> toJson() {
    final contentIdentificationType = this.contentIdentificationType;
    final contentRedactionType = this.contentRedactionType;
    final enablePartialResultsStabilization =
        this.enablePartialResultsStabilization;
    final identifyLanguage = this.identifyLanguage;
    final languageCode = this.languageCode;
    final languageModelName = this.languageModelName;
    final languageOptions = this.languageOptions;
    final partialResultsStability = this.partialResultsStability;
    final piiEntityTypes = this.piiEntityTypes;
    final preferredLanguage = this.preferredLanguage;
    final region = this.region;
    final vocabularyFilterMethod = this.vocabularyFilterMethod;
    final vocabularyFilterName = this.vocabularyFilterName;
    final vocabularyFilterNames = this.vocabularyFilterNames;
    final vocabularyName = this.vocabularyName;
    final vocabularyNames = this.vocabularyNames;
    return {
      if (contentIdentificationType != null)
        'ContentIdentificationType': contentIdentificationType.value,
      if (contentRedactionType != null)
        'ContentRedactionType': contentRedactionType.value,
      if (enablePartialResultsStabilization != null)
        'EnablePartialResultsStabilization': enablePartialResultsStabilization,
      if (identifyLanguage != null) 'IdentifyLanguage': identifyLanguage,
      if (languageCode != null) 'LanguageCode': languageCode.value,
      if (languageModelName != null) 'LanguageModelName': languageModelName,
      if (languageOptions != null) 'LanguageOptions': languageOptions,
      if (partialResultsStability != null)
        'PartialResultsStability': partialResultsStability.value,
      if (piiEntityTypes != null) 'PiiEntityTypes': piiEntityTypes,
      if (preferredLanguage != null)
        'PreferredLanguage': preferredLanguage.value,
      if (region != null) 'Region': region.value,
      if (vocabularyFilterMethod != null)
        'VocabularyFilterMethod': vocabularyFilterMethod.value,
      if (vocabularyFilterName != null)
        'VocabularyFilterName': vocabularyFilterName,
      if (vocabularyFilterNames != null)
        'VocabularyFilterNames': vocabularyFilterNames,
      if (vocabularyName != null) 'VocabularyName': vocabularyName,
      if (vocabularyNames != null) 'VocabularyNames': vocabularyNames,
    };
  }
}

/// Settings specific to the Amazon Transcribe Medical engine.
///
/// @nodoc
class EngineTranscribeMedicalSettings {
  /// The language code specified for the Amazon Transcribe Medical engine.
  final TranscribeMedicalLanguageCode languageCode;

  /// The specialty specified for the Amazon Transcribe Medical engine.
  final TranscribeMedicalSpecialty specialty;

  /// The type of transcription.
  final TranscribeMedicalType type;

  /// Set this field to <code>PHI</code> to identify personal health information
  /// in the transcription output.
  final TranscribeMedicalContentIdentificationType? contentIdentificationType;

  /// The Amazon Web Services Region passed to Amazon Transcribe Medical. If you
  /// don't specify a Region, Amazon Chime uses the meeting's Region.
  final TranscribeMedicalRegion? region;

  /// The name of the vocabulary passed to Amazon Transcribe Medical.
  final String? vocabularyName;

  EngineTranscribeMedicalSettings({
    required this.languageCode,
    required this.specialty,
    required this.type,
    this.contentIdentificationType,
    this.region,
    this.vocabularyName,
  });

  Map<String, dynamic> toJson() {
    final languageCode = this.languageCode;
    final specialty = this.specialty;
    final type = this.type;
    final contentIdentificationType = this.contentIdentificationType;
    final region = this.region;
    final vocabularyName = this.vocabularyName;
    return {
      'LanguageCode': languageCode.value,
      'Specialty': specialty.value,
      'Type': type.value,
      if (contentIdentificationType != null)
        'ContentIdentificationType': contentIdentificationType.value,
      if (region != null) 'Region': region.value,
      if (vocabularyName != null) 'VocabularyName': vocabularyName,
    };
  }
}

/// @nodoc
class TranscribeMedicalLanguageCode {
  static const enUs = TranscribeMedicalLanguageCode._('en-US');

  final String value;

  const TranscribeMedicalLanguageCode._(this.value);

  static const values = [enUs];

  static TranscribeMedicalLanguageCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TranscribeMedicalLanguageCode._(value));

  @override
  bool operator ==(other) =>
      other is TranscribeMedicalLanguageCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class TranscribeMedicalSpecialty {
  static const primarycare = TranscribeMedicalSpecialty._('PRIMARYCARE');
  static const cardiology = TranscribeMedicalSpecialty._('CARDIOLOGY');
  static const neurology = TranscribeMedicalSpecialty._('NEUROLOGY');
  static const oncology = TranscribeMedicalSpecialty._('ONCOLOGY');
  static const radiology = TranscribeMedicalSpecialty._('RADIOLOGY');
  static const urology = TranscribeMedicalSpecialty._('UROLOGY');

  final String value;

  const TranscribeMedicalSpecialty._(this.value);

  static const values = [
    primarycare,
    cardiology,
    neurology,
    oncology,
    radiology,
    urology
  ];

  static TranscribeMedicalSpecialty fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TranscribeMedicalSpecialty._(value));

  @override
  bool operator ==(other) =>
      other is TranscribeMedicalSpecialty && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class TranscribeMedicalType {
  static const conversation = TranscribeMedicalType._('CONVERSATION');
  static const dictation = TranscribeMedicalType._('DICTATION');

  final String value;

  const TranscribeMedicalType._(this.value);

  static const values = [conversation, dictation];

  static TranscribeMedicalType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TranscribeMedicalType._(value));

  @override
  bool operator ==(other) =>
      other is TranscribeMedicalType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class TranscribeMedicalRegion {
  static const usEast_1 = TranscribeMedicalRegion._('us-east-1');
  static const usEast_2 = TranscribeMedicalRegion._('us-east-2');
  static const usWest_2 = TranscribeMedicalRegion._('us-west-2');
  static const apSoutheast_2 = TranscribeMedicalRegion._('ap-southeast-2');
  static const caCentral_1 = TranscribeMedicalRegion._('ca-central-1');
  static const euWest_1 = TranscribeMedicalRegion._('eu-west-1');
  static const auto = TranscribeMedicalRegion._('auto');

  final String value;

  const TranscribeMedicalRegion._(this.value);

  static const values = [
    usEast_1,
    usEast_2,
    usWest_2,
    apSoutheast_2,
    caCentral_1,
    euWest_1,
    auto
  ];

  static TranscribeMedicalRegion fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TranscribeMedicalRegion._(value));

  @override
  bool operator ==(other) =>
      other is TranscribeMedicalRegion && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class TranscribeMedicalContentIdentificationType {
  static const phi = TranscribeMedicalContentIdentificationType._('PHI');

  final String value;

  const TranscribeMedicalContentIdentificationType._(this.value);

  static const values = [phi];

  static TranscribeMedicalContentIdentificationType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TranscribeMedicalContentIdentificationType._(value));

  @override
  bool operator ==(other) =>
      other is TranscribeMedicalContentIdentificationType &&
      other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class TranscribeLanguageCode {
  static const enUs = TranscribeLanguageCode._('en-US');
  static const enGb = TranscribeLanguageCode._('en-GB');
  static const esUs = TranscribeLanguageCode._('es-US');
  static const frCa = TranscribeLanguageCode._('fr-CA');
  static const frFr = TranscribeLanguageCode._('fr-FR');
  static const enAu = TranscribeLanguageCode._('en-AU');
  static const itIt = TranscribeLanguageCode._('it-IT');
  static const deDe = TranscribeLanguageCode._('de-DE');
  static const ptBr = TranscribeLanguageCode._('pt-BR');
  static const jaJp = TranscribeLanguageCode._('ja-JP');
  static const koKr = TranscribeLanguageCode._('ko-KR');
  static const zhCn = TranscribeLanguageCode._('zh-CN');
  static const thTh = TranscribeLanguageCode._('th-TH');
  static const hiIn = TranscribeLanguageCode._('hi-IN');

  final String value;

  const TranscribeLanguageCode._(this.value);

  static const values = [
    enUs,
    enGb,
    esUs,
    frCa,
    frFr,
    enAu,
    itIt,
    deDe,
    ptBr,
    jaJp,
    koKr,
    zhCn,
    thTh,
    hiIn
  ];

  static TranscribeLanguageCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TranscribeLanguageCode._(value));

  @override
  bool operator ==(other) =>
      other is TranscribeLanguageCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class TranscribeVocabularyFilterMethod {
  static const remove = TranscribeVocabularyFilterMethod._('remove');
  static const mask = TranscribeVocabularyFilterMethod._('mask');
  static const tag = TranscribeVocabularyFilterMethod._('tag');

  final String value;

  const TranscribeVocabularyFilterMethod._(this.value);

  static const values = [remove, mask, tag];

  static TranscribeVocabularyFilterMethod fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TranscribeVocabularyFilterMethod._(value));

  @override
  bool operator ==(other) =>
      other is TranscribeVocabularyFilterMethod && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class TranscribeRegion {
  static const usEast_2 = TranscribeRegion._('us-east-2');
  static const usEast_1 = TranscribeRegion._('us-east-1');
  static const usWest_2 = TranscribeRegion._('us-west-2');
  static const apNortheast_2 = TranscribeRegion._('ap-northeast-2');
  static const apSoutheast_2 = TranscribeRegion._('ap-southeast-2');
  static const apNortheast_1 = TranscribeRegion._('ap-northeast-1');
  static const caCentral_1 = TranscribeRegion._('ca-central-1');
  static const euCentral_1 = TranscribeRegion._('eu-central-1');
  static const euWest_1 = TranscribeRegion._('eu-west-1');
  static const euWest_2 = TranscribeRegion._('eu-west-2');
  static const saEast_1 = TranscribeRegion._('sa-east-1');
  static const auto = TranscribeRegion._('auto');
  static const usGovWest_1 = TranscribeRegion._('us-gov-west-1');

  final String value;

  const TranscribeRegion._(this.value);

  static const values = [
    usEast_2,
    usEast_1,
    usWest_2,
    apNortheast_2,
    apSoutheast_2,
    apNortheast_1,
    caCentral_1,
    euCentral_1,
    euWest_1,
    euWest_2,
    saEast_1,
    auto,
    usGovWest_1
  ];

  static TranscribeRegion fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TranscribeRegion._(value));

  @override
  bool operator ==(other) => other is TranscribeRegion && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class TranscribePartialResultsStability {
  static const low = TranscribePartialResultsStability._('low');
  static const medium = TranscribePartialResultsStability._('medium');
  static const high = TranscribePartialResultsStability._('high');

  final String value;

  const TranscribePartialResultsStability._(this.value);

  static const values = [low, medium, high];

  static TranscribePartialResultsStability fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TranscribePartialResultsStability._(value));

  @override
  bool operator ==(other) =>
      other is TranscribePartialResultsStability && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class TranscribeContentIdentificationType {
  static const pii = TranscribeContentIdentificationType._('PII');

  final String value;

  const TranscribeContentIdentificationType._(this.value);

  static const values = [pii];

  static TranscribeContentIdentificationType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TranscribeContentIdentificationType._(value));

  @override
  bool operator ==(other) =>
      other is TranscribeContentIdentificationType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class TranscribeContentRedactionType {
  static const pii = TranscribeContentRedactionType._('PII');

  final String value;

  const TranscribeContentRedactionType._(this.value);

  static const values = [pii];

  static TranscribeContentRedactionType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TranscribeContentRedactionType._(value));

  @override
  bool operator ==(other) =>
      other is TranscribeContentRedactionType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A meeting created using the Amazon Chime SDK.
///
/// @nodoc
class Meeting {
  /// The external meeting ID.
  ///
  /// Pattern: <code>\[-_&@+=,(){}\\[\\]\/«».:|'"#a-zA-Z0-9À-ÿ\s\]*</code>
  ///
  /// Values that begin with <code>aws:</code> are reserved. You can't configure a
  /// value that uses this prefix. Case insensitive.
  final String? externalMeetingId;

  /// The media placement for the meeting.
  final MediaPlacement? mediaPlacement;

  /// The Region in which you create the meeting. Available values:
  /// <code>af-south-1</code>, <code>ap-northeast-1</code>,
  /// <code>ap-northeast-2</code>, <code>ap-south-1</code>,
  /// <code>ap-southeast-1</code>, <code>ap-southeast-2</code>,
  /// <code>ca-central-1</code>, <code>eu-central-1</code>,
  /// <code>eu-north-1</code>, <code>eu-south-1</code>, <code>eu-west-1</code>,
  /// <code>eu-west-2</code>, <code>eu-west-3</code>, <code>sa-east-1</code>,
  /// <code>us-east-1</code>, <code>us-east-2</code>, <code>us-west-1</code>,
  /// <code>us-west-2</code>.
  ///
  /// Available values in Amazon Web Services GovCloud (US) Regions:
  /// <code>us-gov-east-1</code>, <code>us-gov-west-1</code>.
  final String? mediaRegion;

  /// The ARN of the meeting.
  final String? meetingArn;

  /// The features available to a meeting, such as echo reduction.
  final MeetingFeaturesConfiguration? meetingFeatures;

  /// Reserved.
  final String? meetingHostId;

  /// The Amazon Chime SDK meeting ID.
  final String? meetingId;

  /// When specified, replicates the media from the primary meeting to this
  /// meeting.
  final String? primaryMeetingId;

  /// Array of strings.
  final List<String>? tenantIds;

  Meeting({
    this.externalMeetingId,
    this.mediaPlacement,
    this.mediaRegion,
    this.meetingArn,
    this.meetingFeatures,
    this.meetingHostId,
    this.meetingId,
    this.primaryMeetingId,
    this.tenantIds,
  });

  factory Meeting.fromJson(Map<String, dynamic> json) {
    return Meeting(
      externalMeetingId: json['ExternalMeetingId'] as String?,
      mediaPlacement: json['MediaPlacement'] != null
          ? MediaPlacement.fromJson(
              json['MediaPlacement'] as Map<String, dynamic>)
          : null,
      mediaRegion: json['MediaRegion'] as String?,
      meetingArn: json['MeetingArn'] as String?,
      meetingFeatures: json['MeetingFeatures'] != null
          ? MeetingFeaturesConfiguration.fromJson(
              json['MeetingFeatures'] as Map<String, dynamic>)
          : null,
      meetingHostId: json['MeetingHostId'] as String?,
      meetingId: json['MeetingId'] as String?,
      primaryMeetingId: json['PrimaryMeetingId'] as String?,
      tenantIds: (json['TenantIds'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final externalMeetingId = this.externalMeetingId;
    final mediaPlacement = this.mediaPlacement;
    final mediaRegion = this.mediaRegion;
    final meetingArn = this.meetingArn;
    final meetingFeatures = this.meetingFeatures;
    final meetingHostId = this.meetingHostId;
    final meetingId = this.meetingId;
    final primaryMeetingId = this.primaryMeetingId;
    final tenantIds = this.tenantIds;
    return {
      if (externalMeetingId != null) 'ExternalMeetingId': externalMeetingId,
      if (mediaPlacement != null) 'MediaPlacement': mediaPlacement,
      if (mediaRegion != null) 'MediaRegion': mediaRegion,
      if (meetingArn != null) 'MeetingArn': meetingArn,
      if (meetingFeatures != null) 'MeetingFeatures': meetingFeatures,
      if (meetingHostId != null) 'MeetingHostId': meetingHostId,
      if (meetingId != null) 'MeetingId': meetingId,
      if (primaryMeetingId != null) 'PrimaryMeetingId': primaryMeetingId,
      if (tenantIds != null) 'TenantIds': tenantIds,
    };
  }
}

/// A set of endpoints used by clients to connect to the media service group for
/// an Amazon Chime SDK meeting.
///
/// @nodoc
class MediaPlacement {
  /// The audio fallback URL.
  final String? audioFallbackUrl;

  /// The audio host URL.
  final String? audioHostUrl;

  /// The event ingestion URL.
  final String? eventIngestionUrl;

  /// The screen data URL.
  /// <important>
  /// <b>This parameter is deprecated and no longer used by the Amazon Chime
  /// SDK.</b>
  /// </important>
  final String? screenDataUrl;

  /// The screen sharing URL.
  /// <important>
  /// <b>This parameter is deprecated and no longer used by the Amazon Chime
  /// SDK.</b>
  /// </important>
  final String? screenSharingUrl;

  /// The screen viewing URL.
  /// <important>
  /// <b>This parameter is deprecated and no longer used by the Amazon Chime
  /// SDK.</b>
  /// </important>
  final String? screenViewingUrl;

  /// The signaling URL.
  final String? signalingUrl;

  /// The turn control URL.
  /// <important>
  /// <b>This parameter is deprecated and no longer used by the Amazon Chime
  /// SDK.</b>
  /// </important>
  final String? turnControlUrl;

  MediaPlacement({
    this.audioFallbackUrl,
    this.audioHostUrl,
    this.eventIngestionUrl,
    this.screenDataUrl,
    this.screenSharingUrl,
    this.screenViewingUrl,
    this.signalingUrl,
    this.turnControlUrl,
  });

  factory MediaPlacement.fromJson(Map<String, dynamic> json) {
    return MediaPlacement(
      audioFallbackUrl: json['AudioFallbackUrl'] as String?,
      audioHostUrl: json['AudioHostUrl'] as String?,
      eventIngestionUrl: json['EventIngestionUrl'] as String?,
      screenDataUrl: json['ScreenDataUrl'] as String?,
      screenSharingUrl: json['ScreenSharingUrl'] as String?,
      screenViewingUrl: json['ScreenViewingUrl'] as String?,
      signalingUrl: json['SignalingUrl'] as String?,
      turnControlUrl: json['TurnControlUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final audioFallbackUrl = this.audioFallbackUrl;
    final audioHostUrl = this.audioHostUrl;
    final eventIngestionUrl = this.eventIngestionUrl;
    final screenDataUrl = this.screenDataUrl;
    final screenSharingUrl = this.screenSharingUrl;
    final screenViewingUrl = this.screenViewingUrl;
    final signalingUrl = this.signalingUrl;
    final turnControlUrl = this.turnControlUrl;
    return {
      if (audioFallbackUrl != null) 'AudioFallbackUrl': audioFallbackUrl,
      if (audioHostUrl != null) 'AudioHostUrl': audioHostUrl,
      if (eventIngestionUrl != null) 'EventIngestionUrl': eventIngestionUrl,
      if (screenDataUrl != null) 'ScreenDataUrl': screenDataUrl,
      if (screenSharingUrl != null) 'ScreenSharingUrl': screenSharingUrl,
      if (screenViewingUrl != null) 'ScreenViewingUrl': screenViewingUrl,
      if (signalingUrl != null) 'SignalingUrl': signalingUrl,
      if (turnControlUrl != null) 'TurnControlUrl': turnControlUrl,
    };
  }
}

/// The configuration settings of the features available to a meeting.
///
/// @nodoc
class MeetingFeaturesConfiguration {
  /// The configuration settings for the attendee features available to a meeting.
  final AttendeeFeatures? attendee;

  /// The configuration settings for the audio features available to a meeting.
  final AudioFeatures? audio;

  /// The configuration settings for the content features available to a meeting.
  final ContentFeatures? content;

  /// The configuration settings for the video features available to a meeting.
  final VideoFeatures? video;

  MeetingFeaturesConfiguration({
    this.attendee,
    this.audio,
    this.content,
    this.video,
  });

  factory MeetingFeaturesConfiguration.fromJson(Map<String, dynamic> json) {
    return MeetingFeaturesConfiguration(
      attendee: json['Attendee'] != null
          ? AttendeeFeatures.fromJson(json['Attendee'] as Map<String, dynamic>)
          : null,
      audio: json['Audio'] != null
          ? AudioFeatures.fromJson(json['Audio'] as Map<String, dynamic>)
          : null,
      content: json['Content'] != null
          ? ContentFeatures.fromJson(json['Content'] as Map<String, dynamic>)
          : null,
      video: json['Video'] != null
          ? VideoFeatures.fromJson(json['Video'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final attendee = this.attendee;
    final audio = this.audio;
    final content = this.content;
    final video = this.video;
    return {
      if (attendee != null) 'Attendee': attendee,
      if (audio != null) 'Audio': audio,
      if (content != null) 'Content': content,
      if (video != null) 'Video': video,
    };
  }
}

/// An optional category of meeting features that contains audio-specific
/// configurations, such as operating parameters for Amazon Voice Focus.
///
/// @nodoc
class AudioFeatures {
  /// Makes echo reduction available to clients who connect to the meeting.
  final MeetingFeatureStatus? echoReduction;

  AudioFeatures({
    this.echoReduction,
  });

  factory AudioFeatures.fromJson(Map<String, dynamic> json) {
    return AudioFeatures(
      echoReduction: (json['EchoReduction'] as String?)
          ?.let(MeetingFeatureStatus.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final echoReduction = this.echoReduction;
    return {
      if (echoReduction != null) 'EchoReduction': echoReduction.value,
    };
  }
}

/// The video features set for the meeting. Applies to all attendees.
/// <note>
/// If you specify <code>MeetingFeatures:Video:MaxResolution:None</code> when
/// you create a meeting, all API requests that include
/// <code>SendReceive</code>, <code>Send</code>, or <code>Receive</code> for
/// <code>AttendeeCapabilities:Video</code> will be rejected with
/// <code>ValidationError 400</code>.
/// </note>
///
/// @nodoc
class VideoFeatures {
  /// The maximum video resolution for the meeting. Applies to all attendees.
  /// <note>
  /// Defaults to <code>HD</code>. To use <code>FHD</code>, you must also provide
  /// a <code>MeetingFeatures:Attendee:MaxCount</code> value and override the
  /// default size limit of 250 attendees.
  /// </note>
  final VideoResolution? maxResolution;

  VideoFeatures({
    this.maxResolution,
  });

  factory VideoFeatures.fromJson(Map<String, dynamic> json) {
    return VideoFeatures(
      maxResolution:
          (json['MaxResolution'] as String?)?.let(VideoResolution.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final maxResolution = this.maxResolution;
    return {
      if (maxResolution != null) 'MaxResolution': maxResolution.value,
    };
  }
}

/// Lists the content (screen share) features for the meeting. Applies to all
/// attendees.
/// <note>
/// If you specify <code>MeetingFeatures:Content:MaxResolution:None</code> when
/// you create a meeting, all API requests that include
/// <code>SendReceive</code>, <code>Send</code>, or <code>Receive</code> for
/// <code>AttendeeCapabilities:Content</code> will be rejected with
/// <code>ValidationError 400</code>.
/// </note>
///
/// @nodoc
class ContentFeatures {
  /// The maximum resolution for the meeting content.
  /// <note>
  /// Defaults to <code>FHD</code>. To use <code>UHD</code>, you must also provide
  /// a <code>MeetingFeatures:Attendee:MaxCount</code> value and override the
  /// default size limit of 250 attendees.
  /// </note>
  final ContentResolution? maxResolution;

  ContentFeatures({
    this.maxResolution,
  });

  factory ContentFeatures.fromJson(Map<String, dynamic> json) {
    return ContentFeatures(
      maxResolution:
          (json['MaxResolution'] as String?)?.let(ContentResolution.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final maxResolution = this.maxResolution;
    return {
      if (maxResolution != null) 'MaxResolution': maxResolution.value,
    };
  }
}

/// Lists the maximum number of attendees allowed into the meeting.
/// <note>
/// If you specify <code>FHD</code> for
/// <code>MeetingFeatures:Video:MaxResolution</code>, or if you specify
/// <code>UHD</code> for <code>MeetingFeatures:Content:MaxResolution</code>, the
/// maximum number of attendees changes from the default of <code>250</code> to
/// <code>25</code>.
/// </note>
///
/// @nodoc
class AttendeeFeatures {
  /// The maximum number of attendees allowed into the meeting.
  final int? maxCount;

  AttendeeFeatures({
    this.maxCount,
  });

  factory AttendeeFeatures.fromJson(Map<String, dynamic> json) {
    return AttendeeFeatures(
      maxCount: json['MaxCount'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final maxCount = this.maxCount;
    return {
      if (maxCount != null) 'MaxCount': maxCount,
    };
  }
}

/// @nodoc
class ContentResolution {
  static const none = ContentResolution._('None');
  static const fhd = ContentResolution._('FHD');
  static const uhd = ContentResolution._('UHD');

  final String value;

  const ContentResolution._(this.value);

  static const values = [none, fhd, uhd];

  static ContentResolution fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ContentResolution._(value));

  @override
  bool operator ==(other) => other is ContentResolution && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class VideoResolution {
  static const none = VideoResolution._('None');
  static const hd = VideoResolution._('HD');
  static const fhd = VideoResolution._('FHD');

  final String value;

  const VideoResolution._(this.value);

  static const values = [none, hd, fhd];

  static VideoResolution fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => VideoResolution._(value));

  @override
  bool operator ==(other) => other is VideoResolution && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class MeetingFeatureStatus {
  static const available = MeetingFeatureStatus._('AVAILABLE');
  static const unavailable = MeetingFeatureStatus._('UNAVAILABLE');

  final String value;

  const MeetingFeatureStatus._(this.value);

  static const values = [available, unavailable];

  static MeetingFeatureStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => MeetingFeatureStatus._(value));

  @override
  bool operator ==(other) =>
      other is MeetingFeatureStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The list of errors returned when errors are encountered during the
/// BatchCreateAttendee and CreateAttendee actions. This includes external user
/// IDs, error codes, and error messages.
///
/// @nodoc
class CreateAttendeeError {
  /// The error code.
  final String? errorCode;

  /// The error message.
  final String? errorMessage;

  /// The Amazon Chime SDK external user ID. An idempotency token. Links the
  /// attendee to an identity managed by a builder application.
  ///
  /// Pattern: <code>\[-_&@+=,(){}\\[\\]\/«».:|'"#a-zA-Z0-9À-ÿ\s\]*</code>
  ///
  /// Values that begin with <code>aws:</code> are reserved. You can't configure a
  /// value that uses this prefix. Case insensitive.
  final String? externalUserId;

  CreateAttendeeError({
    this.errorCode,
    this.errorMessage,
    this.externalUserId,
  });

  factory CreateAttendeeError.fromJson(Map<String, dynamic> json) {
    return CreateAttendeeError(
      errorCode: json['ErrorCode'] as String?,
      errorMessage: json['ErrorMessage'] as String?,
      externalUserId: json['ExternalUserId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    final externalUserId = this.externalUserId;
    return {
      if (errorCode != null) 'ErrorCode': errorCode,
      if (errorMessage != null) 'ErrorMessage': errorMessage,
      if (externalUserId != null) 'ExternalUserId': externalUserId,
    };
  }
}

/// The configuration for resource targets to receive notifications when meeting
/// and attendee events occur.
///
/// @nodoc
class NotificationsConfiguration {
  /// The ARN of the Amazon Web Services Lambda function in the notifications
  /// configuration.
  final String? lambdaFunctionArn;

  /// The ARN of the SNS topic.
  final String? snsTopicArn;

  /// The ARN of the SQS queue.
  final String? sqsQueueArn;

  NotificationsConfiguration({
    this.lambdaFunctionArn,
    this.snsTopicArn,
    this.sqsQueueArn,
  });

  Map<String, dynamic> toJson() {
    final lambdaFunctionArn = this.lambdaFunctionArn;
    final snsTopicArn = this.snsTopicArn;
    final sqsQueueArn = this.sqsQueueArn;
    return {
      if (lambdaFunctionArn != null) 'LambdaFunctionArn': lambdaFunctionArn,
      if (snsTopicArn != null) 'SnsTopicArn': snsTopicArn,
      if (sqsQueueArn != null) 'SqsQueueArn': sqsQueueArn,
    };
  }
}

/// @nodoc
class MediaPlacementNetworkType {
  static const ipv4Only = MediaPlacementNetworkType._('Ipv4Only');
  static const dualStack = MediaPlacementNetworkType._('DualStack');

  final String value;

  const MediaPlacementNetworkType._(this.value);

  static const values = [ipv4Only, dualStack];

  static MediaPlacementNetworkType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => MediaPlacementNetworkType._(value));

  @override
  bool operator ==(other) =>
      other is MediaPlacementNetworkType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The Amazon Chime SDK attendee fields to create, used with the
/// BatchCreateAttendee action.
///
/// @nodoc
class CreateAttendeeRequestItem {
  /// The Amazon Chime SDK external user ID. An idempotency token. Links the
  /// attendee to an identity managed by a builder application.
  ///
  /// Pattern: <code>\[-_&@+=,(){}\\[\\]\/«».:|'"#a-zA-Z0-9À-ÿ\s\]*</code>
  ///
  /// Values that begin with <code>aws:</code> are reserved. You can't configure a
  /// value that uses this prefix. Case insensitive.
  final String externalUserId;

  /// A list of one or more capabilities.
  final AttendeeCapabilities? capabilities;

  CreateAttendeeRequestItem({
    required this.externalUserId,
    this.capabilities,
  });

  Map<String, dynamic> toJson() {
    final externalUserId = this.externalUserId;
    final capabilities = this.capabilities;
    return {
      'ExternalUserId': externalUserId,
      if (capabilities != null) 'Capabilities': capabilities,
    };
  }
}

/// A structure that contains one or more attendee IDs.
///
/// @nodoc
class AttendeeIdItem {
  /// A list of one or more attendee IDs.
  final String attendeeId;

  AttendeeIdItem({
    required this.attendeeId,
  });

  Map<String, dynamic> toJson() {
    final attendeeId = this.attendeeId;
    return {
      'AttendeeId': attendeeId,
    };
  }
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
class ForbiddenException extends _s.GenericAwsException {
  ForbiddenException({String? type, String? message})
      : super(type: type, code: 'ForbiddenException', message: message);
}

/// @nodoc
class LimitExceededException extends _s.GenericAwsException {
  LimitExceededException({String? type, String? message})
      : super(type: type, code: 'LimitExceededException', message: message);
}

/// @nodoc
class NotFoundException extends _s.GenericAwsException {
  NotFoundException({String? type, String? message})
      : super(type: type, code: 'NotFoundException', message: message);
}

/// @nodoc
class ResourceNotFoundException extends _s.GenericAwsException {
  ResourceNotFoundException({String? type, String? message})
      : super(type: type, code: 'ResourceNotFoundException', message: message);
}

/// @nodoc
class ServiceFailureException extends _s.GenericAwsException {
  ServiceFailureException({String? type, String? message})
      : super(type: type, code: 'ServiceFailureException', message: message);
}

/// @nodoc
class ServiceUnavailableException extends _s.GenericAwsException {
  ServiceUnavailableException({String? type, String? message})
      : super(
            type: type, code: 'ServiceUnavailableException', message: message);
}

/// @nodoc
class ThrottlingException extends _s.GenericAwsException {
  ThrottlingException({String? type, String? message})
      : super(type: type, code: 'ThrottlingException', message: message);
}

/// @nodoc
class TooManyTagsException extends _s.GenericAwsException {
  TooManyTagsException({String? type, String? message})
      : super(type: type, code: 'TooManyTagsException', message: message);
}

/// @nodoc
class UnauthorizedException extends _s.GenericAwsException {
  UnauthorizedException({String? type, String? message})
      : super(type: type, code: 'UnauthorizedException', message: message);
}

/// @nodoc
class UnprocessableEntityException extends _s.GenericAwsException {
  UnprocessableEntityException({String? type, String? message})
      : super(
            type: type, code: 'UnprocessableEntityException', message: message);
}

final _exceptionFns = <String, _s.AwsExceptionFn>{
  'BadRequestException': (type, message) =>
      BadRequestException(type: type, message: message),
  'ConflictException': (type, message) =>
      ConflictException(type: type, message: message),
  'ForbiddenException': (type, message) =>
      ForbiddenException(type: type, message: message),
  'LimitExceededException': (type, message) =>
      LimitExceededException(type: type, message: message),
  'NotFoundException': (type, message) =>
      NotFoundException(type: type, message: message),
  'ResourceNotFoundException': (type, message) =>
      ResourceNotFoundException(type: type, message: message),
  'ServiceFailureException': (type, message) =>
      ServiceFailureException(type: type, message: message),
  'ServiceUnavailableException': (type, message) =>
      ServiceUnavailableException(type: type, message: message),
  'ThrottlingException': (type, message) =>
      ThrottlingException(type: type, message: message),
  'TooManyTagsException': (type, message) =>
      TooManyTagsException(type: type, message: message),
  'UnauthorizedException': (type, message) =>
      UnauthorizedException(type: type, message: message),
  'UnprocessableEntityException': (type, message) =>
      UnprocessableEntityException(type: type, message: message),
};
