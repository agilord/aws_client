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

import 'v2017_01_11.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// This reference provides descriptions of the AWS Marketplace Entitlement
/// Service API.
class MarketplaceEntitlement {
  final _s.JsonProtocol _protocol;
  factory MarketplaceEntitlement({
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
      endpointPrefix: 'entitlement.marketplace',
      signingName: 'aws-marketplace',
    );
    return MarketplaceEntitlement._(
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
  MarketplaceEntitlement._({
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

  /// GetEntitlements retrieves entitlement values for a given product. The
  /// results can be filtered based on customer identifier, AWS account ID,
  /// license ARN, or product dimensions.
  ///
  /// May throw [InternalServiceErrorException].
  /// May throw [InvalidParameterException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [productCode] :
  /// Product code is used to uniquely identify a product in AWS Marketplace.
  /// The product code will be provided by AWS Marketplace when the product
  /// listing is created.
  ///
  /// Parameter [filter] :
  /// Filter is used to return entitlements for a specific customer or for a
  /// specific dimension. Filters are described as keys mapped to a lists of
  /// values. Filtered requests are <i>unioned</i> for each value in the value
  /// list, and then <i>intersected</i> for each filter key.
  ///
  /// <code>CustomerIdentifier</code> and <code>CustomerAWSAccountId</code> are
  /// mutually exclusive parameters. You must use one or the other, but not both
  /// in the same request.
  /// <note>
  /// If you're migrating an existing integration, use <a
  /// href="https://docs.aws.amazon.com/marketplace/latest/userguide/data-feed-account.html">Account
  /// Feeds</a> to map <code>CustomerIdentifier</code> to
  /// <code>CustomerAWSAccountId</code>, and <a
  /// href="https://docs.aws.amazon.com/marketplace/latest/userguide/data-feed-agreements.html">Agreements
  /// Feeds</a> to map <code>CustomerAWSAccountId</code> and
  /// <code>LicenseArn</code>.
  /// </note>
  ///
  /// Parameter [maxResults] :
  /// The maximum number of items to retrieve from the GetEntitlements
  /// operation. For pagination, use the NextToken field in subsequent calls to
  /// GetEntitlements.
  ///
  /// Parameter [nextToken] :
  /// For paginated calls to GetEntitlements, pass the NextToken from the
  /// previous GetEntitlementsResult.
  Future<GetEntitlementsResult> getEntitlements({
    required String productCode,
    Map<GetEntitlementFilterName, List<String>>? filter,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      25,
    );
    final headers = <String, String>{
      'Content-Type': 'application/x-amz-json-1.1',
      'X-Amz-Target': 'AWSMPEntitlementService.GetEntitlements'
    };
    final jsonResponse = await _protocol.send(
      method: 'POST',
      requestUri: '/',
      exceptionFnMap: _exceptionFns,
      // TODO queryParams
      headers: headers,
      payload: {
        'ProductCode': productCode,
        if (filter != null)
          'Filter': filter.map((k, e) => MapEntry(k.value, e)),
        if (maxResults != null) 'MaxResults': maxResults,
        if (nextToken != null) 'NextToken': nextToken,
      },
    );

    return GetEntitlementsResult.fromJson(jsonResponse.body);
  }
}

/// The GetEntitlementsRequest contains results from the GetEntitlements
/// operation.
///
/// @nodoc
class GetEntitlementsResult {
  /// The set of entitlements found through the GetEntitlements operation. If the
  /// result contains an empty set of entitlements, NextToken might still be
  /// present and should be used.
  final List<Entitlement>? entitlements;

  /// For paginated results, use NextToken in subsequent calls to GetEntitlements.
  /// If the result contains an empty set of entitlements, NextToken might still
  /// be present and should be used.
  final String? nextToken;

  GetEntitlementsResult({
    this.entitlements,
    this.nextToken,
  });

  factory GetEntitlementsResult.fromJson(Map<String, dynamic> json) {
    return GetEntitlementsResult(
      entitlements: (json['Entitlements'] as List?)
          ?.nonNulls
          .map((e) => Entitlement.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['NextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final entitlements = this.entitlements;
    final nextToken = this.nextToken;
    return {
      if (entitlements != null) 'Entitlements': entitlements,
      if (nextToken != null) 'NextToken': nextToken,
    };
  }
}

/// An entitlement represents capacity in a product owned by the customer. For
/// example, a customer might own some number of users or seats in an SaaS
/// application or some amount of data capacity in a multi-tenant database.
///
/// @nodoc
class Entitlement {
  /// The <code>CustomerAWSAccountId</code> parameter specifies the AWS account ID
  /// of the buyer.
  final String? customerAWSAccountId;

  /// The customer identifier is a handle to each unique customer in an
  /// application. Customer identifiers are obtained through the ResolveCustomer
  /// operation in AWS Marketplace Metering Service.
  final String? customerIdentifier;

  /// The dimension for which the given entitlement applies. Dimensions represent
  /// categories of capacity in a product and are specified when the product is
  /// listed in AWS Marketplace.
  final String? dimension;

  /// The expiration date represents the minimum date through which this
  /// entitlement is expected to remain valid. For contractual products listed on
  /// AWS Marketplace, the expiration date is the date at which the customer will
  /// renew or cancel their contract. Customers who are opting to renew their
  /// contract will still have entitlements with an expiration date.
  final DateTime? expirationDate;

  /// The <code>LicenseArn</code> is a unique identifier for a specific granted
  /// license. These are used for software purchased through AWS Marketplace.
  final String? licenseArn;

  /// The product code for which the given entitlement applies. Product codes are
  /// provided by AWS Marketplace when the product listing is created.
  final String? productCode;

  /// The EntitlementValue represents the amount of capacity that the customer is
  /// entitled to for the product.
  final EntitlementValue? value;

  Entitlement({
    this.customerAWSAccountId,
    this.customerIdentifier,
    this.dimension,
    this.expirationDate,
    this.licenseArn,
    this.productCode,
    this.value,
  });

  factory Entitlement.fromJson(Map<String, dynamic> json) {
    return Entitlement(
      customerAWSAccountId: json['CustomerAWSAccountId'] as String?,
      customerIdentifier: json['CustomerIdentifier'] as String?,
      dimension: json['Dimension'] as String?,
      expirationDate: timeStampFromJson(json['ExpirationDate']),
      licenseArn: json['LicenseArn'] as String?,
      productCode: json['ProductCode'] as String?,
      value: json['Value'] != null
          ? EntitlementValue.fromJson(json['Value'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final customerAWSAccountId = this.customerAWSAccountId;
    final customerIdentifier = this.customerIdentifier;
    final dimension = this.dimension;
    final expirationDate = this.expirationDate;
    final licenseArn = this.licenseArn;
    final productCode = this.productCode;
    final value = this.value;
    return {
      if (customerAWSAccountId != null)
        'CustomerAWSAccountId': customerAWSAccountId,
      if (customerIdentifier != null) 'CustomerIdentifier': customerIdentifier,
      if (dimension != null) 'Dimension': dimension,
      if (expirationDate != null)
        'ExpirationDate': unixTimestampToJson(expirationDate),
      if (licenseArn != null) 'LicenseArn': licenseArn,
      if (productCode != null) 'ProductCode': productCode,
      if (value != null) 'Value': value,
    };
  }
}

/// The EntitlementValue represents the amount of capacity that the customer is
/// entitled to for the product.
///
/// @nodoc
class EntitlementValue {
  /// The BooleanValue field will be populated with a boolean value when the
  /// entitlement is a boolean type. Otherwise, the field will not be set.
  final bool? booleanValue;

  /// The DoubleValue field will be populated with a double value when the
  /// entitlement is a double type. Otherwise, the field will not be set.
  final double? doubleValue;

  /// The IntegerValue field will be populated with an integer value when the
  /// entitlement is an integer type. Otherwise, the field will not be set.
  final int? integerValue;

  /// The StringValue field will be populated with a string value when the
  /// entitlement is a string type. Otherwise, the field will not be set.
  final String? stringValue;

  EntitlementValue({
    this.booleanValue,
    this.doubleValue,
    this.integerValue,
    this.stringValue,
  });

  factory EntitlementValue.fromJson(Map<String, dynamic> json) {
    return EntitlementValue(
      booleanValue: json['BooleanValue'] as bool?,
      doubleValue: _s.parseJsonDouble(json['DoubleValue']),
      integerValue: json['IntegerValue'] as int?,
      stringValue: json['StringValue'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final booleanValue = this.booleanValue;
    final doubleValue = this.doubleValue;
    final integerValue = this.integerValue;
    final stringValue = this.stringValue;
    return {
      if (booleanValue != null) 'BooleanValue': booleanValue,
      if (doubleValue != null) 'DoubleValue': _s.encodeJsonDouble(doubleValue),
      if (integerValue != null) 'IntegerValue': integerValue,
      if (stringValue != null) 'StringValue': stringValue,
    };
  }
}

/// @nodoc
class GetEntitlementFilterName {
  static const customerIdentifier =
      GetEntitlementFilterName._('CUSTOMER_IDENTIFIER');
  static const dimension = GetEntitlementFilterName._('DIMENSION');
  static const customerAwsAccountId =
      GetEntitlementFilterName._('CUSTOMER_AWS_ACCOUNT_ID');
  static const licenseArn = GetEntitlementFilterName._('LICENSE_ARN');

  final String value;

  const GetEntitlementFilterName._(this.value);

  static const values = [
    customerIdentifier,
    dimension,
    customerAwsAccountId,
    licenseArn
  ];

  static GetEntitlementFilterName fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => GetEntitlementFilterName._(value));

  @override
  bool operator ==(other) =>
      other is GetEntitlementFilterName && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class InternalServiceErrorException extends _s.GenericAwsException {
  InternalServiceErrorException({String? type, String? message})
      : super(
            type: type,
            code: 'InternalServiceErrorException',
            message: message);
}

/// @nodoc
class InvalidParameterException extends _s.GenericAwsException {
  InvalidParameterException({String? type, String? message})
      : super(type: type, code: 'InvalidParameterException', message: message);
}

/// @nodoc
class ThrottlingException extends _s.GenericAwsException {
  ThrottlingException({String? type, String? message})
      : super(type: type, code: 'ThrottlingException', message: message);
}

final _exceptionFns = <String, _s.AwsExceptionFn>{
  'InternalServiceErrorException': (type, message) =>
      InternalServiceErrorException(type: type, message: message),
  'InvalidParameterException': (type, message) =>
      InvalidParameterException(type: type, message: message),
  'ThrottlingException': (type, message) =>
      ThrottlingException(type: type, message: message),
};
