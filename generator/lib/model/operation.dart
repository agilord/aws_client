import 'package:json_annotation/json_annotation.dart';

import 'api.dart';
import 'descriptor.dart';
import 'shape.dart';

part 'operation.g.dart';

@JsonSerializable(createToJson: false)
class Operation {
  @JsonKey(includeFromJson: false, includeToJson: false)
  late Api api;
  final String name;
  final Http http;
  @JsonKey(defaultValue: '')
  final String authtype;
  final Descriptor? input;
  final Descriptor? output;
  final List<Descriptor>? errors;
  final String? documentation;
  final String? documentationUrl;
  @JsonKey(defaultValue: false)
  final bool idempotent;
  @JsonKey(defaultValue: false)
  final bool deprecated;
  final String? deprecatedMessage;
  final EndPoint? endpoint;
  final String? alias;
  final Map<String, dynamic>? endpointdiscovery;
  @JsonKey(defaultValue: false)
  final bool endpointoperation;
  final bool? internal;
  final bool? internalonly;
  @JsonKey(defaultValue: false)
  final bool httpChecksumRequired;
  final String? methodNameOverride;

  @JsonKey(includeFromJson: false, includeToJson: false)
  final Map<String, Object?>? staticContextParams;

  Operation({
    required this.name,
    required this.http,
    this.authtype = '',
    this.input,
    this.output,
    this.errors,
    this.documentation,
    this.documentationUrl,
    this.idempotent = false,
    this.deprecated = false,
    this.deprecatedMessage,
    this.endpoint,
    this.alias,
    this.endpointdiscovery,
    this.endpointoperation = false,
    this.internal,
    this.internalonly,
    this.httpChecksumRequired = false,
    this.methodNameOverride,
    this.staticContextParams,
  });

  factory Operation.fromJson(Map<String, dynamic> json) =>
      _$OperationFromJson(json);

  void initReferences() {
    input?.api = api;
    output?.api = api;
    errors?.forEach((e) => e.api = api);
  }

  String get methodName {
    final name = methodNameOverride ?? this.name;
    return name.substring(0, 1).toLowerCase() + name.substring(1);
  }

  bool get hasReturnType => returnType != 'void';

  Member? get _streamingInputPayload {
    final payload = input?.payloadMember;
    return payload != null && payload.isStreamingBlob ? payload : null;
  }

  /// Whether the input's streaming payload may be signed `UNSIGNED-PAYLOAD`
  /// and sent as it is read: S3 takes that on every operation, other
  /// services on those modeled `v4-unsigned-body`.
  bool get takesUnsignedPayload {
    if (_streamingInputPayload == null) return false;
    final signingName = api.metadata.signingName ?? api.metadata.endpointPrefix;
    return authtype == 'v4-unsigned-body' || signingName == 's3';
  }

  /// Whether the input's streaming payload must be sent with its length: its
  /// shape requires one, or its input had a `Content-Length` member.
  @JsonKey(includeFromJson: false, includeToJson: false)
  bool payloadRequiresLength = false;

  /// A streaming payload carries its own length (`AwsRequestBody`): the input's
  /// `Content-Length` member would say it twice, so it is dropped.
  void takeLengthFromBody() {
    final payload = _streamingInputPayload;
    if (payload == null) return;
    final shape = input!.shapeClass!;
    final lengths = shape.members
        .where((m) =>
            m.isHeader &&
            (m.locationName ?? m.name).toLowerCase() == 'content-length')
        .toList();
    payloadRequiresLength =
        payload.shapeClass!.requiresLength || lengths.isNotEmpty;
    lengths.forEach(shape.removeMember);
  }

  String get returnType {
    var returnType = output?.shape ?? 'void';
    final returnShape = api.shapes[returnType];
    if (returnShape != null &&
        returnShape.type == 'structure' &&
        returnShape.hasEmptyMembers) {
      returnType = 'void';
    }
    return returnType;
  }

  String? get parameterType => input?.shape;
}

@JsonSerializable(createToJson: false, disallowUnrecognizedKeys: true)
class EndPoint {
  final String hostPrefix;

  EndPoint(this.hostPrefix);

  factory EndPoint.fromJson(Map<String, dynamic> json) =>
      _$EndPointFromJson(json);
}

@JsonSerializable(createToJson: false, disallowUnrecognizedKeys: true)
class Http {
  @JsonKey(defaultValue: 'POST')
  final String method;
  @JsonKey(defaultValue: '/')
  final String requestUri;
  final int? responseCode;

  const Http({
    this.method = 'POST',
    this.requestUri = '/',
    this.responseCode,
  });

  factory Http.fromJson(Map<String, dynamic> json) => _$HttpFromJson(json);

  bool get bodyForbidden => method == 'GET' || method == 'HEAD';
}
