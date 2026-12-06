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

import 'package:aws_client/src/shared/shared.dart' as _s;
import 'package:aws_client/src/shared/shared.dart'
    show
        rfc822ToJson,
        iso8601ToJson,
        unixTimestampToJson,
        nonNullableTimeStampFromJson,
        timeStampFromJson;

export 'package:aws_client/src/shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// Enum output
class EnumOutput {
  final _s.JsonProtocol _protocol;
  factory EnumOutput({
    required String region,
    _s.AwsClientCredentials? credentials,
    _s.AwsClientCredentialsProvider? credentialsProvider,
    _s.Client? client,
    String? endpointUrl,
    _s.RetryOptions? retryOptions,
  }) {
    final service = _s.ServiceMetadata(
      endpointPrefix: 'EnumOutput',
    );
    return EnumOutput._(
      protocol: _s.JsonProtocol(
        client: client,
        endpointBuilder: () => _s.Endpoint.forProtocol(
            service: service, region: region, endpointUrl: endpointUrl),
        credentials: credentials,
        credentialsProvider: credentialsProvider,
        retryOptions: retryOptions,
      ),
    );
  }
  EnumOutput._({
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

  Future<OutputShape> operationName0() async {
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.0',
      'X-Amz-Target': 'EnumOutput.OperationName'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
    );

    return OutputShape.fromJson(jsonResponse.body);
  }
}

/// @nodoc
class OutputShape {
  final JSONEnumType? fooEnum;
  final List<JSONEnumType>? listEnums;

  OutputShape({
    this.fooEnum,
    this.listEnums,
  });

  factory OutputShape.fromJson(Map<String, dynamic> json) {
    return OutputShape(
      fooEnum: (json['FooEnum'] as String?)?.let(JSONEnumType.fromString),
      listEnums: (json['ListEnums'] as List?)
          ?.nonNulls
          .map((e) => JSONEnumType.fromString((e as String)))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final fooEnum = this.fooEnum;
    final listEnums = this.listEnums;
    return {
      if (fooEnum != null) 'FooEnum': fooEnum.value,
      if (listEnums != null)
        'ListEnums': listEnums.map((e) => e.value).toList(),
    };
  }
}

/// @nodoc
class JSONEnumType {
  static const foo = JSONEnumType._('foo');
  static const bar = JSONEnumType._('bar');

  final String value;

  const JSONEnumType._(this.value);

  static const values = [foo, bar];

  static JSONEnumType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => JSONEnumType._(value));

  @override
  bool operator ==(other) => other is JSONEnumType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

final _exceptionFns = <String, _s.AwsExceptionFn>{};
