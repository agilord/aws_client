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

import 'v2018_08_01.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// Amazon RDS provides an HTTP endpoint to run SQL statements on an Amazon
/// Aurora DB cluster. To run these statements, you use the RDS Data API (Data
/// API).
class RdsData {
  final _s.RestJsonProtocol _protocol;
  factory RdsData({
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
      endpointPrefix: 'rds-data',
    );
    return RdsData._(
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
  RdsData._({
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

  /// Runs a batch SQL statement over an array of data.
  ///
  /// You can run bulk update and insert operations for multiple records using a
  /// DML statement with different parameter sets. Bulk operations can provide a
  /// significant performance improvement over individual insert and update
  /// operations.
  /// <note>
  /// If a call isn't part of a transaction because it doesn't include the
  /// <code>transactionID</code> parameter, changes that result from the call
  /// are committed automatically.
  ///
  /// There isn't a fixed upper limit on the number of parameter sets. However,
  /// the maximum size of the HTTP request submitted through the Data API is 4
  /// MiB. If the request exceeds this limit, the Data API returns an error and
  /// doesn't process the request. This 4-MiB limit includes the size of the
  /// HTTP headers and the JSON notation in the request. Thus, the number of
  /// parameter sets that you can include depends on a combination of factors,
  /// such as the size of the SQL statement and the size of each parameter set.
  ///
  /// The response size limit is 1 MiB. If the call returns more than 1 MiB of
  /// response data, the call is terminated.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BadRequestException].
  /// May throw [DatabaseErrorException].
  /// May throw [DatabaseNotFoundException].
  /// May throw [DatabaseResumingException].
  /// May throw [DatabaseUnavailableException].
  /// May throw [ForbiddenException].
  /// May throw [HttpEndpointNotEnabledException].
  /// May throw [InternalServerErrorException].
  /// May throw [InvalidResourceStateException].
  /// May throw [InvalidSecretException].
  /// May throw [SecretsErrorException].
  /// May throw [ServiceUnavailableError].
  /// May throw [StatementTimeoutException].
  /// May throw [TransactionNotFoundException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) of the Aurora Serverless DB cluster.
  ///
  /// Parameter [secretArn] :
  /// The ARN of the secret that enables access to the DB cluster. Enter the
  /// database user name and password for the credentials in the secret.
  ///
  /// For information about creating the secret, see <a
  /// href="https://docs.aws.amazon.com/secretsmanager/latest/userguide/create_database_secret.html">Create
  /// a database secret</a>.
  ///
  /// Parameter [sql] :
  /// The SQL statement to run. Don't include a semicolon (;) at the end of the
  /// SQL statement.
  ///
  /// Parameter [database] :
  /// The name of the database.
  ///
  /// Parameter [parameterSets] :
  /// The parameter set for the batch operation.
  ///
  /// The SQL statement is executed as many times as the number of parameter
  /// sets provided. To execute a SQL statement with no parameters, use one of
  /// the following options:
  ///
  /// <ul>
  /// <li>
  /// Specify one or more empty parameter sets.
  /// </li>
  /// <li>
  /// Use the <code>ExecuteStatement</code> operation instead of the
  /// <code>BatchExecuteStatement</code> operation.
  /// </li>
  /// </ul> <note>
  /// Array parameters are not supported.
  /// </note>
  ///
  /// Parameter [schema] :
  /// The name of the database schema.
  /// <note>
  /// Currently, the <code>schema</code> parameter isn't supported.
  /// </note>
  ///
  /// Parameter [transactionId] :
  /// The identifier of a transaction that was started by using the
  /// <code>BeginTransaction</code> operation. Specify the transaction ID of the
  /// transaction that you want to include the SQL statement in.
  ///
  /// If the SQL statement is not part of a transaction, don't set this
  /// parameter.
  Future<BatchExecuteStatementResponse> batchExecuteStatement({
    required String resourceArn,
    required String secretArn,
    required String sql,
    String? database,
    List<List<SqlParameter>>? parameterSets,
    String? schema,
    String? transactionId,
  }) async {
    final $payload = <String, dynamic>{
      'resourceArn': resourceArn,
      'secretArn': secretArn,
      'sql': sql,
      if (database != null) 'database': database,
      if (parameterSets != null) 'parameterSets': parameterSets,
      if (schema != null) 'schema': schema,
      if (transactionId != null) 'transactionId': transactionId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/BatchExecute',
      exceptionFnMap: _exceptionFns,
    );
    return BatchExecuteStatementResponse.fromJson(response);
  }

  /// Starts a SQL transaction.
  /// <note>
  /// A transaction can run for a maximum of 24 hours. A transaction is
  /// terminated and rolled back automatically after 24 hours.
  ///
  /// A transaction times out if no calls use its transaction ID in three
  /// minutes. If a transaction times out before it's committed, it's rolled
  /// back automatically.
  ///
  /// For Aurora MySQL, DDL statements inside a transaction cause an implicit
  /// commit. We recommend that you run each MySQL DDL statement in a separate
  /// <code>ExecuteStatement</code> call with <code>continueAfterTimeout</code>
  /// enabled.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BadRequestException].
  /// May throw [DatabaseErrorException].
  /// May throw [DatabaseNotFoundException].
  /// May throw [DatabaseResumingException].
  /// May throw [DatabaseUnavailableException].
  /// May throw [ForbiddenException].
  /// May throw [HttpEndpointNotEnabledException].
  /// May throw [InternalServerErrorException].
  /// May throw [InvalidResourceStateException].
  /// May throw [InvalidSecretException].
  /// May throw [SecretsErrorException].
  /// May throw [ServiceUnavailableError].
  /// May throw [StatementTimeoutException].
  /// May throw [TransactionNotFoundException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) of the Aurora Serverless DB cluster.
  ///
  /// Parameter [secretArn] :
  /// The name or ARN of the secret that enables access to the DB cluster.
  ///
  /// Parameter [database] :
  /// The name of the database.
  ///
  /// Parameter [schema] :
  /// The name of the database schema.
  Future<BeginTransactionResponse> beginTransaction({
    required String resourceArn,
    required String secretArn,
    String? database,
    String? schema,
  }) async {
    final $payload = <String, dynamic>{
      'resourceArn': resourceArn,
      'secretArn': secretArn,
      if (database != null) 'database': database,
      if (schema != null) 'schema': schema,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/BeginTransaction',
      exceptionFnMap: _exceptionFns,
    );
    return BeginTransactionResponse.fromJson(response);
  }

  /// Ends a SQL transaction started with the <code>BeginTransaction</code>
  /// operation and commits the changes.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BadRequestException].
  /// May throw [DatabaseErrorException].
  /// May throw [DatabaseNotFoundException].
  /// May throw [DatabaseUnavailableException].
  /// May throw [ForbiddenException].
  /// May throw [HttpEndpointNotEnabledException].
  /// May throw [InternalServerErrorException].
  /// May throw [InvalidResourceStateException].
  /// May throw [InvalidSecretException].
  /// May throw [NotFoundException].
  /// May throw [SecretsErrorException].
  /// May throw [ServiceUnavailableError].
  /// May throw [StatementTimeoutException].
  /// May throw [TransactionNotFoundException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) of the Aurora Serverless DB cluster.
  ///
  /// Parameter [secretArn] :
  /// The name or ARN of the secret that enables access to the DB cluster.
  ///
  /// Parameter [transactionId] :
  /// The identifier of the transaction to end and commit.
  Future<CommitTransactionResponse> commitTransaction({
    required String resourceArn,
    required String secretArn,
    required String transactionId,
  }) async {
    final $payload = <String, dynamic>{
      'resourceArn': resourceArn,
      'secretArn': secretArn,
      'transactionId': transactionId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/CommitTransaction',
      exceptionFnMap: _exceptionFns,
    );
    return CommitTransactionResponse.fromJson(response);
  }

  /// Runs one or more SQL statements.
  /// <note>
  /// This operation is deprecated. Please use the
  /// <code>BatchExecuteStatement</code> or <code>ExecuteStatement</code>
  /// operation.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BadRequestException].
  /// May throw [ForbiddenException].
  /// May throw [InternalServerErrorException].
  /// May throw [ServiceUnavailableError].
  ///
  /// Parameter [awsSecretStoreArn] :
  /// The Amazon Resource Name (ARN) of the secret that enables access to the DB
  /// cluster. Enter the database user name and password for the credentials in
  /// the secret.
  ///
  /// For information about creating the secret, see <a
  /// href="https://docs.aws.amazon.com/secretsmanager/latest/userguide/create_database_secret.html">Create
  /// a database secret</a>.
  ///
  /// Parameter [dbClusterOrInstanceArn] :
  /// The ARN of the Aurora Serverless DB cluster.
  ///
  /// Parameter [sqlStatements] :
  /// One or more SQL statements to run on the DB cluster.
  ///
  /// You can separate SQL statements from each other with a semicolon (;). Any
  /// valid SQL statement is permitted, including data definition, data
  /// manipulation, and commit statements.
  ///
  /// Parameter [database] :
  /// The name of the database.
  ///
  /// Parameter [schema] :
  /// The name of the database schema.
  Future<ExecuteSqlResponse> executeSql({
    required String awsSecretStoreArn,
    required String dbClusterOrInstanceArn,
    required String sqlStatements,
    String? database,
    String? schema,
  }) async {
    final $payload = <String, dynamic>{
      'awsSecretStoreArn': awsSecretStoreArn,
      'dbClusterOrInstanceArn': dbClusterOrInstanceArn,
      'sqlStatements': sqlStatements,
      if (database != null) 'database': database,
      if (schema != null) 'schema': schema,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/ExecuteSql',
      exceptionFnMap: _exceptionFns,
    );
    return ExecuteSqlResponse.fromJson(response);
  }

  /// Runs a SQL statement against a database.
  /// <note>
  /// If a call isn't part of a transaction because it doesn't include the
  /// <code>transactionID</code> parameter, changes that result from the call
  /// are committed automatically.
  ///
  /// If the binary response data from the database is more than 1 MB, the call
  /// is terminated.
  /// </note>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BadRequestException].
  /// May throw [DatabaseErrorException].
  /// May throw [DatabaseNotFoundException].
  /// May throw [DatabaseResumingException].
  /// May throw [DatabaseUnavailableException].
  /// May throw [ForbiddenException].
  /// May throw [HttpEndpointNotEnabledException].
  /// May throw [InternalServerErrorException].
  /// May throw [InvalidResourceStateException].
  /// May throw [InvalidSecretException].
  /// May throw [SecretsErrorException].
  /// May throw [ServiceUnavailableError].
  /// May throw [StatementTimeoutException].
  /// May throw [TransactionNotFoundException].
  /// May throw [UnsupportedResultException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) of the Aurora Serverless DB cluster.
  ///
  /// Parameter [secretArn] :
  /// The ARN of the secret that enables access to the DB cluster. Enter the
  /// database user name and password for the credentials in the secret.
  ///
  /// For information about creating the secret, see <a
  /// href="https://docs.aws.amazon.com/secretsmanager/latest/userguide/create_database_secret.html">Create
  /// a database secret</a>.
  /// <note>
  /// When you use the CLI on Linux to reference a secret created in the RDS
  /// console, the ARN might include special characters like
  /// <code>rds!cluster</code>. If you enclose the ARN in double quotes, the
  /// <code>!</code> character might trigger a shell expansion error, such as
  /// <code>-bash: !cluster: event not found</code>. To avoid this, escape the
  /// exclamation mark (\!) in the ARN or enclose the entire ARN in single
  /// quotes (') instead of double quotes.
  ///
  /// Alternatively, disable shell history expansion by running <code>set
  /// +H</code> before you execute the command.
  /// </note>
  ///
  /// Parameter [sql] :
  /// The SQL statement to run.
  ///
  /// Parameter [continueAfterTimeout] :
  /// A value that indicates whether to continue running the statement after the
  /// call times out. By default, the statement stops running when the call
  /// times out.
  /// <note>
  /// For DDL statements, we recommend continuing to run the statement after the
  /// call times out. When a DDL statement terminates before it is finished
  /// running, it can result in errors and possibly corrupted data structures.
  /// </note>
  ///
  /// Parameter [database] :
  /// The name of the database.
  ///
  /// Parameter [formatRecordsAs] :
  /// A value that indicates whether to format the result set as a single JSON
  /// string. This parameter only applies to <code>SELECT</code> statements and
  /// is ignored for other types of statements. Allowed values are
  /// <code>NONE</code> and <code>JSON</code>. The default value is
  /// <code>NONE</code>. The result is returned in the
  /// <code>formattedRecords</code> field.
  ///
  /// For usage information about the JSON format for result sets, see <a
  /// href="https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/data-api.html">Using
  /// the Data API</a> in the <i>Amazon Aurora User Guide</i>.
  ///
  /// Parameter [includeResultMetadata] :
  /// A value that indicates whether to include metadata in the results.
  ///
  /// Parameter [parameters] :
  /// The parameters for the SQL statement.
  /// <note>
  /// Array parameters are not supported.
  /// </note>
  ///
  /// Parameter [resultSetOptions] :
  /// Options that control how the result set is returned.
  ///
  /// Parameter [schema] :
  /// The name of the database schema.
  /// <note>
  /// Currently, the <code>schema</code> parameter isn't supported.
  /// </note>
  ///
  /// Parameter [transactionId] :
  /// The identifier of a transaction that was started by using the
  /// <code>BeginTransaction</code> operation. Specify the transaction ID of the
  /// transaction that you want to include the SQL statement in.
  ///
  /// If the SQL statement is not part of a transaction, don't set this
  /// parameter.
  Future<ExecuteStatementResponse> executeStatement({
    required String resourceArn,
    required String secretArn,
    required String sql,
    bool? continueAfterTimeout,
    String? database,
    RecordsFormatType? formatRecordsAs,
    bool? includeResultMetadata,
    List<SqlParameter>? parameters,
    ResultSetOptions? resultSetOptions,
    String? schema,
    String? transactionId,
  }) async {
    final $payload = <String, dynamic>{
      'resourceArn': resourceArn,
      'secretArn': secretArn,
      'sql': sql,
      if (continueAfterTimeout != null)
        'continueAfterTimeout': continueAfterTimeout,
      if (database != null) 'database': database,
      if (formatRecordsAs != null) 'formatRecordsAs': formatRecordsAs.value,
      if (includeResultMetadata != null)
        'includeResultMetadata': includeResultMetadata,
      if (parameters != null) 'parameters': parameters,
      if (resultSetOptions != null) 'resultSetOptions': resultSetOptions,
      if (schema != null) 'schema': schema,
      if (transactionId != null) 'transactionId': transactionId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/Execute',
      exceptionFnMap: _exceptionFns,
    );
    return ExecuteStatementResponse.fromJson(response);
  }

  /// Performs a rollback of a transaction. Rolling back a transaction cancels
  /// its changes.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [BadRequestException].
  /// May throw [DatabaseErrorException].
  /// May throw [DatabaseNotFoundException].
  /// May throw [DatabaseUnavailableException].
  /// May throw [ForbiddenException].
  /// May throw [HttpEndpointNotEnabledException].
  /// May throw [InternalServerErrorException].
  /// May throw [InvalidResourceStateException].
  /// May throw [InvalidSecretException].
  /// May throw [NotFoundException].
  /// May throw [SecretsErrorException].
  /// May throw [ServiceUnavailableError].
  /// May throw [StatementTimeoutException].
  /// May throw [TransactionNotFoundException].
  ///
  /// Parameter [resourceArn] :
  /// The Amazon Resource Name (ARN) of the Aurora Serverless DB cluster.
  ///
  /// Parameter [secretArn] :
  /// The name or ARN of the secret that enables access to the DB cluster.
  ///
  /// Parameter [transactionId] :
  /// The identifier of the transaction to roll back.
  Future<RollbackTransactionResponse> rollbackTransaction({
    required String resourceArn,
    required String secretArn,
    required String transactionId,
  }) async {
    final $payload = <String, dynamic>{
      'resourceArn': resourceArn,
      'secretArn': secretArn,
      'transactionId': transactionId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/RollbackTransaction',
      exceptionFnMap: _exceptionFns,
    );
    return RollbackTransactionResponse.fromJson(response);
  }
}

/// The response elements represent the output of a SQL statement over an array
/// of data.
///
/// @nodoc
class BatchExecuteStatementResponse {
  /// The execution results of each batch entry.
  final List<UpdateResult>? updateResults;

  BatchExecuteStatementResponse({
    this.updateResults,
  });

  factory BatchExecuteStatementResponse.fromJson(Map<String, dynamic> json) {
    return BatchExecuteStatementResponse(
      updateResults: (json['updateResults'] as List?)
          ?.nonNulls
          .map((e) => UpdateResult.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final updateResults = this.updateResults;
    return {
      if (updateResults != null) 'updateResults': updateResults,
    };
  }
}

/// The response elements represent the output of a request to start a SQL
/// transaction.
///
/// @nodoc
class BeginTransactionResponse {
  /// The transaction ID of the transaction started by the call.
  final String? transactionId;

  BeginTransactionResponse({
    this.transactionId,
  });

  factory BeginTransactionResponse.fromJson(Map<String, dynamic> json) {
    return BeginTransactionResponse(
      transactionId: json['transactionId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final transactionId = this.transactionId;
    return {
      if (transactionId != null) 'transactionId': transactionId,
    };
  }
}

/// The response elements represent the output of a commit transaction request.
///
/// @nodoc
class CommitTransactionResponse {
  /// The status of the commit operation.
  final String? transactionStatus;

  CommitTransactionResponse({
    this.transactionStatus,
  });

  factory CommitTransactionResponse.fromJson(Map<String, dynamic> json) {
    return CommitTransactionResponse(
      transactionStatus: json['transactionStatus'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final transactionStatus = this.transactionStatus;
    return {
      if (transactionStatus != null) 'transactionStatus': transactionStatus,
    };
  }
}

/// The response elements represent the output of a request to run one or more
/// SQL statements.
///
/// @nodoc
class ExecuteSqlResponse {
  /// The results of the SQL statement or statements.
  final List<SqlStatementResult>? sqlStatementResults;

  ExecuteSqlResponse({
    this.sqlStatementResults,
  });

  factory ExecuteSqlResponse.fromJson(Map<String, dynamic> json) {
    return ExecuteSqlResponse(
      sqlStatementResults: (json['sqlStatementResults'] as List?)
          ?.nonNulls
          .map((e) => SqlStatementResult.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final sqlStatementResults = this.sqlStatementResults;
    return {
      if (sqlStatementResults != null)
        'sqlStatementResults': sqlStatementResults,
    };
  }
}

/// The response elements represent the output of a request to run a SQL
/// statement against a database.
///
/// @nodoc
class ExecuteStatementResponse {
  /// Metadata for the columns included in the results. This field is blank if the
  /// <code>formatRecordsAs</code> parameter is set to <code>JSON</code>.
  final List<ColumnMetadata>? columnMetadata;

  /// A string value that represents the result set of a <code>SELECT</code>
  /// statement in JSON format. This value is only present when the
  /// <code>formatRecordsAs</code> parameter is set to <code>JSON</code>.
  ///
  /// The size limit for this field is currently 10 MB. If the JSON-formatted
  /// string representing the result set requires more than 10 MB, the call
  /// returns an error.
  final String? formattedRecords;

  /// Values for fields generated during a DML request.
  /// <note>
  /// The <code>generatedFields</code> data isn't supported by Aurora PostgreSQL.
  /// To get the values of generated fields, use the <code>RETURNING</code>
  /// clause. For more information, see <a
  /// href="https://www.postgresql.org/docs/10/dml-returning.html">Returning Data
  /// From Modified Rows</a> in the PostgreSQL documentation.
  /// </note>
  final List<Field>? generatedFields;

  /// The number of records updated by the request.
  final int? numberOfRecordsUpdated;

  /// The records returned by the SQL statement. This field is blank if the
  /// <code>formatRecordsAs</code> parameter is set to <code>JSON</code>.
  final List<List<Field>>? records;

  ExecuteStatementResponse({
    this.columnMetadata,
    this.formattedRecords,
    this.generatedFields,
    this.numberOfRecordsUpdated,
    this.records,
  });

  factory ExecuteStatementResponse.fromJson(Map<String, dynamic> json) {
    return ExecuteStatementResponse(
      columnMetadata: (json['columnMetadata'] as List?)
          ?.nonNulls
          .map((e) => ColumnMetadata.fromJson(e as Map<String, dynamic>))
          .toList(),
      formattedRecords: json['formattedRecords'] as String?,
      generatedFields: (json['generatedFields'] as List?)
          ?.nonNulls
          .map((e) => Field.fromJson(e as Map<String, dynamic>))
          .toList(),
      numberOfRecordsUpdated: json['numberOfRecordsUpdated'] as int?,
      records: (json['records'] as List?)
          ?.nonNulls
          .map((e) => (e as List)
              .nonNulls
              .map((e) => Field.fromJson(e as Map<String, dynamic>))
              .toList())
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final columnMetadata = this.columnMetadata;
    final formattedRecords = this.formattedRecords;
    final generatedFields = this.generatedFields;
    final numberOfRecordsUpdated = this.numberOfRecordsUpdated;
    final records = this.records;
    return {
      if (columnMetadata != null) 'columnMetadata': columnMetadata,
      if (formattedRecords != null) 'formattedRecords': formattedRecords,
      if (generatedFields != null) 'generatedFields': generatedFields,
      if (numberOfRecordsUpdated != null)
        'numberOfRecordsUpdated': numberOfRecordsUpdated,
      if (records != null) 'records': records,
    };
  }
}

/// The response elements represent the output of a request to perform a
/// rollback of a transaction.
///
/// @nodoc
class RollbackTransactionResponse {
  /// The status of the rollback operation.
  final String? transactionStatus;

  RollbackTransactionResponse({
    this.transactionStatus,
  });

  factory RollbackTransactionResponse.fromJson(Map<String, dynamic> json) {
    return RollbackTransactionResponse(
      transactionStatus: json['transactionStatus'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final transactionStatus = this.transactionStatus;
    return {
      if (transactionStatus != null) 'transactionStatus': transactionStatus,
    };
  }
}

/// Contains a value.
///
/// @nodoc
class Field {
  /// An array of values.
  final ArrayValue? arrayValue;

  /// A value of BLOB data type.
  final Uint8List? blobValue;

  /// A value of Boolean data type.
  final bool? booleanValue;

  /// A value of double data type.
  final double? doubleValue;

  /// A NULL value.
  final bool? isNull;

  /// A value of long data type.
  final int? longValue;

  /// A value of string data type.
  final String? stringValue;

  Field({
    this.arrayValue,
    this.blobValue,
    this.booleanValue,
    this.doubleValue,
    this.isNull,
    this.longValue,
    this.stringValue,
  });

  factory Field.fromJson(Map<String, dynamic> json) {
    return Field(
      arrayValue: json['arrayValue'] != null
          ? ArrayValue.fromJson(json['arrayValue'] as Map<String, dynamic>)
          : null,
      blobValue: _s.decodeNullableUint8List(json['blobValue'] as String?),
      booleanValue: json['booleanValue'] as bool?,
      doubleValue: _s.parseJsonDouble(json['doubleValue']),
      isNull: json['isNull'] as bool?,
      longValue: json['longValue'] as int?,
      stringValue: json['stringValue'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arrayValue = this.arrayValue;
    final blobValue = this.blobValue;
    final booleanValue = this.booleanValue;
    final doubleValue = this.doubleValue;
    final isNull = this.isNull;
    final longValue = this.longValue;
    final stringValue = this.stringValue;
    return {
      if (arrayValue != null) 'arrayValue': arrayValue,
      if (blobValue != null) 'blobValue': base64Encode(blobValue),
      if (booleanValue != null) 'booleanValue': booleanValue,
      if (doubleValue != null) 'doubleValue': _s.encodeJsonDouble(doubleValue),
      if (isNull != null) 'isNull': isNull,
      if (longValue != null) 'longValue': longValue,
      if (stringValue != null) 'stringValue': stringValue,
    };
  }
}

/// Contains an array.
///
/// @nodoc
class ArrayValue {
  /// An array of arrays. Can contain null values.
  final List<ArrayValue>? arrayValues;

  /// An array of Boolean values. Can contain null values.
  final List<bool>? booleanValues;

  /// An array of floating-point numbers. Can contain null values.
  final List<double>? doubleValues;

  /// An array of integers. Can contain null values.
  final List<int>? longValues;

  /// An array of strings. Can contain null values.
  final List<String>? stringValues;

  ArrayValue({
    this.arrayValues,
    this.booleanValues,
    this.doubleValues,
    this.longValues,
    this.stringValues,
  });

  factory ArrayValue.fromJson(Map<String, dynamic> json) {
    return ArrayValue(
      arrayValues: (json['arrayValues'] as List?)
          ?.nonNulls
          .map((e) => ArrayValue.fromJson(e as Map<String, dynamic>))
          .toList(),
      booleanValues: (json['booleanValues'] as List?)
          ?.nonNulls
          .map((e) => e as bool)
          .toList(),
      doubleValues: (json['doubleValues'] as List?)
          ?.nonNulls
          .map((e) => _s.parseJsonDouble(e)!)
          .toList(),
      longValues:
          (json['longValues'] as List?)?.nonNulls.map((e) => e as int).toList(),
      stringValues: (json['stringValues'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final arrayValues = this.arrayValues;
    final booleanValues = this.booleanValues;
    final doubleValues = this.doubleValues;
    final longValues = this.longValues;
    final stringValues = this.stringValues;
    return {
      if (arrayValues != null) 'arrayValues': arrayValues,
      if (booleanValues != null) 'booleanValues': booleanValues,
      if (doubleValues != null)
        'doubleValues': doubleValues.map(_s.encodeJsonDouble).toList(),
      if (longValues != null) 'longValues': longValues,
      if (stringValues != null) 'stringValues': stringValues,
    };
  }
}

/// Contains the metadata for a column.
///
/// @nodoc
class ColumnMetadata {
  /// The type of the column.
  final int? arrayBaseColumnType;

  /// A value that indicates whether the column increments automatically.
  final bool? isAutoIncrement;

  /// A value that indicates whether the column is case-sensitive.
  final bool? isCaseSensitive;

  /// A value that indicates whether the column contains currency values.
  final bool? isCurrency;

  /// A value that indicates whether an integer column is signed.
  final bool? isSigned;

  /// The label for the column.
  final String? label;

  /// The name of the column.
  final String? name;

  /// A value that indicates whether the column is nullable.
  final int? nullable;

  /// The precision value of a decimal number column.
  final int? precision;

  /// The scale value of a decimal number column.
  final int? scale;

  /// The name of the schema that owns the table that includes the column.
  final String? schemaName;

  /// The name of the table that includes the column.
  final String? tableName;

  /// The type of the column.
  final int? type;

  /// The database-specific data type of the column.
  final String? typeName;

  ColumnMetadata({
    this.arrayBaseColumnType,
    this.isAutoIncrement,
    this.isCaseSensitive,
    this.isCurrency,
    this.isSigned,
    this.label,
    this.name,
    this.nullable,
    this.precision,
    this.scale,
    this.schemaName,
    this.tableName,
    this.type,
    this.typeName,
  });

  factory ColumnMetadata.fromJson(Map<String, dynamic> json) {
    return ColumnMetadata(
      arrayBaseColumnType: json['arrayBaseColumnType'] as int?,
      isAutoIncrement: json['isAutoIncrement'] as bool?,
      isCaseSensitive: json['isCaseSensitive'] as bool?,
      isCurrency: json['isCurrency'] as bool?,
      isSigned: json['isSigned'] as bool?,
      label: json['label'] as String?,
      name: json['name'] as String?,
      nullable: json['nullable'] as int?,
      precision: json['precision'] as int?,
      scale: json['scale'] as int?,
      schemaName: json['schemaName'] as String?,
      tableName: json['tableName'] as String?,
      type: json['type'] as int?,
      typeName: json['typeName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arrayBaseColumnType = this.arrayBaseColumnType;
    final isAutoIncrement = this.isAutoIncrement;
    final isCaseSensitive = this.isCaseSensitive;
    final isCurrency = this.isCurrency;
    final isSigned = this.isSigned;
    final label = this.label;
    final name = this.name;
    final nullable = this.nullable;
    final precision = this.precision;
    final scale = this.scale;
    final schemaName = this.schemaName;
    final tableName = this.tableName;
    final type = this.type;
    final typeName = this.typeName;
    return {
      if (arrayBaseColumnType != null)
        'arrayBaseColumnType': arrayBaseColumnType,
      if (isAutoIncrement != null) 'isAutoIncrement': isAutoIncrement,
      if (isCaseSensitive != null) 'isCaseSensitive': isCaseSensitive,
      if (isCurrency != null) 'isCurrency': isCurrency,
      if (isSigned != null) 'isSigned': isSigned,
      if (label != null) 'label': label,
      if (name != null) 'name': name,
      if (nullable != null) 'nullable': nullable,
      if (precision != null) 'precision': precision,
      if (scale != null) 'scale': scale,
      if (schemaName != null) 'schemaName': schemaName,
      if (tableName != null) 'tableName': tableName,
      if (type != null) 'type': type,
      if (typeName != null) 'typeName': typeName,
    };
  }
}

/// Options that control how the result set is returned.
///
/// @nodoc
class ResultSetOptions {
  /// A value that indicates how a field of <code>DECIMAL</code> type is
  /// represented in the response. The value of <code>STRING</code>, the default,
  /// specifies that it is converted to a String value. The value of
  /// <code>DOUBLE_OR_LONG</code> specifies that it is converted to a Long value
  /// if its scale is 0, or to a Double value otherwise.
  /// <note>
  /// Conversion to Double or Long can result in roundoff errors due to precision
  /// loss. We recommend converting to String, especially when working with
  /// currency values.
  /// </note>
  final DecimalReturnType? decimalReturnType;

  /// A value that indicates how a field of <code>LONG</code> type is represented.
  /// Allowed values are <code>LONG</code> and <code>STRING</code>. The default is
  /// <code>LONG</code>. Specify <code>STRING</code> if the length or precision of
  /// numeric values might cause truncation or rounding errors.
  final LongReturnType? longReturnType;

  ResultSetOptions({
    this.decimalReturnType,
    this.longReturnType,
  });

  Map<String, dynamic> toJson() {
    final decimalReturnType = this.decimalReturnType;
    final longReturnType = this.longReturnType;
    return {
      if (decimalReturnType != null)
        'decimalReturnType': decimalReturnType.value,
      if (longReturnType != null) 'longReturnType': longReturnType.value,
    };
  }
}

/// @nodoc
class RecordsFormatType {
  static const none = RecordsFormatType._('NONE');
  static const json = RecordsFormatType._('JSON');

  final String value;

  const RecordsFormatType._(this.value);

  static const values = [none, json];

  static RecordsFormatType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => RecordsFormatType._(value));

  @override
  bool operator ==(other) => other is RecordsFormatType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class DecimalReturnType {
  static const string = DecimalReturnType._('STRING');
  static const doubleOrLong = DecimalReturnType._('DOUBLE_OR_LONG');

  final String value;

  const DecimalReturnType._(this.value);

  static const values = [string, doubleOrLong];

  static DecimalReturnType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DecimalReturnType._(value));

  @override
  bool operator ==(other) => other is DecimalReturnType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class LongReturnType {
  static const string = LongReturnType._('STRING');
  static const long = LongReturnType._('LONG');

  final String value;

  const LongReturnType._(this.value);

  static const values = [string, long];

  static LongReturnType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => LongReturnType._(value));

  @override
  bool operator ==(other) => other is LongReturnType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A parameter used in a SQL statement.
///
/// @nodoc
class SqlParameter {
  /// The name of the parameter.
  final String? name;

  /// A hint that specifies the correct object type for data type mapping.
  /// Possible values are as follows:
  ///
  /// <ul>
  /// <li>
  /// <code>DATE</code> - The corresponding <code>String</code> parameter value is
  /// sent as an object of <code>DATE</code> type to the database. The accepted
  /// format is <code>YYYY-MM-DD</code>.
  /// </li>
  /// <li>
  /// <code>DECIMAL</code> - The corresponding <code>String</code> parameter value
  /// is sent as an object of <code>DECIMAL</code> type to the database.
  /// </li>
  /// <li>
  /// <code>JSON</code> - The corresponding <code>String</code> parameter value is
  /// sent as an object of <code>JSON</code> type to the database.
  /// </li>
  /// <li>
  /// <code>TIME</code> - The corresponding <code>String</code> parameter value is
  /// sent as an object of <code>TIME</code> type to the database. The accepted
  /// format is <code>HH:MM:SS\[.FFF\]</code>.
  /// </li>
  /// <li>
  /// <code>TIMESTAMP</code> - The corresponding <code>String</code> parameter
  /// value is sent as an object of <code>TIMESTAMP</code> type to the database.
  /// The accepted format is <code>YYYY-MM-DD HH:MM:SS\[.FFF\]</code>.
  /// </li>
  /// <li>
  /// <code>UUID</code> - The corresponding <code>String</code> parameter value is
  /// sent as an object of <code>UUID</code> type to the database.
  /// </li>
  /// </ul>
  final TypeHint? typeHint;

  /// The value of the parameter.
  final Field? value;

  SqlParameter({
    this.name,
    this.typeHint,
    this.value,
  });

  Map<String, dynamic> toJson() {
    final name = this.name;
    final typeHint = this.typeHint;
    final value = this.value;
    return {
      if (name != null) 'name': name,
      if (typeHint != null) 'typeHint': typeHint.value,
      if (value != null) 'value': value,
    };
  }
}

/// @nodoc
class TypeHint {
  static const json = TypeHint._('JSON');
  static const uuid = TypeHint._('UUID');
  static const timestamp = TypeHint._('TIMESTAMP');
  static const date = TypeHint._('DATE');
  static const time = TypeHint._('TIME');
  static const decimal = TypeHint._('DECIMAL');

  final String value;

  const TypeHint._(this.value);

  static const values = [json, uuid, timestamp, date, time, decimal];

  static TypeHint fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => TypeHint._(value));

  @override
  bool operator ==(other) => other is TypeHint && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The result of a SQL statement.
/// <note>
/// This data structure is only used with the deprecated <code>ExecuteSql</code>
/// operation. Use the <code>BatchExecuteStatement</code> or
/// <code>ExecuteStatement</code> operation instead.
/// </note>
///
/// @nodoc
class SqlStatementResult {
  /// The number of records updated by a SQL statement.
  final int? numberOfRecordsUpdated;

  /// The result set of the SQL statement.
  final ResultFrame? resultFrame;

  SqlStatementResult({
    this.numberOfRecordsUpdated,
    this.resultFrame,
  });

  factory SqlStatementResult.fromJson(Map<String, dynamic> json) {
    return SqlStatementResult(
      numberOfRecordsUpdated: json['numberOfRecordsUpdated'] as int?,
      resultFrame: json['resultFrame'] != null
          ? ResultFrame.fromJson(json['resultFrame'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final numberOfRecordsUpdated = this.numberOfRecordsUpdated;
    final resultFrame = this.resultFrame;
    return {
      if (numberOfRecordsUpdated != null)
        'numberOfRecordsUpdated': numberOfRecordsUpdated,
      if (resultFrame != null) 'resultFrame': resultFrame,
    };
  }
}

/// The result set returned by a SQL statement.
/// <note>
/// This data structure is only used with the deprecated <code>ExecuteSql</code>
/// operation. Use the <code>BatchExecuteStatement</code> or
/// <code>ExecuteStatement</code> operation instead.
/// </note>
///
/// @nodoc
class ResultFrame {
  /// The records in the result set.
  final List<Record>? records;

  /// The result-set metadata in the result set.
  final ResultSetMetadata? resultSetMetadata;

  ResultFrame({
    this.records,
    this.resultSetMetadata,
  });

  factory ResultFrame.fromJson(Map<String, dynamic> json) {
    return ResultFrame(
      records: (json['records'] as List?)
          ?.nonNulls
          .map((e) => Record.fromJson(e as Map<String, dynamic>))
          .toList(),
      resultSetMetadata: json['resultSetMetadata'] != null
          ? ResultSetMetadata.fromJson(
              json['resultSetMetadata'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final records = this.records;
    final resultSetMetadata = this.resultSetMetadata;
    return {
      if (records != null) 'records': records,
      if (resultSetMetadata != null) 'resultSetMetadata': resultSetMetadata,
    };
  }
}

/// The metadata of the result set returned by a SQL statement.
///
/// @nodoc
class ResultSetMetadata {
  /// The number of columns in the result set.
  final int? columnCount;

  /// The metadata of the columns in the result set.
  final List<ColumnMetadata>? columnMetadata;

  ResultSetMetadata({
    this.columnCount,
    this.columnMetadata,
  });

  factory ResultSetMetadata.fromJson(Map<String, dynamic> json) {
    return ResultSetMetadata(
      columnCount: json['columnCount'] as int?,
      columnMetadata: (json['columnMetadata'] as List?)
          ?.nonNulls
          .map((e) => ColumnMetadata.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final columnCount = this.columnCount;
    final columnMetadata = this.columnMetadata;
    return {
      if (columnCount != null) 'columnCount': columnCount,
      if (columnMetadata != null) 'columnMetadata': columnMetadata,
    };
  }
}

/// A record returned by a call.
/// <note>
/// This data structure is only used with the deprecated <code>ExecuteSql</code>
/// operation. Use the <code>BatchExecuteStatement</code> or
/// <code>ExecuteStatement</code> operation instead.
/// </note>
///
/// @nodoc
class Record {
  /// The values returned in the record.
  final List<Value>? values;

  Record({
    this.values,
  });

  factory Record.fromJson(Map<String, dynamic> json) {
    return Record(
      values: (json['values'] as List?)
          ?.nonNulls
          .map((e) => Value.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final values = this.values;
    return {
      if (values != null) 'values': values,
    };
  }
}

/// Contains the value of a column.
/// <note>
/// This data structure is only used with the deprecated <code>ExecuteSql</code>
/// operation. Use the <code>BatchExecuteStatement</code> or
/// <code>ExecuteStatement</code> operation instead.
/// </note>
///
/// @nodoc
class Value {
  /// An array of column values.
  final List<Value>? arrayValues;

  /// A value for a column of big integer data type.
  final int? bigIntValue;

  /// A value for a column of BIT data type.
  final bool? bitValue;

  /// A value for a column of BLOB data type.
  final Uint8List? blobValue;

  /// A value for a column of double data type.
  final double? doubleValue;

  /// A value for a column of integer data type.
  final int? intValue;

  /// A NULL value.
  final bool? isNull;

  /// A value for a column of real data type.
  final double? realValue;

  /// A value for a column of string data type.
  final String? stringValue;

  /// A value for a column of STRUCT data type.
  final StructValue? structValue;

  Value({
    this.arrayValues,
    this.bigIntValue,
    this.bitValue,
    this.blobValue,
    this.doubleValue,
    this.intValue,
    this.isNull,
    this.realValue,
    this.stringValue,
    this.structValue,
  });

  factory Value.fromJson(Map<String, dynamic> json) {
    return Value(
      arrayValues: (json['arrayValues'] as List?)
          ?.nonNulls
          .map((e) => Value.fromJson(e as Map<String, dynamic>))
          .toList(),
      bigIntValue: json['bigIntValue'] as int?,
      bitValue: json['bitValue'] as bool?,
      blobValue: _s.decodeNullableUint8List(json['blobValue'] as String?),
      doubleValue: _s.parseJsonDouble(json['doubleValue']),
      intValue: json['intValue'] as int?,
      isNull: json['isNull'] as bool?,
      realValue: _s.parseJsonDouble(json['realValue']),
      stringValue: json['stringValue'] as String?,
      structValue: json['structValue'] != null
          ? StructValue.fromJson(json['structValue'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final arrayValues = this.arrayValues;
    final bigIntValue = this.bigIntValue;
    final bitValue = this.bitValue;
    final blobValue = this.blobValue;
    final doubleValue = this.doubleValue;
    final intValue = this.intValue;
    final isNull = this.isNull;
    final realValue = this.realValue;
    final stringValue = this.stringValue;
    final structValue = this.structValue;
    return {
      if (arrayValues != null) 'arrayValues': arrayValues,
      if (bigIntValue != null) 'bigIntValue': bigIntValue,
      if (bitValue != null) 'bitValue': bitValue,
      if (blobValue != null) 'blobValue': base64Encode(blobValue),
      if (doubleValue != null) 'doubleValue': _s.encodeJsonDouble(doubleValue),
      if (intValue != null) 'intValue': intValue,
      if (isNull != null) 'isNull': isNull,
      if (realValue != null) 'realValue': _s.encodeJsonDouble(realValue),
      if (stringValue != null) 'stringValue': stringValue,
      if (structValue != null) 'structValue': structValue,
    };
  }
}

/// A structure value returned by a call.
/// <note>
/// This data structure is only used with the deprecated <code>ExecuteSql</code>
/// operation. Use the <code>BatchExecuteStatement</code> or
/// <code>ExecuteStatement</code> operation instead.
/// </note>
///
/// @nodoc
class StructValue {
  /// The attributes returned in the record.
  final List<Value>? attributes;

  StructValue({
    this.attributes,
  });

  factory StructValue.fromJson(Map<String, dynamic> json) {
    return StructValue(
      attributes: (json['attributes'] as List?)
          ?.nonNulls
          .map((e) => Value.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final attributes = this.attributes;
    return {
      if (attributes != null) 'attributes': attributes,
    };
  }
}

/// The response elements represent the results of an update.
///
/// @nodoc
class UpdateResult {
  /// Values for fields generated during the request.
  final List<Field>? generatedFields;

  UpdateResult({
    this.generatedFields,
  });

  factory UpdateResult.fromJson(Map<String, dynamic> json) {
    return UpdateResult(
      generatedFields: (json['generatedFields'] as List?)
          ?.nonNulls
          .map((e) => Field.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final generatedFields = this.generatedFields;
    return {
      if (generatedFields != null) 'generatedFields': generatedFields,
    };
  }
}

/// @nodoc
class AccessDeniedException extends _s.GenericAwsException {
  AccessDeniedException({String? type, String? message})
      : super(type: type, code: 'AccessDeniedException', message: message);
}

/// @nodoc
class BadRequestException extends _s.GenericAwsException {
  BadRequestException({String? type, String? message})
      : super(type: type, code: 'BadRequestException', message: message);
}

/// @nodoc
class DatabaseErrorException extends _s.GenericAwsException {
  DatabaseErrorException({String? type, String? message})
      : super(type: type, code: 'DatabaseErrorException', message: message);
}

/// @nodoc
class DatabaseNotFoundException extends _s.GenericAwsException {
  DatabaseNotFoundException({String? type, String? message})
      : super(type: type, code: 'DatabaseNotFoundException', message: message);
}

/// @nodoc
class DatabaseResumingException extends _s.GenericAwsException {
  DatabaseResumingException({String? type, String? message})
      : super(type: type, code: 'DatabaseResumingException', message: message);
}

/// @nodoc
class DatabaseUnavailableException extends _s.GenericAwsException {
  DatabaseUnavailableException({String? type, String? message})
      : super(
            type: type, code: 'DatabaseUnavailableException', message: message);
}

/// @nodoc
class ForbiddenException extends _s.GenericAwsException {
  ForbiddenException({String? type, String? message})
      : super(type: type, code: 'ForbiddenException', message: message);
}

/// @nodoc
class HttpEndpointNotEnabledException extends _s.GenericAwsException {
  HttpEndpointNotEnabledException({String? type, String? message})
      : super(
            type: type,
            code: 'HttpEndpointNotEnabledException',
            message: message);
}

/// @nodoc
class InternalServerErrorException extends _s.GenericAwsException {
  InternalServerErrorException({String? type, String? message})
      : super(
            type: type, code: 'InternalServerErrorException', message: message);
}

/// @nodoc
class InvalidResourceStateException extends _s.GenericAwsException {
  InvalidResourceStateException({String? type, String? message})
      : super(
            type: type,
            code: 'InvalidResourceStateException',
            message: message);
}

/// @nodoc
class InvalidSecretException extends _s.GenericAwsException {
  InvalidSecretException({String? type, String? message})
      : super(type: type, code: 'InvalidSecretException', message: message);
}

/// @nodoc
class NotFoundException extends _s.GenericAwsException {
  NotFoundException({String? type, String? message})
      : super(type: type, code: 'NotFoundException', message: message);
}

/// @nodoc
class SecretsErrorException extends _s.GenericAwsException {
  SecretsErrorException({String? type, String? message})
      : super(type: type, code: 'SecretsErrorException', message: message);
}

/// @nodoc
class ServiceUnavailableError extends _s.GenericAwsException {
  ServiceUnavailableError({String? type, String? message})
      : super(type: type, code: 'ServiceUnavailableError', message: message);
}

/// @nodoc
class StatementTimeoutException extends _s.GenericAwsException {
  StatementTimeoutException({String? type, String? message})
      : super(type: type, code: 'StatementTimeoutException', message: message);
}

/// @nodoc
class TransactionNotFoundException extends _s.GenericAwsException {
  TransactionNotFoundException({String? type, String? message})
      : super(
            type: type, code: 'TransactionNotFoundException', message: message);
}

/// @nodoc
class UnsupportedResultException extends _s.GenericAwsException {
  UnsupportedResultException({String? type, String? message})
      : super(type: type, code: 'UnsupportedResultException', message: message);
}

final _exceptionFns = <String, _s.AwsExceptionFn>{
  'AccessDeniedException': (type, message) =>
      AccessDeniedException(type: type, message: message),
  'BadRequestException': (type, message) =>
      BadRequestException(type: type, message: message),
  'DatabaseErrorException': (type, message) =>
      DatabaseErrorException(type: type, message: message),
  'DatabaseNotFoundException': (type, message) =>
      DatabaseNotFoundException(type: type, message: message),
  'DatabaseResumingException': (type, message) =>
      DatabaseResumingException(type: type, message: message),
  'DatabaseUnavailableException': (type, message) =>
      DatabaseUnavailableException(type: type, message: message),
  'ForbiddenException': (type, message) =>
      ForbiddenException(type: type, message: message),
  'HttpEndpointNotEnabledException': (type, message) =>
      HttpEndpointNotEnabledException(type: type, message: message),
  'InternalServerErrorException': (type, message) =>
      InternalServerErrorException(type: type, message: message),
  'InvalidResourceStateException': (type, message) =>
      InvalidResourceStateException(type: type, message: message),
  'InvalidSecretException': (type, message) =>
      InvalidSecretException(type: type, message: message),
  'NotFoundException': (type, message) =>
      NotFoundException(type: type, message: message),
  'SecretsErrorException': (type, message) =>
      SecretsErrorException(type: type, message: message),
  'ServiceUnavailableError': (type, message) =>
      ServiceUnavailableError(type: type, message: message),
  'StatementTimeoutException': (type, message) =>
      StatementTimeoutException(type: type, message: message),
  'TransactionNotFoundException': (type, message) =>
      TransactionNotFoundException(type: type, message: message),
  'UnsupportedResultException': (type, message) =>
      UnsupportedResultException(type: type, message: message),
};
