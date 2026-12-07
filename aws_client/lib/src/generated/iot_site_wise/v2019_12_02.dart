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

import 'v2019_12_02.endpoints.dart' as _endpoints;
export '../../shared/shared.dart'
    show
        AwsRequestBody,
        AwsClientCredentials,
        AwsException,
        GenericAwsException,
        RetryOptions;

/// Welcome to the IoT SiteWise API Reference. IoT SiteWise is an Amazon Web
/// Services service that connects <a
/// href="https://en.wikipedia.org/wiki/Internet_of_things#Industrial_applications">Industrial
/// Internet of Things (IIoT)</a> devices to the power of the Amazon Web
/// Services Cloud. For more information, see the <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/">IoT
/// SiteWise User Guide</a>. For information about IoT SiteWise quotas, see <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/quotas.html">Quotas</a>
/// in the <i>IoT SiteWise User Guide</i>.
class IoTSiteWise {
  final _s.RestJsonProtocol _protocol;
  factory IoTSiteWise({
    required String region,
    _s.AwsClientCredentials? credentials,
    _s.AwsClientCredentialsProvider? credentialsProvider,
    _s.Client? client,
    String? endpointUrl,
    _s.RetryOptions? retryOptions,
    bool useFipsEndpoint = false,
    bool useDualStackEndpoint = false,
    bool disableHostPrefix = false,
  }) {
    final service = _s.ServiceMetadata(
      endpointPrefix: 'iotsitewise',
    );
    return IoTSiteWise._(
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
        disableHostPrefix: disableHostPrefix,
      ),
    );
  }
  IoTSiteWise._({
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

  /// Associates a child asset with the given parent asset through a hierarchy
  /// defined in the parent asset's model. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/add-associated-assets.html">Associating
  /// assets</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetId] :
  /// The ID of the parent asset. This can be either the actual ID in UUID
  /// format, or else <code>externalId:</code> followed by the external ID, if
  /// it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [childAssetId] :
  /// The ID of the child asset to be associated. This can be either the actual
  /// ID in UUID format, or else <code>externalId:</code> followed by the
  /// external ID, if it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [hierarchyId] :
  /// The ID of a hierarchy in the parent asset's model. (This can be either the
  /// actual ID in UUID format, or else <code>externalId:</code> followed by the
  /// external ID, if it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.)
  /// Hierarchies allow different groupings of assets to be formed that all come
  /// from the same asset model. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-hierarchies.html">Asset
  /// hierarchies</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  Future<void> associateAssets({
    required String assetId,
    required String childAssetId,
    required String hierarchyId,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'childAssetId': childAssetId,
      'hierarchyId': hierarchyId,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/assets/${Uri.encodeComponent(assetId)}/associate',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Associates a time series (data stream) with an asset property.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [alias] :
  /// The alias that identifies the time series.
  ///
  /// Parameter [assetId] :
  /// The ID of the asset in which the asset property was created. This can be
  /// either the actual ID in UUID format, or else <code>externalId:</code>
  /// followed by the external ID, if it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [propertyId] :
  /// The ID of the asset property. This can be either the actual ID in UUID
  /// format, or else <code>externalId:</code> followed by the external ID, if
  /// it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  Future<void> associateTimeSeriesToAssetProperty({
    required String alias,
    required String assetId,
    required String propertyId,
    String? clientToken,
  }) async {
    final $query = <String, List<String>>{
      'alias': [alias],
      'assetId': [assetId],
      'propertyId': [propertyId],
    };
    final $payload = <String, dynamic>{
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/timeseries/associate',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Associates a batch of data segments with a curated dataset. Data segments
  /// are time-bounded slices of time series data selected from source session
  /// datasets. Data segments that belong to the same time series can't overlap
  /// in time, regardless of which dataset they belong to.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [associateDataSegmentEntries] :
  /// The list of data segment entries to associate with the dataset.
  ///
  /// Parameter [datasetId] :
  /// The ID of the curated dataset to associate data segments with.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace that contains the dataset.
  ///
  /// Parameter [clientToken] :
  /// A unique, case-sensitive identifier that you provide to ensure that the
  /// request is idempotent. If you retry a request that completed successfully
  /// using the same client token, the retry succeeds without performing any
  /// further actions.
  Future<BatchAssociateDataSegmentsToDatasetResponse>
      batchAssociateDataSegmentsToDataset({
    required List<AssociateDataSegmentEntry> associateDataSegmentEntries,
    required String datasetId,
    required String workspaceName,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'associateDataSegmentEntries': associateDataSegmentEntries,
      'workspaceName': workspaceName,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/datasets/${Uri.encodeComponent(datasetId)}/data-segments/associate',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return BatchAssociateDataSegmentsToDatasetResponse.fromJson(response);
  }

  /// <important>
  /// The IoT SiteWise Monitor feature will no longer be open to new customers
  /// starting November 7, 2025. If you would like to use the IoT SiteWise
  /// Monitor feature, sign up prior to that date. Existing customers can
  /// continue to use the service as normal. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/appguide/iotsitewise-monitor-availability-change.html">IoT
  /// SiteWise Monitor availability change</a>.
  /// </important>
  /// Associates a group (batch) of assets with an IoT SiteWise Monitor project.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetIds] :
  /// The IDs of the assets to be associated to the project.
  ///
  /// Parameter [projectId] :
  /// The ID of the project to which to associate the assets.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  Future<BatchAssociateProjectAssetsResponse> batchAssociateProjectAssets({
    required List<String> assetIds,
    required String projectId,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'assetIds': assetIds,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/projects/${Uri.encodeComponent(projectId)}/assets/associate',
      hostPrefix: 'monitor.',
      exceptionFnMap: _exceptionFns,
    );
    return BatchAssociateProjectAssetsResponse.fromJson(response);
  }

  /// Deletes a batch of data segments from a session dataset. Deleting a data
  /// segment deletes the underlying time series data for the segment's time
  /// range.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [datasetId] :
  /// The ID of the session dataset from which to delete data segments.
  ///
  /// Parameter [deleteDataSegmentEntries] :
  /// The list of data segment entries to delete.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace that contains the dataset.
  ///
  /// Parameter [clientToken] :
  /// A unique, case-sensitive identifier that you provide to ensure that the
  /// request is idempotent. If you retry a request that completed successfully
  /// using the same client token, the retry succeeds without performing any
  /// further actions.
  Future<BatchDeleteDatasetDataSegmentsResponse>
      batchDeleteDatasetDataSegments({
    required String datasetId,
    required List<DeleteDataSegmentEntry> deleteDataSegmentEntries,
    required String workspaceName,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'deleteDataSegmentEntries': deleteDataSegmentEntries,
      'workspaceName': workspaceName,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/datasets/${Uri.encodeComponent(datasetId)}/data-segments/batch-delete',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return BatchDeleteDatasetDataSegmentsResponse.fromJson(response);
  }

  /// Disassociates a batch of data segments from a curated dataset.
  /// Disassociating a data segment doesn't delete the underlying data in the
  /// source session dataset.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [datasetId] :
  /// The ID of the curated dataset to disassociate data segments from.
  ///
  /// Parameter [disassociateDataSegmentEntries] :
  /// The list of data segment entries to disassociate from the dataset.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace that contains the dataset.
  ///
  /// Parameter [clientToken] :
  /// A unique, case-sensitive identifier that you provide to ensure that the
  /// request is idempotent. If you retry a request that completed successfully
  /// using the same client token, the retry succeeds without performing any
  /// further actions.
  Future<BatchDisassociateDataSegmentsFromDatasetResponse>
      batchDisassociateDataSegmentsFromDataset({
    required String datasetId,
    required List<DisassociateDataSegmentEntry> disassociateDataSegmentEntries,
    required String workspaceName,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'disassociateDataSegmentEntries': disassociateDataSegmentEntries,
      'workspaceName': workspaceName,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/datasets/${Uri.encodeComponent(datasetId)}/data-segments/disassociate',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return BatchDisassociateDataSegmentsFromDatasetResponse.fromJson(response);
  }

  /// Disassociates a group (batch) of assets from an IoT SiteWise Monitor
  /// project.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetIds] :
  /// The IDs of the assets to be disassociated from the project.
  ///
  /// Parameter [projectId] :
  /// The ID of the project from which to disassociate the assets.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  Future<BatchDisassociateProjectAssetsResponse>
      batchDisassociateProjectAssets({
    required List<String> assetIds,
    required String projectId,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'assetIds': assetIds,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/projects/${Uri.encodeComponent(projectId)}/assets/disassociate',
      hostPrefix: 'monitor.',
      exceptionFnMap: _exceptionFns,
    );
    return BatchDisassociateProjectAssetsResponse.fromJson(response);
  }

  /// Gets aggregated values (for example, average, minimum, and maximum) for
  /// one or more asset properties. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/query-industrial-data.html#aggregates">Querying
  /// aggregates</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [entries] :
  /// The list of asset property aggregate entries for the batch get request.
  /// You can specify up to 16 entries per request.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request. A
  /// result set is returned in the two cases, whichever occurs first.
  ///
  /// <ul>
  /// <li>
  /// The size of the result set is equal to 1 MB.
  /// </li>
  /// <li>
  /// The number of data points in the result set is equal to the value of
  /// <code>maxResults</code>. The maximum value of <code>maxResults</code> is
  /// 4000.
  /// </li>
  /// </ul>
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<BatchGetAssetPropertyAggregatesResponse>
      batchGetAssetPropertyAggregates({
    required List<BatchGetAssetPropertyAggregatesEntry> entries,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1152921504606846976,
    );
    final $payload = <String, dynamic>{
      'entries': entries,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/properties/batch/aggregates',
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return BatchGetAssetPropertyAggregatesResponse.fromJson(response);
  }

  /// Gets the current value for one or more asset properties. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/query-industrial-data.html#current-values">Querying
  /// current values</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [entries] :
  /// The list of asset property value entries for the batch get request. You
  /// can specify up to 128 entries per request.
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<BatchGetAssetPropertyValueResponse> batchGetAssetPropertyValue({
    required List<BatchGetAssetPropertyValueEntry> entries,
    String? nextToken,
  }) async {
    final $payload = <String, dynamic>{
      'entries': entries,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/properties/batch/latest',
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return BatchGetAssetPropertyValueResponse.fromJson(response);
  }

  /// Gets the historical values for one or more asset properties. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/query-industrial-data.html#historical-values">Querying
  /// historical values</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [entries] :
  /// The list of asset property historical value entries for the batch get
  /// request. You can specify up to 16 entries per request.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request. A
  /// result set is returned in the two cases, whichever occurs first.
  ///
  /// <ul>
  /// <li>
  /// The size of the result set is equal to 4 MB.
  /// </li>
  /// <li>
  /// The number of data points in the result set is equal to the value of
  /// <code>maxResults</code>. The maximum value of <code>maxResults</code> is
  /// 20000.
  /// </li>
  /// </ul>
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<BatchGetAssetPropertyValueHistoryResponse>
      batchGetAssetPropertyValueHistory({
    required List<BatchGetAssetPropertyValueHistoryEntry> entries,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1152921504606846976,
    );
    final $payload = <String, dynamic>{
      'entries': entries,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/properties/batch/history',
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return BatchGetAssetPropertyValueHistoryResponse.fromJson(response);
  }

  /// Sends a list of asset property values to IoT SiteWise. Each value is a
  /// timestamp-quality-value (TQV) data point. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/ingest-api.html">Ingesting
  /// data using the API</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// To identify an asset property, you must specify one of the following:
  ///
  /// <ul>
  /// <li>
  /// The <code>assetId</code> and <code>propertyId</code> of an asset property.
  /// </li>
  /// <li>
  /// A <code>propertyAlias</code>, which is a data stream alias (for example,
  /// <code>/company/windfarm/3/turbine/7/temperature</code>). To define an
  /// asset property's alias, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetProperty.html">UpdateAssetProperty</a>.
  /// </li>
  /// </ul> <important>
  /// With respect to Unix epoch time, IoT SiteWise accepts only TQVs that have
  /// a timestamp of no more than 7 days in the past and no more than 10 minutes
  /// in the future. IoT SiteWise rejects timestamps outside of the inclusive
  /// range of \[-7 days, +10 minutes\] and returns a
  /// <code>TimestampOutOfRangeException</code> error.
  ///
  /// For each asset property, IoT SiteWise overwrites TQVs with duplicate
  /// timestamps unless the newer TQV has a different quality. For example, if
  /// you store a TQV <code>{T1, GOOD, V1}</code>, then storing <code>{T1, GOOD,
  /// V2}</code> replaces the existing TQV.
  /// </important>
  /// IoT SiteWise authorizes access to each
  /// <code>BatchPutAssetPropertyValue</code> entry individually. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/security_iam_service-with-iam.html#security_iam_service-with-iam-id-based-policies-batchputassetpropertyvalue-action">BatchPutAssetPropertyValue
  /// authorization</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [entries] :
  /// The list of asset property value entries for the batch put request. You
  /// can specify up to 10 entries per request.
  ///
  /// Parameter [enablePartialEntryProcessing] :
  /// This setting enables partial ingestion at entry-level. If set to
  /// <code>true</code>, we ingest all TQVs not resulting in an error. If set to
  /// <code>false</code>, an invalid TQV fails ingestion of the entire entry
  /// that contains it.
  Future<BatchPutAssetPropertyValueResponse> batchPutAssetPropertyValue({
    required List<PutAssetPropertyValueEntry> entries,
    bool? enablePartialEntryProcessing,
  }) async {
    final $payload = <String, dynamic>{
      'entries': entries,
      if (enablePartialEntryProcessing != null)
        'enablePartialEntryProcessing': enablePartialEntryProcessing,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/properties',
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return BatchPutAssetPropertyValueResponse.fromJson(response);
  }

  /// Cancels a running or pending enrichment job. This is an idempotent
  /// operation—calling it multiple times with the same jobId is safe and
  /// returns the current status.
  /// <h2>Behavior</h2>
  /// <ul>
  /// <li>Jobs in PENDING or RUNNING status transition to CANCELLED</li>
  /// <li>Jobs in RUNNING state may not be cancellable once they have progressed
  /// to certain processing stages</li>
  /// <li>Jobs already in terminal states (COMPLETED, FAILED, TIMED_OUT) cannot
  /// be cancelled; the operation returns a ConflictingOperationException</li>
  /// <li>Cancelling an already-CANCELLED job is a no-op and returns the current
  /// status (idempotent behavior)</li>
  /// <li>The API responds immediately after recording the cancellation</li>
  /// <li>Cleanup of job resources happens asynchronously in the background</li>
  /// </ul> <h2>When to Cancel</h2>
  /// Cancel a job when:
  ///
  /// <ul>
  /// <li>The job is taking longer than expected</li>
  /// <li>The job was created with incorrect parameters</li>
  /// <li>You no longer need the results</li>
  /// </ul> <h2>Idempotency</h2>
  /// You can safely retry cancellation requests. Calling CancelEnrichmentJob
  /// multiple times for the same job returns the current status without error
  /// as long as the job is not in a terminal state other than CANCELLED.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [jobId] :
  /// The unique identifier of the enrichment job to cancel. This is the jobId
  /// returned by CreateEnrichmentJob.
  ///
  /// Parameter [workspaceName] :
  /// The name of the IoT SiteWise workspace containing the enrichment job to
  /// cancel.
  Future<CancelEnrichmentJobResponse> cancelEnrichmentJob({
    required String jobId,
    required String workspaceName,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'POST',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/enrichment-jobs/${Uri.encodeComponent(jobId)}/cancel',
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return CancelEnrichmentJobResponse.fromJson(response);
  }

  /// Cancels a pipeline execution in the specified workspace. If the execution
  /// is not in a terminal state (such as NOT_STARTED or RUNNING), it
  /// transitions to CANCELLING and asynchronously to CANCELLED. This operation
  /// is idempotent: calling it on an execution that is already CANCELLING or
  /// CANCELLED returns success with the current state. Calling it on a terminal
  /// execution (SUCCEEDED or FAILED) returns a conflict error. You can
  /// optionally provide a reason; it is returned in the stateDetails field when
  /// you describe the execution.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [pipelineExecutionId] :
  /// The unique identifier of the pipeline execution.
  ///
  /// Parameter [pipelineName] :
  /// The name of the pipeline.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace.
  ///
  /// Parameter [reason] :
  /// A message describing why the pipeline execution is being cancelled.
  Future<CancelPipelineExecutionResponse> cancelPipelineExecution({
    required String pipelineExecutionId,
    required String pipelineName,
    required String workspaceName,
    String? reason,
  }) async {
    final $payload = <String, dynamic>{
      if (reason != null) 'reason': reason,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/pipelines/${Uri.encodeComponent(pipelineName)}/executions/${Uri.encodeComponent(pipelineExecutionId)}/cancel',
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return CancelPipelineExecutionResponse.fromJson(response);
  }

  /// Cancels a running query.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [queryId] :
  /// The unique identifier for the query execution to cancel.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace associated with the query.
  Future<CancelQueryResponse> cancelQuery({
    required String queryId,
    required String workspaceName,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'POST',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/queries/${Uri.encodeComponent(queryId)}/cancel',
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return CancelQueryResponse.fromJson(response);
  }

  /// <important>
  /// The IoT SiteWise Monitor feature will no longer be open to new customers
  /// starting November 7, 2025. If you would like to use the IoT SiteWise
  /// Monitor feature, sign up prior to that date. Existing customers can
  /// continue to use the service as normal. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/appguide/iotsitewise-monitor-availability-change.html">IoT
  /// SiteWise Monitor availability change</a>.
  /// </important>
  /// Creates an access policy that grants the specified identity (IAM Identity
  /// Center user, IAM Identity Center group, or IAM user) access to the
  /// specified IoT SiteWise Monitor portal or project resource.
  /// <note>
  /// Support for access policies that use an SSO Group as the identity is not
  /// supported at this time.
  /// </note>
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [accessPolicyIdentity] :
  /// The identity for this access policy. Choose an IAM Identity Center user,
  /// an IAM Identity Center group, or an IAM user.
  ///
  /// Parameter [accessPolicyPermission] :
  /// The permission level for this access policy. Note that a project
  /// <code>ADMINISTRATOR</code> is also known as a project owner.
  ///
  /// Parameter [accessPolicyResource] :
  /// The IoT SiteWise Monitor resource for this access policy. Choose either a
  /// portal or a project.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  ///
  /// Parameter [tags] :
  /// A list of key-value pairs that contain metadata for the access policy. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html">Tagging
  /// your IoT SiteWise resources</a> in the <i>IoT SiteWise User Guide</i>.
  Future<CreateAccessPolicyResponse> createAccessPolicy({
    required Identity accessPolicyIdentity,
    required Permission accessPolicyPermission,
    required Resource accessPolicyResource,
    String? clientToken,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'accessPolicyIdentity': accessPolicyIdentity,
      'accessPolicyPermission': accessPolicyPermission.value,
      'accessPolicyResource': accessPolicyResource,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/access-policies',
      hostPrefix: 'monitor.',
      exceptionFnMap: _exceptionFns,
    );
    return CreateAccessPolicyResponse.fromJson(response);
  }

  /// Creates a new application for the workspace and IdC application provided
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [idcInstanceArn] :
  /// Identity Center Instance ARN to create the application in
  ///
  /// Parameter [name] :
  /// Name of the application
  ///
  /// Parameter [workspaceName] :
  /// Name of the workspace to associate with the underlying Application
  ///
  /// Parameter [clientToken] :
  /// Unique client token for idempotent request handling
  ///
  /// Parameter [description] :
  /// Description of the application
  ///
  /// Parameter [tags] :
  /// A list of key-value pairs that contain metadata for the application.
  Future<CreateApplicationResponse> createApplication({
    required String idcInstanceArn,
    required String name,
    required String workspaceName,
    String? clientToken,
    String? description,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'idcInstanceArn': idcInstanceArn,
      'name': name,
      'workspaceName': workspaceName,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (description != null) 'description': description,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/applications',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return CreateApplicationResponse.fromJson(response);
  }

  /// Creates an asset from an existing asset model. For more information, see
  /// <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/create-assets.html">Creating
  /// assets</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetModelId] :
  /// The ID of the asset model from which to create the asset. This can be
  /// either the actual ID in UUID format, or else <code>externalId:</code>
  /// followed by the external ID, if it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [assetName] :
  /// A friendly name for the asset.
  ///
  /// Parameter [assetDescription] :
  /// A description for the asset.
  ///
  /// Parameter [assetExternalId] :
  /// An external ID to assign to the asset. The external ID must be unique
  /// within your Amazon Web Services account. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [assetId] :
  /// The ID to assign to the asset, if desired. IoT SiteWise automatically
  /// generates a unique ID for you, so this parameter is never required.
  /// However, if you prefer to supply your own ID instead, you can specify it
  /// here in UUID format. If you specify your own ID, it must be globally
  /// unique.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  ///
  /// Parameter [tags] :
  /// A list of key-value pairs that contain metadata for the asset. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html">Tagging
  /// your IoT SiteWise resources</a> in the <i>IoT SiteWise User Guide</i>.
  Future<CreateAssetResponse> createAsset({
    required String assetModelId,
    required String assetName,
    String? assetDescription,
    String? assetExternalId,
    String? assetId,
    String? clientToken,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'assetModelId': assetModelId,
      'assetName': assetName,
      if (assetDescription != null) 'assetDescription': assetDescription,
      if (assetExternalId != null) 'assetExternalId': assetExternalId,
      if (assetId != null) 'assetId': assetId,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/assets',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return CreateAssetResponse.fromJson(response);
  }

  /// Creates an asset model from specified property and hierarchy definitions.
  /// You create assets from asset models. With asset models, you can easily
  /// create assets of the same type that have standardized definitions. Each
  /// asset created from a model inherits the asset model's property and
  /// hierarchy definitions. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/define-models.html">Defining
  /// asset models</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// You can create three types of asset models, <code>ASSET_MODEL</code>,
  /// <code>COMPONENT_MODEL</code>, or an <code>INTERFACE</code>.
  ///
  /// <ul>
  /// <li>
  /// <b>ASSET_MODEL</b> – (default) An asset model that you can use to create
  /// assets. Can't be included as a component in another asset model.
  /// </li>
  /// <li>
  /// <b>COMPONENT_MODEL</b> – A reusable component that you can include in the
  /// composite models of other asset models. You can't create assets directly
  /// from this type of asset model.
  /// </li>
  /// <li>
  /// <b>INTERFACE</b> – An interface is a type of model that defines a standard
  /// structure that can be applied to different asset models.
  /// </li>
  /// </ul>
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetModelName] :
  /// A unique name for the asset model.
  ///
  /// Parameter [assetModelCompositeModels] :
  /// The composite models that are part of this asset model. It groups
  /// properties (such as attributes, measurements, transforms, and metrics) and
  /// child composite models that model parts of your industrial equipment. Each
  /// composite model has a type that defines the properties that the composite
  /// model supports. Use composite models to define alarms on this asset model.
  /// <note>
  /// When creating custom composite models, you need to use <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_CreateAssetModelCompositeModel.html">CreateAssetModelCompositeModel</a>.
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/create-custom-composite-models.html">Creating
  /// custom composite models (Components)</a> in the <i>IoT SiteWise User
  /// Guide</i>.
  /// </note>
  ///
  /// Parameter [assetModelDescription] :
  /// A description for the asset model.
  ///
  /// Parameter [assetModelExternalId] :
  /// An external ID to assign to the asset model. The external ID must be
  /// unique within your Amazon Web Services account. For more information, see
  /// <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [assetModelHierarchies] :
  /// The hierarchy definitions of the asset model. Each hierarchy specifies an
  /// asset model whose assets can be children of any other assets created from
  /// this asset model. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-hierarchies.html">Asset
  /// hierarchies</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// You can specify up to 10 hierarchies per asset model. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/quotas.html">Quotas</a>
  /// in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [assetModelId] :
  /// The ID to assign to the asset model, if desired. IoT SiteWise
  /// automatically generates a unique ID for you, so this parameter is never
  /// required. However, if you prefer to supply your own ID instead, you can
  /// specify it here in UUID format. If you specify your own ID, it must be
  /// globally unique.
  ///
  /// Parameter [assetModelProperties] :
  /// The property definitions of the asset model. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-properties.html">Asset
  /// properties</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// You can specify up to 200 properties per asset model. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/quotas.html">Quotas</a>
  /// in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [assetModelType] :
  /// The type of asset model.
  ///
  /// <ul>
  /// <li>
  /// <b>ASSET_MODEL</b> – (default) An asset model that you can use to create
  /// assets. Can't be included as a component in another asset model.
  /// </li>
  /// <li>
  /// <b>COMPONENT_MODEL</b> – A reusable component that you can include in the
  /// composite models of other asset models. You can't create assets directly
  /// from this type of asset model.
  /// </li>
  /// </ul>
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  ///
  /// Parameter [tags] :
  /// A list of key-value pairs that contain metadata for the asset model. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html">Tagging
  /// your IoT SiteWise resources</a> in the <i>IoT SiteWise User Guide</i>.
  Future<CreateAssetModelResponse> createAssetModel({
    required String assetModelName,
    List<AssetModelCompositeModelDefinition>? assetModelCompositeModels,
    String? assetModelDescription,
    String? assetModelExternalId,
    List<AssetModelHierarchyDefinition>? assetModelHierarchies,
    String? assetModelId,
    List<AssetModelPropertyDefinition>? assetModelProperties,
    AssetModelType? assetModelType,
    String? clientToken,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'assetModelName': assetModelName,
      if (assetModelCompositeModels != null)
        'assetModelCompositeModels': assetModelCompositeModels,
      if (assetModelDescription != null)
        'assetModelDescription': assetModelDescription,
      if (assetModelExternalId != null)
        'assetModelExternalId': assetModelExternalId,
      if (assetModelHierarchies != null)
        'assetModelHierarchies': assetModelHierarchies,
      if (assetModelId != null) 'assetModelId': assetModelId,
      if (assetModelProperties != null)
        'assetModelProperties': assetModelProperties,
      if (assetModelType != null) 'assetModelType': assetModelType.value,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/asset-models',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return CreateAssetModelResponse.fromJson(response);
  }

  /// Creates a custom composite model from specified property and hierarchy
  /// definitions. There are two types of custom composite models,
  /// <code>inline</code> and <code>component-model-based</code>.
  ///
  /// Use component-model-based custom composite models to define standard,
  /// reusable components. A component-model-based custom composite model
  /// consists of a name, a description, and the ID of the component model it
  /// references. A component-model-based custom composite model has no
  /// properties of its own; its referenced component model provides its
  /// associated properties to any created assets. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/custom-composite-models.html">Custom
  /// composite models (Components)</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Use inline custom composite models to organize the properties of an asset
  /// model. The properties of inline custom composite models are local to the
  /// asset model where they are included and can't be used to create multiple
  /// assets.
  ///
  /// To create a component-model-based model, specify the
  /// <code>composedAssetModelId</code> of an existing asset model with
  /// <code>assetModelType</code> of <code>COMPONENT_MODEL</code>.
  ///
  /// To create an inline model, specify the
  /// <code>assetModelCompositeModelProperties</code> and don't include an
  /// <code>composedAssetModelId</code>.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [PreconditionFailedException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetModelCompositeModelName] :
  /// A unique name for the composite model.
  ///
  /// Parameter [assetModelCompositeModelType] :
  /// The composite model type. Valid values are <code>AWS/ALARM</code>,
  /// <code>CUSTOM</code>, or <code> AWS/L4E_ANOMALY</code>.
  ///
  /// Parameter [assetModelId] :
  /// The ID of the asset model this composite model is a part of.
  ///
  /// Parameter [assetModelCompositeModelDescription] :
  /// A description for the composite model.
  ///
  /// Parameter [assetModelCompositeModelExternalId] :
  /// An external ID to assign to the composite model.
  ///
  /// If the composite model is a derived composite model, or one nested inside
  /// a component model, you can only set the external ID using
  /// <code>UpdateAssetModelCompositeModel</code> and specifying the derived ID
  /// of the model or property from the created model it's a part of.
  ///
  /// Parameter [assetModelCompositeModelId] :
  /// The ID of the composite model. IoT SiteWise automatically generates a
  /// unique ID for you, so this parameter is never required. However, if you
  /// prefer to supply your own ID instead, you can specify it here in UUID
  /// format. If you specify your own ID, it must be globally unique.
  ///
  /// Parameter [assetModelCompositeModelProperties] :
  /// The property definitions of the composite model. For more information, see
  /// <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/custom-composite-models.html#inline-composite-models">
  /// Inline custom composite models</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// You can specify up to 200 properties per composite model. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/quotas.html">Quotas</a>
  /// in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  ///
  /// Parameter [composedAssetModelId] :
  /// The ID of a component model which is reused to create this composite
  /// model.
  ///
  /// Parameter [ifMatch] :
  /// The expected current entity tag (ETag) for the asset model’s latest or
  /// active version (specified using <code>matchForVersionType</code>). The
  /// create request is rejected if the tag does not match the latest or active
  /// version's current entity tag. See <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/opt-locking-for-model.html">Optimistic
  /// locking for asset model writes</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [ifNoneMatch] :
  /// Accepts <b>*</b> to reject the create request if an active version
  /// (specified using <code>matchForVersionType</code> as <code>ACTIVE</code>)
  /// already exists for the asset model.
  ///
  /// Parameter [matchForVersionType] :
  /// Specifies the asset model version type (<code>LATEST</code> or
  /// <code>ACTIVE</code>) used in conjunction with <code>If-Match</code> or
  /// <code>If-None-Match</code> headers to determine the target ETag for the
  /// create operation.
  ///
  /// Parameter [parentAssetModelCompositeModelId] :
  /// The ID of the parent composite model in this asset model relationship.
  Future<CreateAssetModelCompositeModelResponse>
      createAssetModelCompositeModel({
    required String assetModelCompositeModelName,
    required String assetModelCompositeModelType,
    required String assetModelId,
    String? assetModelCompositeModelDescription,
    String? assetModelCompositeModelExternalId,
    String? assetModelCompositeModelId,
    List<AssetModelPropertyDefinition>? assetModelCompositeModelProperties,
    String? clientToken,
    String? composedAssetModelId,
    String? ifMatch,
    String? ifNoneMatch,
    AssetModelVersionType? matchForVersionType,
    String? parentAssetModelCompositeModelId,
  }) async {
    final headers = <String, String>{
      if (ifMatch != null) 'If-Match': ifMatch.toString(),
      if (ifNoneMatch != null) 'If-None-Match': ifNoneMatch.toString(),
      if (matchForVersionType != null)
        'Match-For-Version-Type': matchForVersionType.value,
    };
    final $payload = <String, dynamic>{
      'assetModelCompositeModelName': assetModelCompositeModelName,
      'assetModelCompositeModelType': assetModelCompositeModelType,
      if (assetModelCompositeModelDescription != null)
        'assetModelCompositeModelDescription':
            assetModelCompositeModelDescription,
      if (assetModelCompositeModelExternalId != null)
        'assetModelCompositeModelExternalId':
            assetModelCompositeModelExternalId,
      if (assetModelCompositeModelId != null)
        'assetModelCompositeModelId': assetModelCompositeModelId,
      if (assetModelCompositeModelProperties != null)
        'assetModelCompositeModelProperties':
            assetModelCompositeModelProperties,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (composedAssetModelId != null)
        'composedAssetModelId': composedAssetModelId,
      if (parentAssetModelCompositeModelId != null)
        'parentAssetModelCompositeModelId': parentAssetModelCompositeModelId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/asset-models/${Uri.encodeComponent(assetModelId)}/composite-models',
      headers: headers,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return CreateAssetModelCompositeModelResponse.fromJson(response);
  }

  /// Defines a job to ingest data to IoT SiteWise from Amazon S3. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/CreateBulkImportJob.html">Create
  /// a bulk import job (CLI)</a> in the <i>Amazon Simple Storage Service User
  /// Guide</i>.
  /// <important>
  /// Before you create a bulk import job that ingests data into time series
  /// outside of a workspace, you must enable IoT SiteWise warm tier or IoT
  /// SiteWise cold tier. For more information about how to configure storage
  /// settings, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_PutStorageConfiguration.html">PutStorageConfiguration</a>.
  /// This requirement doesn't apply to bulk import jobs that ingest data into a
  /// session dataset in a workspace (jobs that specify a
  /// <code>workspaceName</code> and <code>datasetId</code>). Those jobs don't
  /// use IoT SiteWise warm or cold tier storage.
  ///
  /// Bulk import is designed to store historical data to IoT SiteWise.
  ///
  /// <ul>
  /// <li>
  /// Newly ingested data in the hot tier triggers notifications and
  /// computations.
  /// </li>
  /// <li>
  /// After data moves from the hot tier to the warm or cold tier based on
  /// retention settings, it does not trigger computations or notifications.
  /// </li>
  /// <li>
  /// Data older than 7 days does not trigger computations or notifications.
  /// </li>
  /// </ul> </important>
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [errorReportLocation] :
  /// The Amazon S3 destination where errors associated with the job creation
  /// request are saved.
  ///
  /// Parameter [files] :
  /// The files in the specified Amazon S3 bucket that contain your data. You
  /// can specify up to 100 files for each bulk import job. Each file supports
  /// the following size limits:
  ///
  /// <ul>
  /// <li>
  /// Parquet files – Up to 256 MiB.
  /// </li>
  /// <li>
  /// Other file formats – Up to 5 GiB.
  /// </li>
  /// </ul>
  ///
  /// Parameter [jobName] :
  /// The unique name that helps identify the job request.
  ///
  /// Parameter [jobRoleArn] :
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the IAM role that allows IoT SiteWise to read Amazon S3 data.
  ///
  /// Parameter [adaptiveIngestion] :
  /// If set to true, ingest new data into IoT SiteWise storage. Measurements
  /// with notifications, metrics and transforms are computed. If set to false,
  /// historical data is ingested into IoT SiteWise as is.
  ///
  /// Parameter [datasetId] :
  /// The ID of the session dataset to ingest data into. Specify this field,
  /// together with <code>workspaceName</code>, to ingest data into a session
  /// dataset in a workspace.
  ///
  /// Parameter [deleteFilesAfterImport] :
  /// If set to true, your data files is deleted from S3, after ingestion into
  /// IoT SiteWise storage.
  ///
  /// Parameter [jobConfiguration] :
  /// Contains the configuration information of a job, such as the file format
  /// used to save data in Amazon S3.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace that contains the session dataset. Specify this
  /// field together with <code>datasetId</code>.
  Future<CreateBulkImportJobResponse> createBulkImportJob({
    required ErrorReportLocation errorReportLocation,
    required List<File> files,
    required String jobName,
    required String jobRoleArn,
    bool? adaptiveIngestion,
    String? datasetId,
    bool? deleteFilesAfterImport,
    JobConfiguration? jobConfiguration,
    String? workspaceName,
  }) async {
    final $payload = <String, dynamic>{
      'errorReportLocation': errorReportLocation,
      'files': files,
      'jobName': jobName,
      'jobRoleArn': jobRoleArn,
      if (adaptiveIngestion != null) 'adaptiveIngestion': adaptiveIngestion,
      if (datasetId != null) 'datasetId': datasetId,
      if (deleteFilesAfterImport != null)
        'deleteFilesAfterImport': deleteFilesAfterImport,
      if (jobConfiguration != null) 'jobConfiguration': jobConfiguration,
      if (workspaceName != null) 'workspaceName': workspaceName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/jobs',
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return CreateBulkImportJobResponse.fromJson(response);
  }

  /// Create a computation model with a configuration and data binding.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [computationModelConfiguration] :
  /// The configuration for the computation model.
  ///
  /// Parameter [computationModelDataBinding] :
  /// The data binding for the computation model. Key is a variable name defined
  /// in configuration. Value is a <code>ComputationModelDataBindingValue</code>
  /// referenced by the variable.
  ///
  /// Parameter [computationModelName] :
  /// The name of the computation model.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  ///
  /// Parameter [computationModelDescription] :
  /// The description of the computation model.
  ///
  /// Parameter [tags] :
  /// A list of key-value pairs that contain metadata for the asset. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html">Tagging
  /// your IoT SiteWise resources</a> in the <i>IoT SiteWise User Guide</i>.
  Future<CreateComputationModelResponse> createComputationModel({
    required ComputationModelConfiguration computationModelConfiguration,
    required Map<String, ComputationModelDataBindingValue>
        computationModelDataBinding,
    required String computationModelName,
    String? clientToken,
    String? computationModelDescription,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'computationModelConfiguration': computationModelConfiguration,
      'computationModelDataBinding': computationModelDataBinding,
      'computationModelName': computationModelName,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (computationModelDescription != null)
        'computationModelDescription': computationModelDescription,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/computation-models',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return CreateComputationModelResponse.fromJson(response);
  }

  /// <important>
  /// The IoT SiteWise Monitor feature will no longer be open to new customers
  /// starting November 7, 2025. If you would like to use the IoT SiteWise
  /// Monitor feature, sign up prior to that date. Existing customers can
  /// continue to use the service as normal. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/appguide/iotsitewise-monitor-availability-change.html">IoT
  /// SiteWise Monitor availability change</a>.
  /// </important>
  /// Creates a dashboard in an IoT SiteWise Monitor project.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [dashboardDefinition] :
  /// The dashboard definition specified in a JSON literal.
  ///
  /// <ul>
  /// <li>
  /// IoT SiteWise Monitor (Classic) see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/create-dashboards-using-aws-cli.html">Create
  /// dashboards (CLI)</a>
  /// </li>
  /// <li>
  /// IoT SiteWise Monitor (AI-aware) see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/create-dashboards-ai-dashboard-cli.html">Create
  /// dashboards (CLI)</a>
  /// </li>
  /// </ul>
  /// in the <i>IoT SiteWise User Guide</i>
  ///
  /// Parameter [dashboardName] :
  /// A friendly name for the dashboard.
  ///
  /// Parameter [projectId] :
  /// The ID of the project in which to create the dashboard.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  ///
  /// Parameter [dashboardDescription] :
  /// A description for the dashboard.
  ///
  /// Parameter [tags] :
  /// A list of key-value pairs that contain metadata for the dashboard. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html">Tagging
  /// your IoT SiteWise resources</a> in the <i>IoT SiteWise User Guide</i>.
  Future<CreateDashboardResponse> createDashboard({
    required String dashboardDefinition,
    required String dashboardName,
    required String projectId,
    String? clientToken,
    String? dashboardDescription,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'dashboardDefinition': dashboardDefinition,
      'dashboardName': dashboardName,
      'projectId': projectId,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (dashboardDescription != null)
        'dashboardDescription': dashboardDescription,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/dashboards',
      hostPrefix: 'monitor.',
      exceptionFnMap: _exceptionFns,
    );
    return CreateDashboardResponse.fromJson(response);
  }

  /// Creates a dataset. Session and curated datasets are created in a
  /// workspace. A session dataset contains data segments of time series data,
  /// and a curated dataset curates data segments selected from source session
  /// datasets. A dataset that connects to an external datasource is created
  /// outside of a workspace.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [datasetName] :
  /// The name of the dataset.
  ///
  /// Parameter [datasetSource] :
  /// The data source for the dataset.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  ///
  /// Parameter [datasetConfig] :
  /// The configuration for the dataset.
  ///
  /// Parameter [datasetDescription] :
  /// A description about the dataset, and its functionality.
  ///
  /// Parameter [datasetId] :
  /// The ID of the dataset.
  ///
  /// Parameter [datasetType] :
  /// The type of dataset: a session dataset, a curated dataset, or a connection
  /// to an external datasource.
  ///
  /// Parameter [metadata] :
  /// The metadata for the dataset, provided as key-value pairs.
  ///
  /// Parameter [tags] :
  /// A list of key-value pairs that contain metadata for the access policy. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html">Tagging
  /// your IoT SiteWise resources</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace that contains the dataset. Required for session
  /// and curated datasets. Omit this field for datasets that connect to an
  /// external datasource.
  Future<CreateDatasetResponse> createDataset({
    required String datasetName,
    required DatasetSource datasetSource,
    String? clientToken,
    DatasetConfig? datasetConfig,
    String? datasetDescription,
    String? datasetId,
    DatasetTypeEnum? datasetType,
    Map<String, String>? metadata,
    Map<String, String>? tags,
    String? workspaceName,
  }) async {
    final $payload = <String, dynamic>{
      'datasetName': datasetName,
      'datasetSource': datasetSource,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (datasetConfig != null) 'datasetConfig': datasetConfig,
      if (datasetDescription != null) 'datasetDescription': datasetDescription,
      if (datasetId != null) 'datasetId': datasetId,
      if (datasetType != null) 'datasetType': datasetType.value,
      if (metadata != null) 'metadata': metadata,
      if (tags != null) 'tags': tags,
      if (workspaceName != null) 'workspaceName': workspaceName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/datasets',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return CreateDatasetResponse.fromJson(response);
  }

  /// Starts an asynchronous job that exports dataset and time-series data from
  /// a workspace to Amazon S3. The operation returns a jobId immediately; poll
  /// DescribeDatasetExportJob to track progress and ListDatasetExportJobs to
  /// enumerate a workspace's jobs.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [destinationS3Uri] :
  /// The S3 URI where output clips will be written.
  ///
  /// Parameter [errorReportLocation] :
  /// The location where the error report will be written on failure.
  ///
  /// Parameter [input] :
  /// The processing input source.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace in which to create the dataset export job.
  ///
  /// Parameter [clientToken] :
  /// A unique, case-sensitive identifier that you provide to ensure the
  /// idempotency of the request. The AWS SDKs and CLI populate this
  /// automatically.
  Future<CreateDatasetExportJobResponse> createDatasetExportJob({
    required String destinationS3Uri,
    required ExportErrorReportLocation errorReportLocation,
    required ProcessingInput input,
    required String workspaceName,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'destinationS3Uri': destinationS3Uri,
      'errorReportLocation': errorReportLocation,
      'input': input,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/dataset-export-jobs',
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return CreateDatasetExportJobResponse.fromJson(response);
  }

  /// Creates an asynchronous enrichment job to analyze time-series sensor data.
  /// The operation returns immediately with job details while processing
  /// continues in the background.
  /// <h2>Idempotency</h2>
  /// Include a clientToken to make the operation idempotent. If you submit the
  /// same request with the same token within the idempotency window, you
  /// receive the original job details without creating a duplicate.
  /// <h2>Prerequisites</h2>
  /// Before creating a job, ensure:
  ///
  /// <ul>
  /// <li>The workspace is in ACTIVE state (not being deleted)</li>
  /// <li>You have IAM permissions for the workspace, dataset, and time-series
  /// resources</li>
  /// <li>You have KMS Decrypt permission on the workspace's customer-managed
  /// encryption key</li>
  /// <li>No duplicate job (same workspace, dataset, property, and job type) is
  /// currently running</li>
  /// </ul> <h2>Workflow</h2> <ol>
  /// <li>Submit the job with configuration specifying which video data to
  /// analyze and the time range</li>
  /// <li>Capture the jobId from the response</li>
  /// <li>Use DescribeEnrichmentJob to monitor progress and check job
  /// status</li>
  /// <li>When status reaches a terminal state (COMPLETED, FAILED, TIMED_OUT,
  /// CANCELLED), check results</li>
  /// <li>For COMPLETED jobs, query IoT SiteWise for semantic search on video
  /// events</li> </ol> <h2>Error Handling</h2>
  /// <ul>
  /// <li>ConflictingOperationException: A duplicate job is already running for
  /// the same configuration</li>
  /// <li>InvalidRequestException: Invalid parameters (e.g., both timeSeriesId
  /// and propertyAlias specified)</li>
  /// <li>AccessDeniedException: Insufficient IAM or KMS permissions</li>
  /// <li>LimitExceededException: Too many concurrent jobs or requests</li>
  /// </ul>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [jobConfiguration] :
  /// Configuration defining the type of enrichment analysis to perform and
  /// which video data to analyze. Currently supports eventDetection for
  /// generating embeddings from video data for semantic search.
  ///
  /// Parameter [workspaceName] :
  /// The name of the IoT SiteWise workspace containing the video data to
  /// analyze.
  ///
  /// Parameter [clientToken] :
  /// Optional unique token that makes the operation idempotent. If you submit
  /// the same request with the same token within the idempotency window, the
  /// service returns the original job without creating a duplicate. Use a UUID
  /// or timestamp-based token for each unique request.
  Future<CreateEnrichmentJobResponse> createEnrichmentJob({
    required EnrichmentJobConfiguration jobConfiguration,
    required String workspaceName,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'jobConfiguration': jobConfiguration,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/enrichment-jobs',
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return CreateEnrichmentJobResponse.fromJson(response);
  }

  /// Creates a gateway, which is a virtual or edge device that delivers
  /// industrial data streams from local servers to IoT SiteWise. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/gateway-connector.html">Ingesting
  /// data using a gateway</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [gatewayName] :
  /// A unique name for the gateway.
  ///
  /// Parameter [gatewayPlatform] :
  /// The gateway's platform. You can only specify one platform in a gateway.
  ///
  /// Parameter [gatewayVersion] :
  /// The version of the gateway to create. Specify <code>3</code> to create an
  /// MQTT-enabled, V3 gateway and <code>2</code> to create a Classic streams,
  /// V2 gateway. If not specified, the default is <code>2</code> (Classic
  /// streams, V2 gateway).
  /// <note>
  /// When creating a V3 gateway (<code>gatewayVersion=3</code>) with the
  /// <code>GreengrassV2</code> platform, you must also specify the
  /// <code>coreDeviceOperatingSystem</code> parameter.
  /// </note>
  /// We recommend creating an MQTT-enabled gateway for self-hosted gateways and
  /// Siemens Industrial Edge gateways. For more information on gateway
  /// versions, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/gateways.html">Use
  /// Amazon Web Services IoT SiteWise Edge Edge gateways</a>.
  ///
  /// Parameter [tags] :
  /// A list of key-value pairs that contain metadata for the gateway. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html">Tagging
  /// your IoT SiteWise resources</a> in the <i>IoT SiteWise User Guide</i>.
  Future<CreateGatewayResponse> createGateway({
    required String gatewayName,
    required GatewayPlatform gatewayPlatform,
    String? gatewayVersion,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'gatewayName': gatewayName,
      'gatewayPlatform': gatewayPlatform,
      if (gatewayVersion != null) 'gatewayVersion': gatewayVersion,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/20200301/gateways',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return CreateGatewayResponse.fromJson(response);
  }

  /// Creates a new pipeline in the specified workspace. A pipeline defines a
  /// directed acyclic graph (DAG) of compute nodes, where each node references
  /// a task and can declare dependencies on other nodes. Cyclic dependencies
  /// are not allowed. Nodes without dependencies run in parallel, while nodes
  /// with dependencies wait for all upstream nodes to complete successfully
  /// before starting.
  ///
  /// You can set environment variables at the pipeline level that are shared
  /// across all compute nodes, and override them at the individual compute node
  /// level.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [computations] :
  /// The list of compute nodes that form the pipeline DAG. Each compute node
  /// references a task and can declare dependencies on other nodes.
  ///
  /// Parameter [pipelineName] :
  /// The name of the pipeline to create. Must be unique within the workspace.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace.
  ///
  /// Parameter [clientToken] :
  /// A unique, case-sensitive identifier that you provide to ensure the
  /// idempotency of the request. If you retry a request that completed
  /// successfully using the same client token, the server returns the cached
  /// result from the original successful request without performing the
  /// operation again.
  ///
  /// Parameter [description] :
  /// A description of the pipeline.
  ///
  /// Parameter [environmentVariables] :
  /// Environment variables shared across all compute nodes in the pipeline.
  /// Individual compute nodes can override these values with their own
  /// environment variables.
  ///
  /// Parameter [tags] :
  /// A list of key-value pairs that contain metadata for the pipeline. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html">Tagging
  /// your AWS IoT SiteWise resources</a> in the AWS IoT SiteWise User Guide.
  Future<CreatePipelineResponse> createPipeline({
    required List<ComputeNode> computations,
    required String pipelineName,
    required String workspaceName,
    String? clientToken,
    String? description,
    Map<String, String>? environmentVariables,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'computations': computations,
      'pipelineName': pipelineName,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (description != null) 'description': description,
      if (environmentVariables != null)
        'environmentVariables': environmentVariables,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/workspaces/${Uri.encodeComponent(workspaceName)}/pipelines',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return CreatePipelineResponse.fromJson(response);
  }

  /// <important>
  /// The IoT SiteWise Monitor feature will no longer be open to new customers
  /// starting November 7, 2025. If you would like to use the IoT SiteWise
  /// Monitor feature, sign up prior to that date. Existing customers can
  /// continue to use the service as normal. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/appguide/iotsitewise-monitor-availability-change.html">IoT
  /// SiteWise Monitor availability change</a>.
  /// </important>
  /// Creates a portal, which can contain projects and dashboards. IoT SiteWise
  /// Monitor uses IAM Identity Center or IAM to authenticate portal users and
  /// manage user permissions.
  /// <note>
  /// Before you can sign in to a new portal, you must add at least one identity
  /// to that portal. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/administer-portals.html#portal-change-admins">Adding
  /// or removing portal administrators</a> in the <i>IoT SiteWise User
  /// Guide</i>.
  /// </note>
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [portalContactEmail] :
  /// The Amazon Web Services administrator's contact email address.
  ///
  /// Parameter [portalName] :
  /// A friendly name for the portal.
  ///
  /// Parameter [roleArn] :
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of a service role that allows the portal's users to access your IoT
  /// SiteWise resources on your behalf. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/monitor-service-role.html">Using
  /// service roles for IoT SiteWise Monitor</a> in the <i>IoT SiteWise User
  /// Guide</i>.
  ///
  /// Parameter [alarms] :
  /// Contains the configuration information of an alarm created in an IoT
  /// SiteWise Monitor portal. You can use the alarm to monitor an asset
  /// property and get notified when the asset property value is outside a
  /// specified range. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/appguide/monitor-alarms.html">Monitoring
  /// with alarms</a> in the <i>IoT SiteWise Application Guide</i>.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  ///
  /// Parameter [notificationSenderEmail] :
  /// The email address that sends alarm notifications.
  /// <important>
  /// If you use the <a
  /// href="https://docs.aws.amazon.com/iotevents/latest/developerguide/lambda-support.html">IoT
  /// Events managed Lambda function</a> to manage your emails, you must <a
  /// href="https://docs.aws.amazon.com/ses/latest/DeveloperGuide/verify-email-addresses.html">verify
  /// the sender email address in Amazon SES</a>.
  /// </important>
  ///
  /// Parameter [portalAuthMode] :
  /// The service to use to authenticate users to the portal. Choose from the
  /// following options:
  ///
  /// <ul>
  /// <li>
  /// <code>SSO</code> – The portal uses IAM Identity Center to authenticate
  /// users and manage user permissions. Before you can create a portal that
  /// uses IAM Identity Center, you must enable IAM Identity Center. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/monitor-get-started.html#mon-gs-sso">Enabling
  /// IAM Identity Center</a> in the <i>IoT SiteWise User Guide</i>. This option
  /// is only available in Amazon Web Services Regions other than the China
  /// Regions.
  /// </li>
  /// <li>
  /// <code>IAM</code> – The portal uses Identity and Access Management to
  /// authenticate users and manage user permissions.
  /// </li>
  /// </ul>
  /// You can't change this value after you create a portal.
  ///
  /// Default: <code>SSO</code>
  ///
  /// Parameter [portalDescription] :
  /// A description for the portal.
  ///
  /// Parameter [portalLogoImageFile] :
  /// A logo image to display in the portal. Upload a square, high-resolution
  /// image. The image is displayed on a dark background.
  ///
  /// Parameter [portalType] :
  /// Define the type of portal. The value for IoT SiteWise Monitor (Classic) is
  /// <code>SITEWISE_PORTAL_V1</code>. The value for IoT SiteWise Monitor
  /// (AI-aware) is <code>SITEWISE_PORTAL_V2</code>.
  ///
  /// Parameter [portalTypeConfiguration] :
  /// The configuration entry associated with the specific portal type. The
  /// value for IoT SiteWise Monitor (Classic) is
  /// <code>SITEWISE_PORTAL_V1</code>. The value for IoT SiteWise Monitor
  /// (AI-aware) is <code>SITEWISE_PORTAL_V2</code>.
  ///
  /// Parameter [tags] :
  /// A list of key-value pairs that contain metadata for the portal. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html">Tagging
  /// your IoT SiteWise resources</a> in the <i>IoT SiteWise User Guide</i>.
  Future<CreatePortalResponse> createPortal({
    required String portalContactEmail,
    required String portalName,
    required String roleArn,
    Alarms? alarms,
    String? clientToken,
    String? notificationSenderEmail,
    AuthMode? portalAuthMode,
    String? portalDescription,
    ImageFile? portalLogoImageFile,
    PortalType? portalType,
    Map<String, PortalTypeEntry>? portalTypeConfiguration,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'portalContactEmail': portalContactEmail,
      'portalName': portalName,
      'roleArn': roleArn,
      if (alarms != null) 'alarms': alarms,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (notificationSenderEmail != null)
        'notificationSenderEmail': notificationSenderEmail,
      if (portalAuthMode != null) 'portalAuthMode': portalAuthMode.value,
      if (portalDescription != null) 'portalDescription': portalDescription,
      if (portalLogoImageFile != null)
        'portalLogoImageFile': portalLogoImageFile,
      if (portalType != null) 'portalType': portalType.value,
      if (portalTypeConfiguration != null)
        'portalTypeConfiguration': portalTypeConfiguration,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/portals',
      hostPrefix: 'monitor.',
      exceptionFnMap: _exceptionFns,
    );
    return CreatePortalResponse.fromJson(response);
  }

  /// <important>
  /// The IoT SiteWise Monitor feature will no longer be open to new customers
  /// starting November 7, 2025. If you would like to use the IoT SiteWise
  /// Monitor feature, sign up prior to that date. Existing customers can
  /// continue to use the service as normal. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/appguide/iotsitewise-monitor-availability-change.html">IoT
  /// SiteWise Monitor availability change</a>.
  /// </important>
  /// Creates a project in the specified portal.
  /// <note>
  /// Make sure that the project name and description don't contain confidential
  /// information.
  /// </note>
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [portalId] :
  /// The ID of the portal in which to create the project.
  ///
  /// Parameter [projectName] :
  /// A friendly name for the project.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  ///
  /// Parameter [projectDescription] :
  /// A description for the project.
  ///
  /// Parameter [tags] :
  /// A list of key-value pairs that contain metadata for the project. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html">Tagging
  /// your IoT SiteWise resources</a> in the <i>IoT SiteWise User Guide</i>.
  Future<CreateProjectResponse> createProject({
    required String portalId,
    required String projectName,
    String? clientToken,
    String? projectDescription,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'portalId': portalId,
      'projectName': projectName,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (projectDescription != null) 'projectDescription': projectDescription,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/projects',
      hostPrefix: 'monitor.',
      exceptionFnMap: _exceptionFns,
    );
    return CreateProjectResponse.fromJson(response);
  }

  /// Creates a new task in the specified workspace. A task defines a reusable
  /// containerized compute workload that can be referenced by one or more
  /// pipeline compute nodes.
  ///
  /// Specify a <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_ContainerTaskConfiguration.html"><code>containerTaskConfiguration</code></a>
  /// for custom container workloads with configurable ECR image, processing
  /// type, processing unit, and environment variables.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [taskConfiguration] :
  /// The task execution configuration. Specify a <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_ContainerTaskConfiguration.html">containerTaskConfiguration</a>
  /// for custom container workloads.
  ///
  /// Parameter [taskName] :
  /// The name of the task to create. Must be unique within the workspace.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace.
  ///
  /// Parameter [clientToken] :
  /// A unique, case-sensitive identifier that you provide to ensure the
  /// idempotency of the request. If you retry a request that completed
  /// successfully using the same client token, the server returns the cached
  /// result from the original successful request without performing the
  /// operation again.
  ///
  /// Parameter [description] :
  /// A description of the task.
  ///
  /// Parameter [tags] :
  /// A list of key-value pairs that contain metadata for the task. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html">Tagging
  /// your AWS IoT SiteWise resources</a> in the AWS IoT SiteWise User Guide.
  Future<CreateTaskResponse> createTask({
    required TaskConfiguration taskConfiguration,
    required String taskName,
    required String workspaceName,
    String? clientToken,
    String? description,
    Map<String, String>? tags,
  }) async {
    final $payload = <String, dynamic>{
      'taskConfiguration': taskConfiguration,
      'taskName': taskName,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (description != null) 'description': description,
      if (tags != null) 'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/workspaces/${Uri.encodeComponent(workspaceName)}/tasks',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return CreateTaskResponse.fromJson(response);
  }

  /// Creates a workspace in IoT SiteWise. A workspace isolates its resources,
  /// such as datasets, time series, pipelines, and tasks, and their data from
  /// other workspaces, and has its own quotas and throttling limits. You must
  /// specify an encryption configuration when you create a workspace. The
  /// operation returns immediately with the workspace in the
  /// <code>CREATING</code> state. Provisioning completes asynchronously, after
  /// which the workspace state is <code>ACTIVE</code>, or <code>FAILED</code>
  /// if provisioning doesn't complete.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [encryptionConfiguration] :
  /// The encryption configuration for the workspace.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace to create.
  ///
  /// Parameter [clientToken] :
  /// A unique, case-sensitive identifier that you provide to ensure that the
  /// request is idempotent. If you retry a request that completed successfully
  /// using the same client token, the retry succeeds without performing any
  /// further actions.
  ///
  /// Parameter [tags] :
  /// A list of key-value pairs that contain metadata for the workspace. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html">Tagging
  /// your IoT SiteWise resources</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [workspaceDescription] :
  /// A description for the workspace.
  Future<CreateWorkspaceResponse> createWorkspace({
    required WorkspaceEncryptionConfiguration encryptionConfiguration,
    required String workspaceName,
    String? clientToken,
    Map<String, String>? tags,
    String? workspaceDescription,
  }) async {
    final $payload = <String, dynamic>{
      'encryptionConfiguration': encryptionConfiguration,
      'workspaceName': workspaceName,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (tags != null) 'tags': tags,
      if (workspaceDescription != null)
        'workspaceDescription': workspaceDescription,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/workspaces',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return CreateWorkspaceResponse.fromJson(response);
  }

  /// Deletes an access policy that grants the specified identity access to the
  /// specified IoT SiteWise Monitor resource. You can use this operation to
  /// revoke access to an IoT SiteWise Monitor resource.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [accessPolicyId] :
  /// The ID of the access policy to be deleted.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  Future<void> deleteAccessPolicy({
    required String accessPolicyId,
    String? clientToken,
  }) async {
    final $query = <String, List<String>>{
      if (clientToken != null) 'clientToken': [clientToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/access-policies/${Uri.encodeComponent(accessPolicyId)}',
      queryParams: $query,
      hostPrefix: 'monitor.',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes an application by ID
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [id] :
  /// ID of the Application to delete
  ///
  /// Parameter [workspaceName] :
  /// Name of the workspace to associate with the underlying Application
  Future<void> deleteApplication({
    required String id,
    required String workspaceName,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/applications/${Uri.encodeComponent(id)}',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes an asset. This action can't be undone. For more information, see
  /// <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/delete-assets-and-models.html">Deleting
  /// assets and models</a> in the <i>IoT SiteWise User Guide</i>.
  /// <note>
  /// You can't delete an asset that's associated to another asset. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_DisassociateAssets.html">DisassociateAssets</a>.
  /// </note>
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetId] :
  /// The ID of the asset to delete. This can be either the actual ID in UUID
  /// format, or else <code>externalId:</code> followed by the external ID, if
  /// it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  Future<DeleteAssetResponse> deleteAsset({
    required String assetId,
    String? clientToken,
  }) async {
    final $query = <String, List<String>>{
      if (clientToken != null) 'clientToken': [clientToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/assets/${Uri.encodeComponent(assetId)}',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteAssetResponse.fromJson(response);
  }

  /// Deletes an asset model. This action can't be undone. You must delete all
  /// assets created from an asset model before you can delete the model. Also,
  /// you can't delete an asset model if a parent asset model exists that
  /// contains a property formula expression that depends on the asset model
  /// that you want to delete. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/delete-assets-and-models.html">Deleting
  /// assets and models</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [PreconditionFailedException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetModelId] :
  /// The ID of the asset model to delete. This can be either the actual ID in
  /// UUID format, or else <code>externalId:</code> followed by the external ID,
  /// if it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  ///
  /// Parameter [ifMatch] :
  /// The expected current entity tag (ETag) for the asset model’s latest or
  /// active version (specified using <code>matchForVersionType</code>). The
  /// delete request is rejected if the tag does not match the latest or active
  /// version's current entity tag. See <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/opt-locking-for-model.html">Optimistic
  /// locking for asset model writes</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [ifNoneMatch] :
  /// Accepts <b>*</b> to reject the delete request if an active version
  /// (specified using <code>matchForVersionType</code> as <code>ACTIVE</code>)
  /// already exists for the asset model.
  ///
  /// Parameter [matchForVersionType] :
  /// Specifies the asset model version type (<code>LATEST</code> or
  /// <code>ACTIVE</code>) used in conjunction with <code>If-Match</code> or
  /// <code>If-None-Match</code> headers to determine the target ETag for the
  /// delete operation.
  Future<DeleteAssetModelResponse> deleteAssetModel({
    required String assetModelId,
    String? clientToken,
    String? ifMatch,
    String? ifNoneMatch,
    AssetModelVersionType? matchForVersionType,
  }) async {
    final headers = <String, String>{
      if (ifMatch != null) 'If-Match': ifMatch.toString(),
      if (ifNoneMatch != null) 'If-None-Match': ifNoneMatch.toString(),
      if (matchForVersionType != null)
        'Match-For-Version-Type': matchForVersionType.value,
    };
    final $query = <String, List<String>>{
      if (clientToken != null) 'clientToken': [clientToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/asset-models/${Uri.encodeComponent(assetModelId)}',
      queryParams: $query,
      headers: headers,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteAssetModelResponse.fromJson(response);
  }

  /// Deletes a composite model. This action can't be undone. You must delete
  /// all assets created from a composite model before you can delete the model.
  /// Also, you can't delete a composite model if a parent asset model exists
  /// that contains a property formula expression that depends on the asset
  /// model that you want to delete. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/delete-assets-and-models.html">Deleting
  /// assets and models</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [PreconditionFailedException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetModelCompositeModelId] :
  /// The ID of a composite model on this asset model.
  ///
  /// Parameter [assetModelId] :
  /// The ID of the asset model, in UUID format.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  ///
  /// Parameter [ifMatch] :
  /// The expected current entity tag (ETag) for the asset model’s latest or
  /// active version (specified using <code>matchForVersionType</code>). The
  /// delete request is rejected if the tag does not match the latest or active
  /// version's current entity tag. See <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/opt-locking-for-model.html">Optimistic
  /// locking for asset model writes</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [ifNoneMatch] :
  /// Accepts <b>*</b> to reject the delete request if an active version
  /// (specified using <code>matchForVersionType</code> as <code>ACTIVE</code>)
  /// already exists for the asset model.
  ///
  /// Parameter [matchForVersionType] :
  /// Specifies the asset model version type (<code>LATEST</code> or
  /// <code>ACTIVE</code>) used in conjunction with <code>If-Match</code> or
  /// <code>If-None-Match</code> headers to determine the target ETag for the
  /// delete operation.
  Future<DeleteAssetModelCompositeModelResponse>
      deleteAssetModelCompositeModel({
    required String assetModelCompositeModelId,
    required String assetModelId,
    String? clientToken,
    String? ifMatch,
    String? ifNoneMatch,
    AssetModelVersionType? matchForVersionType,
  }) async {
    final headers = <String, String>{
      if (ifMatch != null) 'If-Match': ifMatch.toString(),
      if (ifNoneMatch != null) 'If-None-Match': ifNoneMatch.toString(),
      if (matchForVersionType != null)
        'Match-For-Version-Type': matchForVersionType.value,
    };
    final $query = <String, List<String>>{
      if (clientToken != null) 'clientToken': [clientToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/asset-models/${Uri.encodeComponent(assetModelId)}/composite-models/${Uri.encodeComponent(assetModelCompositeModelId)}',
      queryParams: $query,
      headers: headers,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteAssetModelCompositeModelResponse.fromJson(response);
  }

  /// Deletes an interface relationship between an asset model and an interface
  /// asset model.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetModelId] :
  /// The ID of the asset model. This can be either the actual ID in UUID
  /// format, or else externalId: followed by the external ID.
  ///
  /// Parameter [interfaceAssetModelId] :
  /// The ID of the interface asset model. This can be either the actual ID in
  /// UUID format, or else externalId: followed by the external ID.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  Future<DeleteAssetModelInterfaceRelationshipResponse>
      deleteAssetModelInterfaceRelationship({
    required String assetModelId,
    required String interfaceAssetModelId,
    String? clientToken,
  }) async {
    final $query = <String, List<String>>{
      if (clientToken != null) 'clientToken': [clientToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/asset-models/${Uri.encodeComponent(assetModelId)}/interface/${Uri.encodeComponent(interfaceAssetModelId)}/asset-model-interface-relationship',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteAssetModelInterfaceRelationshipResponse.fromJson(response);
  }

  /// Deletes a computation model. This action can't be undone.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [computationModelId] :
  /// The ID of the computation model.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  Future<DeleteComputationModelResponse> deleteComputationModel({
    required String computationModelId,
    String? clientToken,
  }) async {
    final $query = <String, List<String>>{
      if (clientToken != null) 'clientToken': [clientToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/computation-models/${Uri.encodeComponent(computationModelId)}',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteComputationModelResponse.fromJson(response);
  }

  /// Deletes a dashboard from IoT SiteWise Monitor.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [dashboardId] :
  /// The ID of the dashboard to delete.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  Future<void> deleteDashboard({
    required String dashboardId,
    String? clientToken,
  }) async {
    final $query = <String, List<String>>{
      if (clientToken != null) 'clientToken': [clientToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/dashboards/${Uri.encodeComponent(dashboardId)}',
      queryParams: $query,
      hostPrefix: 'monitor.',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes a dataset. This can't be undone. Deleting a session dataset also
  /// deletes the underlying time series data in the session. You can't delete a
  /// session dataset while a curated dataset references its data segments.
  /// First delete the curated dataset or disassociate the data segments.
  /// Deleting a curated dataset doesn't delete the underlying data in the
  /// source session datasets.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [datasetId] :
  /// The ID of the dataset.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace that contains the dataset.
  Future<DeleteDatasetResponse> deleteDataset({
    required String datasetId,
    String? clientToken,
    String? workspaceName,
  }) async {
    final $query = <String, List<String>>{
      if (clientToken != null) 'clientToken': [clientToken],
      if (workspaceName != null) 'workspaceName': [workspaceName],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/datasets/${Uri.encodeComponent(datasetId)}',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteDatasetResponse.fromJson(response);
  }

  /// Deletes a gateway from IoT SiteWise. When you delete a gateway, some of
  /// the gateway's files remain in your gateway's file system.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [gatewayId] :
  /// The ID of the gateway to delete.
  Future<void> deleteGateway({
    required String gatewayId,
  }) async {
    await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/20200301/gateways/${Uri.encodeComponent(gatewayId)}',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes a pipeline from the specified workspace. A pipeline cannot be
  /// deleted if it has any active executions. Wait for all executions to
  /// complete before attempting to delete the pipeline, or use <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_CancelPipelineExecution.html">CancelPipelineExecution</a>
  /// to stop a running execution.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [pipelineName] :
  /// The name of the pipeline to delete.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace.
  Future<DeletePipelineResponse> deletePipeline({
    required String pipelineName,
    required String workspaceName,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/pipelines/${Uri.encodeComponent(pipelineName)}',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DeletePipelineResponse.fromJson(response);
  }

  /// Deletes a portal from IoT SiteWise Monitor.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [portalId] :
  /// The ID of the portal to delete.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  Future<DeletePortalResponse> deletePortal({
    required String portalId,
    String? clientToken,
  }) async {
    final $query = <String, List<String>>{
      if (clientToken != null) 'clientToken': [clientToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/portals/${Uri.encodeComponent(portalId)}',
      queryParams: $query,
      hostPrefix: 'monitor.',
      exceptionFnMap: _exceptionFns,
    );
    return DeletePortalResponse.fromJson(response);
  }

  /// Deletes a project from IoT SiteWise Monitor.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [projectId] :
  /// The ID of the project.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  Future<void> deleteProject({
    required String projectId,
    String? clientToken,
  }) async {
    final $query = <String, List<String>>{
      if (clientToken != null) 'clientToken': [clientToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/projects/${Uri.encodeComponent(projectId)}',
      queryParams: $query,
      hostPrefix: 'monitor.',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes a task from the specified workspace. A task cannot be deleted if
  /// it is currently referenced by any existing pipeline. Remove the task from
  /// all pipelines before attempting to delete it.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [taskName] :
  /// The name of the task to delete.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace.
  Future<DeleteTaskResponse> deleteTask({
    required String taskName,
    required String workspaceName,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/tasks/${Uri.encodeComponent(taskName)}',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteTaskResponse.fromJson(response);
  }

  /// Deletes a time series (data stream). If you delete a time series that's
  /// associated with an asset property, the asset property still exists, but
  /// the time series will no longer be associated with this asset property. You
  /// can't delete a time series until all of its data segments have been
  /// deleted from session datasets.
  ///
  /// To identify a time series, do one of the following:
  ///
  /// <ul>
  /// <li>
  /// If the time series isn't associated with an asset property, specify the
  /// <code>alias</code> of the time series.
  /// </li>
  /// <li>
  /// If the time series is associated with an asset property, specify one of
  /// the following:
  ///
  /// <ul>
  /// <li>
  /// The <code>alias</code> of the time series.
  /// </li>
  /// <li>
  /// The <code>assetId</code> and <code>propertyId</code> that identifies the
  /// asset property.
  /// </li>
  /// </ul> </li>
  /// </ul>
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [alias] :
  /// The alias that identifies the time series.
  ///
  /// Parameter [assetId] :
  /// The ID of the asset in which the asset property was created. This can be
  /// either the actual ID in UUID format, or else <code>externalId:</code>
  /// followed by the external ID, if it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  ///
  /// Parameter [propertyId] :
  /// The ID of the asset property. This can be either the actual ID in UUID
  /// format, or else <code>externalId:</code> followed by the external ID, if
  /// it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace.
  Future<void> deleteTimeSeries({
    String? alias,
    String? assetId,
    String? clientToken,
    String? propertyId,
    String? workspaceName,
  }) async {
    final $query = <String, List<String>>{
      if (alias != null) 'alias': [alias],
      if (assetId != null) 'assetId': [assetId],
      if (propertyId != null) 'propertyId': [propertyId],
      if (workspaceName != null) 'workspaceName': [workspaceName],
    };
    final $payload = <String, dynamic>{
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/timeseries/delete',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Deletes a workspace. Before you delete a workspace, you must delete all
  /// resources contained in or associated with the workspace, such as datasets,
  /// time series, pipelines, and tasks.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace to delete.
  ///
  /// Parameter [clientToken] :
  /// A unique, case-sensitive identifier that you provide to ensure that the
  /// request is idempotent. If you retry a request that completed successfully
  /// using the same client token, the retry succeeds without performing any
  /// further actions.
  Future<DeleteWorkspaceResponse> deleteWorkspace({
    required String workspaceName,
    String? clientToken,
  }) async {
    final $query = <String, List<String>>{
      if (clientToken != null) 'clientToken': [clientToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/workspaces/${Uri.encodeComponent(workspaceName)}',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DeleteWorkspaceResponse.fromJson(response);
  }

  /// Describes an access policy, which specifies an identity's access to an IoT
  /// SiteWise Monitor portal or project.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [accessPolicyId] :
  /// The ID of the access policy.
  Future<DescribeAccessPolicyResponse> describeAccessPolicy({
    required String accessPolicyId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/access-policies/${Uri.encodeComponent(accessPolicyId)}',
      hostPrefix: 'monitor.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeAccessPolicyResponse.fromJson(response);
  }

  /// Retrieves information about an action.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [actionId] :
  /// The ID of the action.
  Future<DescribeActionResponse> describeAction({
    required String actionId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/actions/${Uri.encodeComponent(actionId)}',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeActionResponse.fromJson(response);
  }

  /// Retrieves Application details based on the ID
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [id] :
  /// ID of the Application
  ///
  /// Parameter [workspaceName] :
  /// Name of the workspace to associate with the underlying Application
  Future<DescribeApplicationResponse> describeApplication({
    required String id,
    required String workspaceName,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/applications/${Uri.encodeComponent(id)}',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeApplicationResponse.fromJson(response);
  }

  /// Retrieves information about an asset.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetId] :
  /// The ID of the asset. This can be either the actual ID in UUID format, or
  /// else <code>externalId:</code> followed by the external ID, if it has one.
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [excludeProperties] :
  /// Whether or not to exclude asset properties from the response.
  Future<DescribeAssetResponse> describeAsset({
    required String assetId,
    bool? excludeProperties,
  }) async {
    final $query = <String, List<String>>{
      if (excludeProperties != null)
        'excludeProperties': [excludeProperties.toString()],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/assets/${Uri.encodeComponent(assetId)}',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeAssetResponse.fromJson(response);
  }

  /// Retrieves information about an asset composite model (also known as an
  /// asset component). An <code>AssetCompositeModel</code> is an instance of an
  /// <code>AssetModelCompositeModel</code>. If you want to see information
  /// about the model this is based on, call <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_DescribeAssetModelCompositeModel.html">DescribeAssetModelCompositeModel</a>.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetCompositeModelId] :
  /// The ID of a composite model on this asset. This can be either the actual
  /// ID in UUID format, or else <code>externalId:</code> followed by the
  /// external ID, if it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [assetId] :
  /// The ID of the asset. This can be either the actual ID in UUID format, or
  /// else <code>externalId:</code> followed by the external ID, if it has one.
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  Future<DescribeAssetCompositeModelResponse> describeAssetCompositeModel({
    required String assetCompositeModelId,
    required String assetId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/assets/${Uri.encodeComponent(assetId)}/composite-models/${Uri.encodeComponent(assetCompositeModelId)}',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeAssetCompositeModelResponse.fromJson(response);
  }

  /// Retrieves information about an asset model. This includes details about
  /// the asset model's properties, hierarchies, composite models, and any
  /// interface relationships if the asset model implements interfaces.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetModelId] :
  /// The ID of the asset model. This can be either the actual ID in UUID
  /// format, or else <code>externalId:</code> followed by the external ID, if
  /// it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [assetModelVersion] :
  /// The version alias that specifies the latest or active version of the asset
  /// model. The details are returned in the response. The default value is
  /// <code>LATEST</code>. See <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/model-active-version.html">
  /// Asset model versions</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [excludeProperties] :
  /// Whether or not to exclude asset model properties from the response.
  Future<DescribeAssetModelResponse> describeAssetModel({
    required String assetModelId,
    String? assetModelVersion,
    bool? excludeProperties,
  }) async {
    final $query = <String, List<String>>{
      if (assetModelVersion != null) 'assetModelVersion': [assetModelVersion],
      if (excludeProperties != null)
        'excludeProperties': [excludeProperties.toString()],
    };
    final response = await _protocol.sendRaw(
      payload: null,
      method: 'GET',
      requestUri: '/asset-models/${Uri.encodeComponent(assetModelId)}',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    final $json = await _s.jsonFromResponse(response);
    return DescribeAssetModelResponse(
      assetModelArn: ($json['assetModelArn'] as String?) ?? '',
      assetModelCreationDate:
          nonNullableTimeStampFromJson($json['assetModelCreationDate'] ?? 0),
      assetModelDescription: ($json['assetModelDescription'] as String?) ?? '',
      assetModelHierarchies: (($json['assetModelHierarchies'] as List?) ??
              const [])
          .nonNulls
          .map((e) => AssetModelHierarchy.fromJson(e as Map<String, dynamic>))
          .toList(),
      assetModelId: ($json['assetModelId'] as String?) ?? '',
      assetModelLastUpdateDate:
          nonNullableTimeStampFromJson($json['assetModelLastUpdateDate'] ?? 0),
      assetModelName: ($json['assetModelName'] as String?) ?? '',
      assetModelProperties: (($json['assetModelProperties'] as List?) ??
              const [])
          .nonNulls
          .map((e) => AssetModelProperty.fromJson(e as Map<String, dynamic>))
          .toList(),
      assetModelStatus: AssetModelStatus.fromJson(
          ($json['assetModelStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      assetModelCompositeModelSummaries:
          ($json['assetModelCompositeModelSummaries'] as List?)
              ?.nonNulls
              .map((e) => AssetModelCompositeModelSummary.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      assetModelCompositeModels: ($json['assetModelCompositeModels'] as List?)
          ?.nonNulls
          .map((e) =>
              AssetModelCompositeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      assetModelExternalId: $json['assetModelExternalId'] as String?,
      assetModelType:
          ($json['assetModelType'] as String?)?.let(AssetModelType.fromString),
      assetModelVersion: $json['assetModelVersion'] as String?,
      interfaceDetails: ($json['interfaceDetails'] as List?)
          ?.nonNulls
          .map((e) => InterfaceRelationship.fromJson(e as Map<String, dynamic>))
          .toList(),
      eTag: _s.extractHeaderStringValue(response.headers, 'ETag'),
    );
  }

  /// Retrieves information about an asset model composite model (also known as
  /// an asset model component). For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/custom-composite-models.html">Custom
  /// composite models (Components)</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetModelCompositeModelId] :
  /// The ID of a composite model on this asset model. This can be either the
  /// actual ID in UUID format, or else <code>externalId:</code> followed by the
  /// external ID, if it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [assetModelId] :
  /// The ID of the asset model. This can be either the actual ID in UUID
  /// format, or else <code>externalId:</code> followed by the external ID, if
  /// it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [assetModelVersion] :
  /// The version alias that specifies the latest or active version of the asset
  /// model. The details are returned in the response. The default value is
  /// <code>LATEST</code>. See <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/model-active-version.html">
  /// Asset model versions</a> in the <i>IoT SiteWise User Guide</i>.
  Future<DescribeAssetModelCompositeModelResponse>
      describeAssetModelCompositeModel({
    required String assetModelCompositeModelId,
    required String assetModelId,
    String? assetModelVersion,
  }) async {
    final $query = <String, List<String>>{
      if (assetModelVersion != null) 'assetModelVersion': [assetModelVersion],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/asset-models/${Uri.encodeComponent(assetModelId)}/composite-models/${Uri.encodeComponent(assetModelCompositeModelId)}',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeAssetModelCompositeModelResponse.fromJson(response);
  }

  /// Retrieves information about an interface relationship between an asset
  /// model and an interface asset model.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetModelId] :
  /// The ID of the asset model. This can be either the actual ID in UUID
  /// format, or else externalId: followed by the external ID.
  ///
  /// Parameter [interfaceAssetModelId] :
  /// The ID of the interface asset model. This can be either the actual ID in
  /// UUID format, or else externalId: followed by the external ID.
  Future<DescribeAssetModelInterfaceRelationshipResponse>
      describeAssetModelInterfaceRelationship({
    required String assetModelId,
    required String interfaceAssetModelId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/asset-models/${Uri.encodeComponent(assetModelId)}/interface/${Uri.encodeComponent(interfaceAssetModelId)}/asset-model-interface-relationship',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeAssetModelInterfaceRelationshipResponse.fromJson(response);
  }

  /// Retrieves information about an asset property.
  /// <note>
  /// When you call this operation for an attribute property, this response
  /// includes the default attribute value that you define in the asset model.
  /// If you update the default value in the model, this operation's response
  /// includes the new default value.
  /// </note>
  /// This operation doesn't return the value of the asset property. To get the
  /// value of an asset property, use <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_GetAssetPropertyValue.html">GetAssetPropertyValue</a>.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetId] :
  /// The ID of the asset. This can be either the actual ID in UUID format, or
  /// else <code>externalId:</code> followed by the external ID, if it has one.
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [propertyId] :
  /// The ID of the asset property. This can be either the actual ID in UUID
  /// format, or else <code>externalId:</code> followed by the external ID, if
  /// it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  Future<DescribeAssetPropertyResponse> describeAssetProperty({
    required String assetId,
    required String propertyId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/assets/${Uri.encodeComponent(assetId)}/properties/${Uri.encodeComponent(propertyId)}',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeAssetPropertyResponse.fromJson(response);
  }

  /// Retrieves information about a bulk import job request. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/DescribeBulkImportJob.html">Describe
  /// a bulk import job (CLI)</a> in the <i>Amazon Simple Storage Service User
  /// Guide</i>.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [jobId] :
  /// The ID of the job.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace.
  Future<DescribeBulkImportJobResponse> describeBulkImportJob({
    required String jobId,
    String? workspaceName,
  }) async {
    final $query = <String, List<String>>{
      if (workspaceName != null) 'workspaceName': [workspaceName],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/jobs/${Uri.encodeComponent(jobId)}',
      queryParams: $query,
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeBulkImportJobResponse.fromJson(response);
  }

  /// Retrieves information about a computation model.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [computationModelId] :
  /// The ID of the computation model.
  ///
  /// Parameter [computationModelVersion] :
  /// The version of the computation model.
  Future<DescribeComputationModelResponse> describeComputationModel({
    required String computationModelId,
    String? computationModelVersion,
  }) async {
    final $query = <String, List<String>>{
      if (computationModelVersion != null)
        'computationModelVersion': [computationModelVersion],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/computation-models/${Uri.encodeComponent(computationModelId)}',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeComputationModelResponse.fromJson(response);
  }

  /// Retrieves information about the execution summary of a computation model.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [computationModelId] :
  /// The ID of the computation model.
  ///
  /// Parameter [resolveToResourceId] :
  /// The ID of the resolved resource.
  ///
  /// Parameter [resolveToResourceType] :
  /// The type of the resolved resource.
  Future<DescribeComputationModelExecutionSummaryResponse>
      describeComputationModelExecutionSummary({
    required String computationModelId,
    String? resolveToResourceId,
    ResolveToResourceType? resolveToResourceType,
  }) async {
    final $query = <String, List<String>>{
      if (resolveToResourceId != null)
        'resolveToResourceId': [resolveToResourceId],
      if (resolveToResourceType != null)
        'resolveToResourceType': [resolveToResourceType.value],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/computation-models/${Uri.encodeComponent(computationModelId)}/execution-summary',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeComputationModelExecutionSummaryResponse.fromJson(response);
  }

  /// Retrieves information about a dashboard.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [dashboardId] :
  /// The ID of the dashboard.
  Future<DescribeDashboardResponse> describeDashboard({
    required String dashboardId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/dashboards/${Uri.encodeComponent(dashboardId)}',
      hostPrefix: 'monitor.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeDashboardResponse.fromJson(response);
  }

  /// Retrieves information about a dataset.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [datasetId] :
  /// The ID of the dataset.
  ///
  /// Parameter [datasetVersion] :
  /// The version of the dataset.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace that contains the dataset.
  Future<DescribeDatasetResponse> describeDataset({
    required String datasetId,
    String? datasetVersion,
    String? workspaceName,
  }) async {
    final $query = <String, List<String>>{
      if (datasetVersion != null) 'datasetVersion': [datasetVersion],
      if (workspaceName != null) 'workspaceName': [workspaceName],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/datasets/${Uri.encodeComponent(datasetId)}',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeDatasetResponse.fromJson(response);
  }

  /// Retrieves information about a dataset export job.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [jobId] :
  /// The unique identifier for the dataset export job.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace that contains the dataset export job.
  Future<DescribeDatasetExportJobResponse> describeDatasetExportJob({
    required String jobId,
    required String workspaceName,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/dataset-export-jobs/${Uri.encodeComponent(jobId)}',
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeDatasetExportJobResponse.fromJson(response);
  }

  /// Retrieves information about the default encryption configuration for the
  /// Amazon Web Services account in the default or specified Region. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/key-management.html">Key
  /// management</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  Future<DescribeDefaultEncryptionConfigurationResponse>
      describeDefaultEncryptionConfiguration() async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/configuration/account/encryption',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeDefaultEncryptionConfigurationResponse.fromJson(response);
  }

  /// Retrieves detailed information about a specific enrichment job, including
  /// its current status, configuration, and timestamps.
  /// <h2>Use Cases</h2>
  /// <ul>
  /// <li>Monitor job progress by checking status updates with
  /// DescribeEnrichmentJob</li>
  /// <li>Retrieve the complete job configuration submitted during creation</li>
  /// <li>Debug failed jobs by examining the failureMessage field</li>
  /// <li>Track job lifecycle with creation, update, completion, and
  /// cancellation timestamps</li>
  /// </ul> <h2>Status Monitoring</h2>
  /// Jobs progress through statuses: PENDING → RUNNING → terminal state
  ///
  /// Terminal states:
  ///
  /// <ul>
  /// <li>COMPLETED: Job finished successfully; query IoT SiteWise for semantic
  /// search results</li>
  /// <li>FAILED: Job encountered an error; check failureMessage for
  /// details</li>
  /// <li>TIMED_OUT: Job exceeded maximum processing time</li>
  /// <li>CANCELLED: Job was cancelled via CancelEnrichmentJob</li>
  /// </ul> <h2>Response Fields</h2>
  /// The response includes:
  ///
  /// <ul>
  /// <li>Current job status and type</li>
  /// <li>Full job configuration as originally submitted</li>
  /// <li>Lifecycle timestamps (created, updated, completed, cancelled)</li>
  /// <li>Failure details if status is FAILED</li>
  /// </ul>
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [jobId] :
  /// The unique identifier of the enrichment job to retrieve. This is the jobId
  /// returned by CreateEnrichmentJob.
  ///
  /// Parameter [workspaceName] :
  /// The name of the IoT SiteWise workspace containing the enrichment job.
  Future<DescribeEnrichmentJobResponse> describeEnrichmentJob({
    required String jobId,
    required String workspaceName,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/enrichment-jobs/${Uri.encodeComponent(jobId)}',
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeEnrichmentJobResponse.fromJson(response);
  }

  /// Retrieves information about the execution.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [executionId] :
  /// The ID of the execution.
  Future<DescribeExecutionResponse> describeExecution({
    required String executionId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/executions/${Uri.encodeComponent(executionId)}',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeExecutionResponse.fromJson(response);
  }

  /// Retrieves information about a gateway.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [gatewayId] :
  /// The ID of the gateway device.
  Future<DescribeGatewayResponse> describeGateway({
    required String gatewayId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/20200301/gateways/${Uri.encodeComponent(gatewayId)}',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeGatewayResponse.fromJson(response);
  }

  /// Each gateway capability defines data sources for a gateway. This is the
  /// namespace of the gateway capability.
  ///
  /// . The namespace follows the format
  /// <code>service:capability:version</code>, where:
  ///
  /// <ul>
  /// <li>
  /// <code>service</code> - The service providing the capability, or
  /// <code>iotsitewise</code>.
  /// </li>
  /// <li>
  /// <code>capability</code> - The specific capability type. Options include:
  /// <code>opcuacollector</code> for the OPC UA data source collector, or
  /// <code>publisher</code> for data publisher capability.
  /// </li>
  /// <li>
  /// <code>version</code> - The version number of the capability. Option
  /// include <code>2</code> for Classic streams, V2 gateways, and
  /// <code>3</code> for MQTT-enabled, V3 gateways.
  /// </li>
  /// </ul>
  /// After updating a capability configuration, the sync status becomes
  /// <code>OUT_OF_SYNC</code> until the gateway processes the configuration.Use
  /// <code>DescribeGatewayCapabilityConfiguration</code> to check the sync
  /// status and verify the configuration was applied.
  ///
  /// A gateway can have multiple capability configurations with different
  /// namespaces.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [capabilityNamespace] :
  /// The namespace of the capability configuration. For example, if you
  /// configure OPC UA sources for an MQTT-enabled gateway, your OPC-UA
  /// capability configuration has the namespace
  /// <code>iotsitewise:opcuacollector:3</code>.
  ///
  /// Parameter [gatewayId] :
  /// The ID of the gateway that defines the capability configuration.
  Future<DescribeGatewayCapabilityConfigurationResponse>
      describeGatewayCapabilityConfiguration({
    required String capabilityNamespace,
    required String gatewayId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/20200301/gateways/${Uri.encodeComponent(gatewayId)}/capability/${Uri.encodeComponent(capabilityNamespace)}',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeGatewayCapabilityConfigurationResponse.fromJson(response);
  }

  /// Retrieves the current IoT SiteWise logging options.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace.
  Future<DescribeLoggingOptionsResponse> describeLoggingOptions({
    String? workspaceName,
  }) async {
    final $query = <String, List<String>>{
      if (workspaceName != null) 'workspaceName': [workspaceName],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/logging',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeLoggingOptionsResponse.fromJson(response);
  }

  /// Retrieves detailed information about a specific pipeline in a workspace.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [pipelineName] :
  /// The name of the pipeline.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace.
  ///
  /// Parameter [pipelineVersion] :
  /// The version number of the pipeline to retrieve. If not specified, returns
  /// the latest version.
  Future<DescribePipelineResponse> describePipeline({
    required String pipelineName,
    required String workspaceName,
    String? pipelineVersion,
  }) async {
    final $query = <String, List<String>>{
      if (pipelineVersion != null) 'version': [pipelineVersion],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/pipelines/${Uri.encodeComponent(pipelineName)}',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribePipelineResponse.fromJson(response);
  }

  /// Retrieves detailed information about a specific pipeline execution,
  /// including the overall execution status and the status of each individual
  /// compute node. Use this operation to monitor execution progress and inspect
  /// per-node results, environment variables, and error details.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [pipelineExecutionId] :
  /// The unique identifier of the pipeline execution.
  ///
  /// Parameter [pipelineName] :
  /// The name of the pipeline.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of compute nodes to return per request. This is an
  /// upper bound; the actual number of results may be less. Default: 50.
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<DescribePipelineExecutionResponse> describePipelineExecution({
    required String pipelineExecutionId,
    required String pipelineName,
    required String workspaceName,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/pipelines/${Uri.encodeComponent(pipelineName)}/executions/${Uri.encodeComponent(pipelineExecutionId)}',
      queryParams: $query,
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribePipelineExecutionResponse.fromJson(response);
  }

  /// Retrieves information about a portal.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [portalId] :
  /// The ID of the portal.
  Future<DescribePortalResponse> describePortal({
    required String portalId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/portals/${Uri.encodeComponent(portalId)}',
      hostPrefix: 'monitor.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribePortalResponse.fromJson(response);
  }

  /// Retrieves information about a project.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [projectId] :
  /// The ID of the project.
  Future<DescribeProjectResponse> describeProject({
    required String projectId,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/projects/${Uri.encodeComponent(projectId)}',
      hostPrefix: 'monitor.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeProjectResponse.fromJson(response);
  }

  /// Retrieves information about a query, including its status.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [queryId] :
  /// The unique identifier for the query execution.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace associated with the query.
  Future<DescribeQueryResponse> describeQuery({
    required String queryId,
    required String workspaceName,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/queries/${Uri.encodeComponent(queryId)}',
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeQueryResponse.fromJson(response);
  }

  /// Returns the current status and metadata of a single search, including the
  /// query that was submitted, the search type, and — when the search has
  /// failed — the reason. Use this to poll a search started with
  /// <code>StartSearch</code> until it reaches a terminal status
  /// (<code>SUCCEEDED</code> or <code>FAILED</code>).
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [searchId] :
  /// The identifier of the search to describe.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace the search belongs to.
  Future<DescribeSearchResponse> describeSearch({
    required String searchId,
    required String workspaceName,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/searches/${Uri.encodeComponent(searchId)}',
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeSearchResponse.fromJson(response);
  }

  /// Retrieves information about the storage configuration for IoT SiteWise.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  Future<DescribeStorageConfigurationResponse>
      describeStorageConfiguration() async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/configuration/account/storage',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeStorageConfigurationResponse.fromJson(response);
  }

  /// Retrieves detailed information about a specific task in a workspace.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [taskName] :
  /// The name of the task.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace.
  ///
  /// Parameter [taskVersion] :
  /// The version number of the task to retrieve. If not specified, returns the
  /// latest version.
  Future<DescribeTaskResponse> describeTask({
    required String taskName,
    required String workspaceName,
    String? taskVersion,
  }) async {
    final $query = <String, List<String>>{
      if (taskVersion != null) 'version': [taskVersion],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/tasks/${Uri.encodeComponent(taskName)}',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeTaskResponse.fromJson(response);
  }

  /// Retrieves information about a time series (data stream).
  ///
  /// To identify a time series, do one of the following:
  ///
  /// <ul>
  /// <li>
  /// If the time series isn't associated with an asset property, specify the
  /// <code>alias</code> of the time series.
  /// </li>
  /// <li>
  /// If the time series is associated with an asset property, specify one of
  /// the following:
  ///
  /// <ul>
  /// <li>
  /// The <code>alias</code> of the time series.
  /// </li>
  /// <li>
  /// The <code>assetId</code> and <code>propertyId</code> that identifies the
  /// asset property.
  /// </li>
  /// </ul> </li>
  /// </ul>
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [alias] :
  /// The alias that identifies the time series.
  ///
  /// Parameter [assetId] :
  /// The ID of the asset in which the asset property was created. This can be
  /// either the actual ID in UUID format, or else <code>externalId:</code>
  /// followed by the external ID, if it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [propertyId] :
  /// The ID of the asset property. This can be either the actual ID in UUID
  /// format, or else <code>externalId:</code> followed by the external ID, if
  /// it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace.
  Future<DescribeTimeSeriesResponse> describeTimeSeries({
    String? alias,
    String? assetId,
    String? propertyId,
    String? workspaceName,
  }) async {
    final $query = <String, List<String>>{
      if (alias != null) 'alias': [alias],
      if (assetId != null) 'assetId': [assetId],
      if (propertyId != null) 'propertyId': [propertyId],
      if (workspaceName != null) 'workspaceName': [workspaceName],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/timeseries/describe',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeTimeSeriesResponse.fromJson(response);
  }

  /// Retrieves information about a workspace.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace.
  Future<DescribeWorkspaceResponse> describeWorkspace({
    required String workspaceName,
  }) async {
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/workspaces/${Uri.encodeComponent(workspaceName)}',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return DescribeWorkspaceResponse.fromJson(response);
  }

  /// Disassociates a child asset from the given parent asset through a
  /// hierarchy defined in the parent asset's model.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetId] :
  /// The ID of the parent asset from which to disassociate the child asset.
  /// This can be either the actual ID in UUID format, or else
  /// <code>externalId:</code> followed by the external ID, if it has one. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [childAssetId] :
  /// The ID of the child asset to disassociate. This can be either the actual
  /// ID in UUID format, or else <code>externalId:</code> followed by the
  /// external ID, if it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [hierarchyId] :
  /// The ID of a hierarchy in the parent asset's model. (This can be either the
  /// actual ID in UUID format, or else <code>externalId:</code> followed by the
  /// external ID, if it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.)
  /// Hierarchies allow different groupings of assets to be formed that all come
  /// from the same asset model. You can use the hierarchy ID to identify the
  /// correct asset to disassociate. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-hierarchies.html">Asset
  /// hierarchies</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  Future<void> disassociateAssets({
    required String assetId,
    required String childAssetId,
    required String hierarchyId,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'childAssetId': childAssetId,
      'hierarchyId': hierarchyId,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/assets/${Uri.encodeComponent(assetId)}/disassociate',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Disassociates a time series (data stream) from an asset property.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [alias] :
  /// The alias that identifies the time series.
  ///
  /// Parameter [assetId] :
  /// The ID of the asset in which the asset property was created. This can be
  /// either the actual ID in UUID format, or else <code>externalId:</code>
  /// followed by the external ID, if it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [propertyId] :
  /// The ID of the asset property. This can be either the actual ID in UUID
  /// format, or else <code>externalId:</code> followed by the external ID, if
  /// it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  Future<void> disassociateTimeSeriesFromAssetProperty({
    required String alias,
    required String assetId,
    required String propertyId,
    String? clientToken,
  }) async {
    final $query = <String, List<String>>{
      'alias': [alias],
      'assetId': [assetId],
      'propertyId': [propertyId],
    };
    final $payload = <String, dynamic>{
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/timeseries/disassociate',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Executes an action on a target resource.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [actionDefinitionId] :
  /// The ID of the action definition.
  ///
  /// Parameter [actionPayload] :
  /// The JSON payload of the action.
  ///
  /// Parameter [targetResource] :
  /// The resource the action will be taken on.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  ///
  /// Parameter [resolveTo] :
  /// The detailed resource this action resolves to.
  Future<ExecuteActionResponse> executeAction({
    required String actionDefinitionId,
    required ActionPayload actionPayload,
    required TargetResource targetResource,
    String? clientToken,
    ResolveTo? resolveTo,
  }) async {
    final $payload = <String, dynamic>{
      'actionDefinitionId': actionDefinitionId,
      'actionPayload': actionPayload,
      'targetResource': targetResource,
      if (clientToken != null) 'clientToken': clientToken,
      if (resolveTo != null) 'resolveTo': resolveTo,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/actions',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ExecuteActionResponse.fromJson(response);
  }

  /// Run SQL queries to retrieve metadata and time-series data from asset
  /// models, assets, measurements, metrics, transforms, and aggregates.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [QueryTimeoutException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  /// May throw [ValidationException].
  ///
  /// Parameter [queryStatement] :
  /// The IoT SiteWise query statement.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return at one time.
  ///
  /// <ul>
  /// <li>
  /// Minimum is 1
  /// </li>
  /// <li>
  /// Maximum is 20000
  /// </li>
  /// <li>
  /// Default is 20000
  /// </li>
  /// </ul>
  ///
  /// Parameter [nextToken] :
  /// The string that specifies the next page of results.
  Future<ExecuteQueryResponse> executeQuery({
    required String queryStatement,
    String? clientToken,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1152921504606846976,
    );
    final $payload = <String, dynamic>{
      'queryStatement': queryStatement,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/queries/execution',
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return ExecuteQueryResponse.fromJson(response);
  }

  /// Gets aggregated values for an asset property. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/query-industrial-data.html#aggregates">Querying
  /// aggregates</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// To identify an asset property, you must specify one of the following:
  ///
  /// <ul>
  /// <li>
  /// The <code>assetId</code> and <code>propertyId</code> of an asset property.
  /// </li>
  /// <li>
  /// A <code>propertyAlias</code>, which is a data stream alias (for example,
  /// <code>/company/windfarm/3/turbine/7/temperature</code>). To define an
  /// asset property's alias, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetProperty.html">UpdateAssetProperty</a>.
  /// </li>
  /// </ul>
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [aggregateTypes] :
  /// The data aggregating function.
  ///
  /// Parameter [endDate] :
  /// The inclusive end of the range from which to query historical data,
  /// expressed in seconds in Unix epoch time.
  ///
  /// Parameter [resolution] :
  /// The time interval over which to aggregate data.
  ///
  /// Parameter [startDate] :
  /// The exclusive start of the range from which to query historical data,
  /// expressed in seconds in Unix epoch time.
  ///
  /// Parameter [assetId] :
  /// The ID of the asset, in UUID format.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request. A
  /// result set is returned in the two cases, whichever occurs first.
  ///
  /// <ul>
  /// <li>
  /// The size of the result set is equal to 1 MB.
  /// </li>
  /// <li>
  /// The number of data points in the result set is equal to the value of
  /// <code>maxResults</code>. The maximum value of <code>maxResults</code> is
  /// 2500.
  /// </li>
  /// </ul>
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  ///
  /// Parameter [propertyAlias] :
  /// The alias that identifies the property, such as an OPC-UA server data
  /// stream path (for example,
  /// <code>/company/windfarm/3/turbine/7/temperature</code>). For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html">Mapping
  /// industrial data streams to asset properties</a> in the <i>IoT SiteWise
  /// User Guide</i>.
  ///
  /// Parameter [propertyId] :
  /// The ID of the asset property, in UUID format.
  ///
  /// Parameter [qualities] :
  /// The quality by which to filter asset data.
  ///
  /// Parameter [timeOrdering] :
  /// The chronological sorting order of the requested information.
  ///
  /// Default: <code>ASCENDING</code>
  Future<GetAssetPropertyAggregatesResponse> getAssetPropertyAggregates({
    required List<AggregateType> aggregateTypes,
    required DateTime endDate,
    required String resolution,
    required DateTime startDate,
    String? assetId,
    int? maxResults,
    String? nextToken,
    String? propertyAlias,
    String? propertyId,
    List<Quality>? qualities,
    TimeOrdering? timeOrdering,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1152921504606846976,
    );
    final $query = <String, List<String>>{
      'aggregateTypes': aggregateTypes.map((e) => e.value).toList(),
      'endDate': [_s.iso8601ToJson(endDate).toString()],
      'resolution': [resolution],
      'startDate': [_s.iso8601ToJson(startDate).toString()],
      if (assetId != null) 'assetId': [assetId],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
      if (propertyAlias != null) 'propertyAlias': [propertyAlias],
      if (propertyId != null) 'propertyId': [propertyId],
      if (qualities != null)
        'qualities': qualities.map((e) => e.value).toList(),
      if (timeOrdering != null) 'timeOrdering': [timeOrdering.value],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/properties/aggregates',
      queryParams: $query,
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return GetAssetPropertyAggregatesResponse.fromJson(response);
  }

  /// Gets an asset property's current value. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/query-industrial-data.html#current-values">Querying
  /// current values</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// To identify an asset property, you must specify one of the following:
  ///
  /// <ul>
  /// <li>
  /// The <code>assetId</code> and <code>propertyId</code> of an asset property.
  /// </li>
  /// <li>
  /// A <code>propertyAlias</code>, which is a data stream alias (for example,
  /// <code>/company/windfarm/3/turbine/7/temperature</code>). To define an
  /// asset property's alias, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetProperty.html">UpdateAssetProperty</a>.
  /// </li>
  /// </ul>
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetId] :
  /// The ID of the asset, in UUID format.
  ///
  /// Parameter [propertyAlias] :
  /// The alias that identifies the property, such as an OPC-UA server data
  /// stream path (for example,
  /// <code>/company/windfarm/3/turbine/7/temperature</code>). For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html">Mapping
  /// industrial data streams to asset properties</a> in the <i>IoT SiteWise
  /// User Guide</i>.
  ///
  /// Parameter [propertyId] :
  /// The ID of the asset property, in UUID format.
  Future<GetAssetPropertyValueResponse> getAssetPropertyValue({
    String? assetId,
    String? propertyAlias,
    String? propertyId,
  }) async {
    final $query = <String, List<String>>{
      if (assetId != null) 'assetId': [assetId],
      if (propertyAlias != null) 'propertyAlias': [propertyAlias],
      if (propertyId != null) 'propertyId': [propertyId],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/properties/latest',
      queryParams: $query,
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return GetAssetPropertyValueResponse.fromJson(response);
  }

  /// Gets the history of an asset property's values. For more information, see
  /// <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/query-industrial-data.html#historical-values">Querying
  /// historical values</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// To identify an asset property, you must specify one of the following:
  ///
  /// <ul>
  /// <li>
  /// The <code>assetId</code> and <code>propertyId</code> of an asset property.
  /// </li>
  /// <li>
  /// A <code>propertyAlias</code>, which is a data stream alias (for example,
  /// <code>/company/windfarm/3/turbine/7/temperature</code>). To define an
  /// asset property's alias, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetProperty.html">UpdateAssetProperty</a>.
  /// </li>
  /// </ul>
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetId] :
  /// The ID of the asset, in UUID format.
  ///
  /// Parameter [endDate] :
  /// The inclusive end of the range from which to query historical data,
  /// expressed in seconds in Unix epoch time.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request. A
  /// result set is returned in the two cases, whichever occurs first.
  ///
  /// <ul>
  /// <li>
  /// The size of the result set is equal to 4 MB.
  /// </li>
  /// <li>
  /// The number of data points in the result set is equal to the value of
  /// <code>maxResults</code>. The maximum value of <code>maxResults</code> is
  /// 20000.
  /// </li>
  /// </ul>
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  ///
  /// Parameter [propertyAlias] :
  /// The alias that identifies the property, such as an OPC-UA server data
  /// stream path (for example,
  /// <code>/company/windfarm/3/turbine/7/temperature</code>). For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html">Mapping
  /// industrial data streams to asset properties</a> in the <i>IoT SiteWise
  /// User Guide</i>.
  ///
  /// Parameter [propertyId] :
  /// The ID of the asset property, in UUID format.
  ///
  /// Parameter [qualities] :
  /// The quality by which to filter asset data.
  ///
  /// Parameter [startDate] :
  /// The exclusive start of the range from which to query historical data,
  /// expressed in seconds in Unix epoch time.
  ///
  /// Parameter [timeOrdering] :
  /// The chronological sorting order of the requested information.
  ///
  /// Default: <code>ASCENDING</code>
  Future<GetAssetPropertyValueHistoryResponse> getAssetPropertyValueHistory({
    String? assetId,
    DateTime? endDate,
    int? maxResults,
    String? nextToken,
    String? propertyAlias,
    String? propertyId,
    List<Quality>? qualities,
    DateTime? startDate,
    TimeOrdering? timeOrdering,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1152921504606846976,
    );
    final $query = <String, List<String>>{
      if (assetId != null) 'assetId': [assetId],
      if (endDate != null) 'endDate': [_s.iso8601ToJson(endDate).toString()],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
      if (propertyAlias != null) 'propertyAlias': [propertyAlias],
      if (propertyId != null) 'propertyId': [propertyId],
      if (qualities != null)
        'qualities': qualities.map((e) => e.value).toList(),
      if (startDate != null)
        'startDate': [_s.iso8601ToJson(startDate).toString()],
      if (timeOrdering != null) 'timeOrdering': [timeOrdering.value],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/properties/history',
      queryParams: $query,
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return GetAssetPropertyValueHistoryResponse.fromJson(response);
  }

  /// Retrieves video data for a specific time range.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [endTime] :
  /// The end time for the video data range. Must be greater than startTime.
  ///
  /// Parameter [startTime] :
  /// The start time for the video data range.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace that contains the capture source.
  ///
  /// Parameter [formatSettings] :
  /// The optional format settings for the output.
  ///
  /// Parameter [nextToken] :
  /// The token from a previous response used to continue retrieving data.
  ///
  /// Parameter [propertyAlias] :
  /// The property alias that identifies the capture source. Mutually exclusive
  /// with timeSeriesId.
  ///
  /// Parameter [timeSeriesId] :
  /// The time series ID that identifies the capture source. Mutually exclusive
  /// with propertyAlias.
  Future<GetCaptureDataResponse> getCaptureData({
    required TimeInNanos endTime,
    required TimeInNanos startTime,
    required String workspaceName,
    FormatSettings? formatSettings,
    String? nextToken,
    String? propertyAlias,
    String? timeSeriesId,
  }) async {
    final $payload = <String, dynamic>{
      'endTime': endTime,
      'startTime': startTime,
      if (formatSettings != null) 'formatSettings': formatSettings,
      if (nextToken != null) 'nextToken': nextToken,
      if (propertyAlias != null) 'propertyAlias': propertyAlias,
      if (timeSeriesId != null) 'timeSeriesId': timeSeriesId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/get-capture-data',
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return GetCaptureDataResponse.fromJson(response);
  }

  /// Get interpolated values for an asset property for a specified time
  /// interval, during a period of time. If your time series is missing data
  /// points during the specified time interval, you can use interpolation to
  /// estimate the missing data.
  ///
  /// For example, you can use this operation to return the interpolated
  /// temperature values for a wind turbine every 24 hours over a duration of 7
  /// days.
  ///
  /// To identify an asset property, you must specify one of the following:
  ///
  /// <ul>
  /// <li>
  /// The <code>assetId</code> and <code>propertyId</code> of an asset property.
  /// </li>
  /// <li>
  /// A <code>propertyAlias</code>, which is a data stream alias (for example,
  /// <code>/company/windfarm/3/turbine/7/temperature</code>). To define an
  /// asset property's alias, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetProperty.html">UpdateAssetProperty</a>.
  /// </li>
  /// </ul>
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ServiceUnavailableException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [endTimeInSeconds] :
  /// The inclusive end of the range from which to interpolate data, expressed
  /// in seconds in Unix epoch time.
  ///
  /// Parameter [intervalInSeconds] :
  /// The time interval in seconds over which to interpolate data. Each interval
  /// starts when the previous one ends.
  ///
  /// Parameter [quality] :
  /// The quality of the asset property value. You can use this parameter as a
  /// filter to choose only the asset property values that have a specific
  /// quality.
  ///
  /// Parameter [startTimeInSeconds] :
  /// The exclusive start of the range from which to interpolate data, expressed
  /// in seconds in Unix epoch time.
  ///
  /// Parameter [type] :
  /// The interpolation type.
  ///
  /// Valid values: <code>LINEAR_INTERPOLATION | LOCF_INTERPOLATION</code>
  ///
  /// <ul>
  /// <li>
  /// <code>LINEAR_INTERPOLATION</code> – Estimates missing data using <a
  /// href="https://en.wikipedia.org/wiki/Linear_interpolation">linear
  /// interpolation</a>.
  ///
  /// For example, you can use this operation to return the interpolated
  /// temperature values for a wind turbine every 24 hours over a duration of 7
  /// days. If the interpolation starts July 1, 2021, at 9 AM, IoT SiteWise
  /// returns the first interpolated value on July 2, 2021, at 9 AM, the second
  /// interpolated value on July 3, 2021, at 9 AM, and so on.
  /// </li>
  /// <li>
  /// <code>LOCF_INTERPOLATION</code> – Estimates missing data using last
  /// observation carried forward interpolation
  ///
  /// If no data point is found for an interval, IoT SiteWise returns the last
  /// observed data point for the previous interval and carries forward this
  /// interpolated value until a new data point is found.
  ///
  /// For example, you can get the state of an on-off valve every 24 hours over
  /// a duration of 7 days. If the interpolation starts July 1, 2021, at 9 AM,
  /// IoT SiteWise returns the last observed data point between July 1, 2021, at
  /// 9 AM and July 2, 2021, at 9 AM as the first interpolated value. If a data
  /// point isn't found after 9 AM on July 2, 2021, IoT SiteWise uses the same
  /// interpolated value for the rest of the days.
  /// </li>
  /// </ul>
  ///
  /// Parameter [assetId] :
  /// The ID of the asset, in UUID format.
  ///
  /// Parameter [endTimeOffsetInNanos] :
  /// The nanosecond offset converted from <code>endTimeInSeconds</code>.
  ///
  /// Parameter [intervalWindowInSeconds] :
  /// The query interval for the window, in seconds. IoT SiteWise computes each
  /// interpolated value by using data points from the timestamp of each
  /// interval, minus the window to the timestamp of each interval plus the
  /// window. If not specified, the window ranges between the start time minus
  /// the interval and the end time plus the interval.
  /// <note>
  /// <ul>
  /// <li>
  /// If you specify a value for the <code>intervalWindowInSeconds</code>
  /// parameter, the value for the <code>type</code> parameter must be
  /// <code>LINEAR_INTERPOLATION</code>.
  /// </li>
  /// <li>
  /// If a data point isn't found during the specified query window, IoT
  /// SiteWise won't return an interpolated value for the interval. This
  /// indicates that there's a gap in the ingested data points.
  /// </li>
  /// </ul> </note>
  /// For example, you can get the interpolated temperature values for a wind
  /// turbine every 24 hours over a duration of 7 days. If the interpolation
  /// starts on July 1, 2021, at 9 AM with a window of 2 hours, IoT SiteWise
  /// uses the data points from 7 AM (9 AM minus 2 hours) to 11 AM (9 AM plus 2
  /// hours) on July 2, 2021 to compute the first interpolated value. Next, IoT
  /// SiteWise uses the data points from 7 AM (9 AM minus 2 hours) to 11 AM (9
  /// AM plus 2 hours) on July 3, 2021 to compute the second interpolated value,
  /// and so on.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request. If not
  /// specified, the default value is 10.
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  ///
  /// Parameter [propertyAlias] :
  /// The alias that identifies the property, such as an OPC-UA server data
  /// stream path (for example,
  /// <code>/company/windfarm/3/turbine/7/temperature</code>). For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html">Mapping
  /// industrial data streams to asset properties</a> in the <i>IoT SiteWise
  /// User Guide</i>.
  ///
  /// Parameter [propertyId] :
  /// The ID of the asset property, in UUID format.
  ///
  /// Parameter [startTimeOffsetInNanos] :
  /// The nanosecond offset converted from <code>startTimeInSeconds</code>.
  Future<GetInterpolatedAssetPropertyValuesResponse>
      getInterpolatedAssetPropertyValues({
    required int endTimeInSeconds,
    required int intervalInSeconds,
    required Quality quality,
    required int startTimeInSeconds,
    required String type,
    String? assetId,
    int? endTimeOffsetInNanos,
    int? intervalWindowInSeconds,
    int? maxResults,
    String? nextToken,
    String? propertyAlias,
    String? propertyId,
    int? startTimeOffsetInNanos,
  }) async {
    _s.validateNumRange(
      'endTimeInSeconds',
      endTimeInSeconds,
      1,
      9223372036854774,
      isRequired: true,
    );
    _s.validateNumRange(
      'intervalInSeconds',
      intervalInSeconds,
      1,
      320000000,
      isRequired: true,
    );
    _s.validateNumRange(
      'startTimeInSeconds',
      startTimeInSeconds,
      1,
      9223372036854774,
      isRequired: true,
    );
    _s.validateNumRange(
      'endTimeOffsetInNanos',
      endTimeOffsetInNanos,
      0,
      999999999,
    );
    _s.validateNumRange(
      'intervalWindowInSeconds',
      intervalWindowInSeconds,
      1,
      320000000,
    );
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1152921504606846976,
    );
    _s.validateNumRange(
      'startTimeOffsetInNanos',
      startTimeOffsetInNanos,
      0,
      999999999,
    );
    final $query = <String, List<String>>{
      'endTimeInSeconds': [endTimeInSeconds.toString()],
      'intervalInSeconds': [intervalInSeconds.toString()],
      'quality': [quality.value],
      'startTimeInSeconds': [startTimeInSeconds.toString()],
      'type': [type],
      if (assetId != null) 'assetId': [assetId],
      if (endTimeOffsetInNanos != null)
        'endTimeOffsetInNanos': [endTimeOffsetInNanos.toString()],
      if (intervalWindowInSeconds != null)
        'intervalWindowInSeconds': [intervalWindowInSeconds.toString()],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
      if (propertyAlias != null) 'propertyAlias': [propertyAlias],
      if (propertyId != null) 'propertyId': [propertyId],
      if (startTimeOffsetInNanos != null)
        'startTimeOffsetInNanos': [startTimeOffsetInNanos.toString()],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/properties/interpolated',
      queryParams: $query,
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return GetInterpolatedAssetPropertyValuesResponse.fromJson(response);
  }

  /// Retrieves the paginated results of a query. Returns empty rows if the
  /// query is not yet complete.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [queryId] :
  /// The unique identifier for the query execution.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace associated with the query.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<GetQueryResultsResponse> getQueryResults({
    required String queryId,
    required String workspaceName,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      10000,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/queries/${Uri.encodeComponent(queryId)}/results',
      queryParams: $query,
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return GetQueryResultsResponse.fromJson(response);
  }

  /// Retrieves the ranked results of a search, ordered by descending relevance
  /// score. Results are available only after the search has reached the
  /// <code>SUCCEEDED</code> status. Calling this on a search that exists but
  /// has not yet completed returns <code>InvalidRequestException</code>, while
  /// calling it on a search that does not exist returns
  /// <code>ResourceNotFoundException</code>. The response is paginated: when
  /// <code>nextToken</code> is present, pass it on a subsequent call to
  /// retrieve the next page.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [searchId] :
  /// The identifier of the search whose results are retrieved.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace the search belongs to.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return in a single page. Valid range is 1
  /// to 10,000; if omitted, a service-defined default is used.
  ///
  /// Parameter [nextToken] :
  /// The pagination token returned by a previous GetSearchResults call. Provide
  /// it to retrieve the next page of results; omit it to retrieve the first
  /// page.
  Future<GetSearchResultsResponse> getSearchResults({
    required String searchId,
    required String workspaceName,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      10000,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/searches/${Uri.encodeComponent(searchId)}/results',
      queryParams: $query,
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return GetSearchResultsResponse.fromJson(response);
  }

  /// Invokes SiteWise Assistant to start or continue a conversation.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [message] :
  /// A text message sent to the SiteWise Assistant by the user.
  ///
  /// Parameter [conversationId] :
  /// The ID assigned to a conversation. IoT SiteWise automatically generates a
  /// unique ID for you, and this parameter is never required. However, if you
  /// prefer to have your own ID, you must specify it here in UUID format. If
  /// you specify your own ID, it must be globally unique.
  ///
  /// Parameter [enableTrace] :
  /// Specifies if to turn trace on or not. It is used to track the SiteWise
  /// Assistant's reasoning, and data access process.
  Future<InvokeAssistantResponse> invokeAssistant({
    required String message,
    String? conversationId,
    bool? enableTrace,
  }) async {
    final $payload = <String, dynamic>{
      'message': message,
      if (conversationId != null) 'conversationId': conversationId,
      if (enableTrace != null) 'enableTrace': enableTrace,
    };
    final response = await _protocol.sendRaw(
      payload: $payload,
      method: 'POST',
      requestUri: '/assistant/invocation',
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    final $json = await _s.jsonFromResponse(response);
    return InvokeAssistantResponse(
      body: ResponseStream.fromJson($json),
      conversationId: _s.extractHeaderStringValue(
          response.headers, 'x-amz-iotsitewise-assistant-conversation-id')!,
    );
  }

  /// Retrieves a paginated list of access policies for an identity (an IAM
  /// Identity Center user, an IAM Identity Center group, or an IAM user) or an
  /// IoT SiteWise Monitor resource (a portal or project).
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [iamArn] :
  /// The ARN of the IAM user. For more information, see <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html">IAM
  /// ARNs</a> in the <i>IAM User Guide</i>. This parameter is required if you
  /// specify <code>IAM</code> for <code>identityType</code>.
  ///
  /// Parameter [identityId] :
  /// The ID of the identity. This parameter is required if you specify
  /// <code>USER</code> or <code>GROUP</code> for <code>identityType</code>.
  ///
  /// Parameter [identityType] :
  /// The type of identity (IAM Identity Center user, IAM Identity Center group,
  /// or IAM user). This parameter is required if you specify
  /// <code>identityId</code>.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  ///
  /// Default: 50
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  ///
  /// Parameter [resourceId] :
  /// The ID of the resource. This parameter is required if you specify
  /// <code>resourceType</code>.
  ///
  /// Parameter [resourceType] :
  /// The type of resource (portal or project). This parameter is required if
  /// you specify <code>resourceId</code>.
  Future<ListAccessPoliciesResponse> listAccessPolicies({
    String? iamArn,
    String? identityId,
    IdentityType? identityType,
    int? maxResults,
    String? nextToken,
    String? resourceId,
    ResourceType? resourceType,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (iamArn != null) 'iamArn': [iamArn],
      if (identityId != null) 'identityId': [identityId],
      if (identityType != null) 'identityType': [identityType.value],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
      if (resourceId != null) 'resourceId': [resourceId],
      if (resourceType != null) 'resourceType': [resourceType.value],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/access-policies',
      queryParams: $query,
      hostPrefix: 'monitor.',
      exceptionFnMap: _exceptionFns,
    );
    return ListAccessPoliciesResponse.fromJson(response);
  }

  /// Retrieves a paginated list of actions for a specific target resource.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [targetResourceId] :
  /// The ID of the target resource.
  ///
  /// Parameter [targetResourceType] :
  /// The type of resource.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  ///
  /// Parameter [resolveToResourceId] :
  /// The ID of the resolved resource.
  ///
  /// Parameter [resolveToResourceType] :
  /// The type of the resolved resource.
  Future<ListActionsResponse> listActions({
    required String targetResourceId,
    required TargetResourceType targetResourceType,
    int? maxResults,
    String? nextToken,
    String? resolveToResourceId,
    ResolveToResourceType? resolveToResourceType,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      'targetResourceId': [targetResourceId],
      'targetResourceType': [targetResourceType.value],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
      if (resolveToResourceId != null)
        'resolveToResourceId': [resolveToResourceId],
      if (resolveToResourceType != null)
        'resolveToResourceType': [resolveToResourceType.value],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/actions',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListActionsResponse.fromJson(response);
  }

  /// Retrieves a paginated list of existing applications
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [maxResults] :
  /// Maximum number of results to return
  ///
  /// Parameter [nextToken] :
  /// Next Page Token
  Future<ListApplicationsResponse> listApplications({
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/applications',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListApplicationsResponse.fromJson(response);
  }

  /// Retrieves a paginated list of composite models associated with the asset
  /// model
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetModelId] :
  /// The ID of the asset model. This can be either the actual ID in UUID
  /// format, or else <code>externalId:</code> followed by the external ID, if
  /// it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [assetModelVersion] :
  /// The version alias that specifies the latest or active version of the asset
  /// model. The details are returned in the response. The default value is
  /// <code>LATEST</code>. See <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/model-active-version.html">
  /// Asset model versions</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  ///
  /// Default: 50
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<ListAssetModelCompositeModelsResponse> listAssetModelCompositeModels({
    required String assetModelId,
    String? assetModelVersion,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (assetModelVersion != null) 'assetModelVersion': [assetModelVersion],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/asset-models/${Uri.encodeComponent(assetModelId)}/composite-models',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListAssetModelCompositeModelsResponse.fromJson(response);
  }

  /// Retrieves a paginated list of properties associated with an asset model.
  /// If you update properties associated with the model before you finish
  /// listing all the properties, you need to start all over again.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetModelId] :
  /// The ID of the asset model. This can be either the actual ID in UUID
  /// format, or else <code>externalId:</code> followed by the external ID, if
  /// it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [assetModelVersion] :
  /// The version alias that specifies the latest or active version of the asset
  /// model. The details are returned in the response. The default value is
  /// <code>LATEST</code>. See <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/model-active-version.html">
  /// Asset model versions</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [filter] :
  /// Filters the requested list of asset model properties. You can choose one
  /// of the following options:
  ///
  /// <ul>
  /// <li>
  /// <code>ALL</code> – The list includes all asset model properties for a
  /// given asset model ID.
  /// </li>
  /// <li>
  /// <code>BASE</code> – The list includes only base asset model properties for
  /// a given asset model ID.
  /// </li>
  /// </ul>
  /// Default: <code>BASE</code>
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request. If not
  /// specified, the default value is 50.
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<ListAssetModelPropertiesResponse> listAssetModelProperties({
    required String assetModelId,
    String? assetModelVersion,
    ListAssetModelPropertiesFilter? filter,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (assetModelVersion != null) 'assetModelVersion': [assetModelVersion],
      if (filter != null) 'filter': [filter.value],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/asset-models/${Uri.encodeComponent(assetModelId)}/properties',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListAssetModelPropertiesResponse.fromJson(response);
  }

  /// Retrieves a paginated list of summaries of all asset models.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetModelTypes] :
  /// The type of asset model. If you don't provide an
  /// <code>assetModelTypes</code>, all types of asset models are returned.
  ///
  /// <ul>
  /// <li>
  /// <b>ASSET_MODEL</b> – An asset model that you can use to create assets.
  /// Can't be included as a component in another asset model.
  /// </li>
  /// <li>
  /// <b>COMPONENT_MODEL</b> – A reusable component that you can include in the
  /// composite models of other asset models. You can't create assets directly
  /// from this type of asset model.
  /// </li>
  /// <li>
  /// <b>INTERFACE</b> – An interface is a type of model that defines a standard
  /// structure that can be applied to different asset models.
  /// </li>
  /// </ul>
  ///
  /// Parameter [assetModelVersion] :
  /// The version alias that specifies the latest or active version of the asset
  /// model. The details are returned in the response. The default value is
  /// <code>LATEST</code>. See <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/model-active-version.html">
  /// Asset model versions</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  ///
  /// Default: 50
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<ListAssetModelsResponse> listAssetModels({
    List<AssetModelType>? assetModelTypes,
    String? assetModelVersion,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (assetModelTypes != null)
        'assetModelTypes': assetModelTypes.map((e) => e.value).toList(),
      if (assetModelVersion != null) 'assetModelVersion': [assetModelVersion],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/asset-models',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListAssetModelsResponse.fromJson(response);
  }

  /// Retrieves a paginated list of properties associated with an asset. If you
  /// update properties associated with the model before you finish listing all
  /// the properties, you need to start all over again.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetId] :
  /// The ID of the asset. This can be either the actual ID in UUID format, or
  /// else <code>externalId:</code> followed by the external ID, if it has one.
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [filter] :
  /// Filters the requested list of asset properties. You can choose one of the
  /// following options:
  ///
  /// <ul>
  /// <li>
  /// <code>ALL</code> – The list includes all asset properties for a given
  /// asset model ID.
  /// </li>
  /// <li>
  /// <code>BASE</code> – The list includes only base asset properties for a
  /// given asset model ID.
  /// </li>
  /// </ul>
  /// Default: <code>BASE</code>
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request. If not
  /// specified, the default value is 50.
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<ListAssetPropertiesResponse> listAssetProperties({
    required String assetId,
    ListAssetPropertiesFilter? filter,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (filter != null) 'filter': [filter.value],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/assets/${Uri.encodeComponent(assetId)}/properties',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListAssetPropertiesResponse.fromJson(response);
  }

  /// Retrieves a paginated list of asset relationships for an asset. You can
  /// use this operation to identify an asset's root asset and all associated
  /// assets between that asset and its root.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetId] :
  /// The ID of the asset. This can be either the actual ID in UUID format, or
  /// else <code>externalId:</code> followed by the external ID, if it has one.
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [traversalType] :
  /// The type of traversal to use to identify asset relationships. Choose the
  /// following option:
  ///
  /// <ul>
  /// <li>
  /// <code>PATH_TO_ROOT</code> – Identify the asset's parent assets up to the
  /// root asset. The asset that you specify in <code>assetId</code> is the
  /// first result in the list of <code>assetRelationshipSummaries</code>, and
  /// the root asset is the last result.
  /// </li>
  /// </ul>
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<ListAssetRelationshipsResponse> listAssetRelationships({
    required String assetId,
    required TraversalType traversalType,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      'traversalType': [traversalType.value],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/assets/${Uri.encodeComponent(assetId)}/assetRelationships',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListAssetRelationshipsResponse.fromJson(response);
  }

  /// Retrieves a paginated list of asset summaries.
  ///
  /// You can use this operation to do the following:
  ///
  /// <ul>
  /// <li>
  /// List assets based on a specific asset model.
  /// </li>
  /// <li>
  /// List top-level assets.
  /// </li>
  /// </ul>
  /// You can't use this operation to list all assets. To retrieve summaries for
  /// all of your assets, use <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_ListAssetModels.html">ListAssetModels</a>
  /// to get all of your asset model IDs. Then, use ListAssets to get all assets
  /// for each asset model.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetModelId] :
  /// The ID of the asset model by which to filter the list of assets. This
  /// parameter is required if you choose <code>ALL</code> for
  /// <code>filter</code>. This can be either the actual ID in UUID format, or
  /// else <code>externalId:</code> followed by the external ID, if it has one.
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [filter] :
  /// The filter for the requested list of assets. Choose one of the following
  /// options:
  ///
  /// <ul>
  /// <li>
  /// <code>ALL</code> – The list includes all assets for a given asset model
  /// ID. The <code>assetModelId</code> parameter is required if you filter by
  /// <code>ALL</code>.
  /// </li>
  /// <li>
  /// <code>TOP_LEVEL</code> – The list includes only top-level assets in the
  /// asset hierarchy tree.
  /// </li>
  /// </ul>
  /// Default: <code>ALL</code>
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  ///
  /// Default: 50
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<ListAssetsResponse> listAssets({
    String? assetModelId,
    ListAssetsFilter? filter,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (assetModelId != null) 'assetModelId': [assetModelId],
      if (filter != null) 'filter': [filter.value],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/assets',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListAssetsResponse.fromJson(response);
  }

  /// Retrieves a paginated list of associated assets.
  ///
  /// You can use this operation to do the following:
  ///
  /// <ul>
  /// <li>
  /// <code>CHILD</code> - List all child assets associated to the asset.
  /// </li>
  /// <li>
  /// <code>PARENT</code> - List the asset's parent asset.
  /// </li>
  /// </ul>
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetId] :
  /// The ID of the asset to query. This can be either the actual ID in UUID
  /// format, or else <code>externalId:</code> followed by the external ID, if
  /// it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [hierarchyId] :
  /// (Optional) If you don't provide a <code>hierarchyId</code>, all the
  /// immediate assets in the <code>traversalDirection</code> will be returned.
  ///
  /// The ID of the hierarchy by which child assets are associated to the asset.
  /// (This can be either the actual ID in UUID format, or else
  /// <code>externalId:</code> followed by the external ID, if it has one. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.)
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-hierarchies.html">Asset
  /// hierarchies</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  ///
  /// Default: 50
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  ///
  /// Parameter [traversalDirection] :
  /// The direction to list associated assets. Choose one of the following
  /// options:
  ///
  /// <ul>
  /// <li>
  /// <code>CHILD</code> – The list includes all child assets associated to the
  /// asset.
  /// </li>
  /// <li>
  /// <code>PARENT</code> – The list includes the asset's parent asset.
  /// </li>
  /// </ul>
  /// Default: <code>CHILD</code>
  Future<ListAssociatedAssetsResponse> listAssociatedAssets({
    required String assetId,
    String? hierarchyId,
    int? maxResults,
    String? nextToken,
    TraversalDirection? traversalDirection,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (hierarchyId != null) 'hierarchyId': [hierarchyId],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
      if (traversalDirection != null)
        'traversalDirection': [traversalDirection.value],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/assets/${Uri.encodeComponent(assetId)}/hierarchies',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListAssociatedAssetsResponse.fromJson(response);
  }

  /// Retrieves a paginated list of bulk import job requests. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/ListBulkImportJobs.html">List
  /// bulk import jobs (CLI)</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [filter] :
  /// You can use a filter to select the bulk import jobs that you want to
  /// retrieve.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace.
  Future<ListBulkImportJobsResponse> listBulkImportJobs({
    ListBulkImportJobsFilter? filter,
    int? maxResults,
    String? nextToken,
    String? workspaceName,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (filter != null) 'filter': [filter.value],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
      if (workspaceName != null) 'workspaceName': [workspaceName],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/jobs',
      queryParams: $query,
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return ListBulkImportJobsResponse.fromJson(response);
  }

  /// Retrieves a paginated list of composition relationships for an asset model
  /// of type <code>COMPONENT_MODEL</code>.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetModelId] :
  /// The ID of the asset model. This can be either the actual ID in UUID
  /// format, or else <code>externalId:</code> followed by the external ID, if
  /// it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  ///
  /// Default: 50
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<ListCompositionRelationshipsResponse> listCompositionRelationships({
    required String assetModelId,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/asset-models/${Uri.encodeComponent(assetModelId)}/composition-relationships',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListCompositionRelationshipsResponse.fromJson(response);
  }

  /// Lists all data binding usages for computation models. This allows to
  /// identify where specific data bindings are being utilized across the
  /// computation models. This track dependencies between data sources and
  /// computation models.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [dataBindingValueFilter] :
  /// A filter used to limit the returned data binding usages based on specific
  /// data binding values. You can filter by asset, asset model, asset property,
  /// or asset model property to find all computation models using these
  /// specific data sources.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results returned for each paginated request.
  ///
  /// Parameter [nextToken] :
  /// The token used for the next set of paginated results.
  Future<ListComputationModelDataBindingUsagesResponse>
      listComputationModelDataBindingUsages({
    required DataBindingValueFilter dataBindingValueFilter,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $payload = <String, dynamic>{
      'dataBindingValueFilter': dataBindingValueFilter,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/computation-models/data-binding-usages',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListComputationModelDataBindingUsagesResponse.fromJson(response);
  }

  /// Lists all distinct resources that are resolved from the executed actions
  /// of the computation model.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [computationModelId] :
  /// The ID of the computation model for which to list resolved resources.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results returned for each paginated request.
  ///
  /// Parameter [nextToken] :
  /// The token used for the next set of paginated results.
  Future<ListComputationModelResolveToResourcesResponse>
      listComputationModelResolveToResources({
    required String computationModelId,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/computation-models/${Uri.encodeComponent(computationModelId)}/resolve-to-resources',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListComputationModelResolveToResourcesResponse.fromJson(response);
  }

  /// Retrieves a paginated list of summaries of all computation models.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [computationModelType] :
  /// The type of computation model. If a <code>computationModelType</code> is
  /// not provided, all types of computation models are returned.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<ListComputationModelsResponse> listComputationModels({
    ComputationModelType? computationModelType,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (computationModelType != null)
        'computationModelType': [computationModelType.value],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/computation-models',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListComputationModelsResponse.fromJson(response);
  }

  /// Retrieves a paginated list of dashboards for an IoT SiteWise Monitor
  /// project.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [projectId] :
  /// The ID of the project.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  ///
  /// Default: 50
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<ListDashboardsResponse> listDashboards({
    required String projectId,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      'projectId': [projectId],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/dashboards',
      queryParams: $query,
      hostPrefix: 'monitor.',
      exceptionFnMap: _exceptionFns,
    );
    return ListDashboardsResponse.fromJson(response);
  }

  /// Retrieves a paginated list of data segment relationships for a session
  /// dataset. Use this operation to find the curated datasets that reference
  /// data segments of the specified session dataset. Use the
  /// <code>nextToken</code> parameter to retrieve additional results.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [datasetId] :
  /// The ID of the session dataset to list data segment relationships for.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace that contains the dataset.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  /// Default: 50.
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<ListDatasetDataSegmentRelationshipsResponse>
      listDatasetDataSegmentRelationships({
    required String datasetId,
    required String workspaceName,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      'workspaceName': [workspaceName],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/datasets/${Uri.encodeComponent(datasetId)}/data-segment-relationships',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListDatasetDataSegmentRelationshipsResponse.fromJson(response);
  }

  /// Retrieves a paginated list of data segments associated with a dataset. Use
  /// the <code>nextToken</code> parameter to retrieve additional results.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [datasetId] :
  /// The ID of the dataset.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace that contains the dataset.
  ///
  /// Parameter [datasetVersion] :
  /// The version of the dataset to list data segments for.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  /// Default: 50.
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<ListDatasetDataSegmentsResponse> listDatasetDataSegments({
    required String datasetId,
    required String workspaceName,
    String? datasetVersion,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      'workspaceName': [workspaceName],
      if (datasetVersion != null) 'datasetVersion': [datasetVersion],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/datasets/${Uri.encodeComponent(datasetId)}/data-segments',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListDatasetDataSegmentsResponse.fromJson(response);
  }

  /// Retrieves a paginated list of dataset export jobs for a workspace.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace whose dataset export jobs should be listed.
  ///
  /// Parameter [filter] :
  /// The optional filter that returns only jobs matching the given filter
  /// value. Defaults to ALL.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<ListDatasetExportJobsResponse> listDatasetExportJobs({
    required String workspaceName,
    DatasetExportJobFilter? filter,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (filter != null) 'filter': [filter.value],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/dataset-export-jobs',
      queryParams: $query,
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return ListDatasetExportJobsResponse.fromJson(response);
  }

  /// Retrieves a paginated list of datasets for a specific target resource.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [sourceType] :
  /// The type of data source for the dataset.
  ///
  /// Parameter [datasetType] :
  /// The type of dataset to filter by: a session dataset, a curated dataset, or
  /// a connection to an external datasource.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  ///
  /// Parameter [nextToken] :
  /// The token for the next set of results, or null if there are no additional
  /// results.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace to filter datasets by.
  Future<ListDatasetsResponse> listDatasets({
    required DatasetSourceType sourceType,
    DatasetTypeEnum? datasetType,
    int? maxResults,
    String? nextToken,
    String? workspaceName,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      'sourceType': [sourceType.value],
      if (datasetType != null) 'datasetType': [datasetType.value],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
      if (workspaceName != null) 'workspaceName': [workspaceName],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/datasets',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListDatasetsResponse.fromJson(response);
  }

  /// Lists enrichment jobs within a workspace with optional filtering and
  /// pagination. Results are ordered by createdAt timestamp descending (newest
  /// first).
  /// <h2>Filtering</h2>
  /// Combine filters to narrow results:
  ///
  /// <ul>
  /// <li><strong>datasetId</strong>: Filter by dataset</li>
  /// <li><strong>propertyAlias</strong> OR <strong>timeSeriesId</strong>:
  /// Filter by time series (specify one, not both)</li>
  /// <li><strong>status</strong>: Filter by job status (e.g., RUNNING to find
  /// active jobs)</li>
  /// <li><strong>jobType</strong>: Filter by enrichment type (currently only
  /// EVENT_DETECTION)</li>
  /// <li><strong>startDate</strong> and <strong>endDate</strong>: Filter by job
  /// creation time range</li>
  /// </ul> <h2>Important Constraints</h2>
  /// <ul>
  /// <li>You must specify either propertyAlias OR timeSeriesId, but not
  /// both</li>
  /// <li>Attempting to specify both results in an InvalidRequestException</li>
  /// <li>Date filters use ISO 8601 format</li>
  /// <li>startDate is exclusive, endDate is inclusive</li>
  /// </ul> <h2>Pagination</h2>
  /// The operation returns up to maxResults jobs per page (default 50). If more
  /// results exist, the response includes a nextToken. Submit this token in a
  /// subsequent request to retrieve the next page.
  /// <h2>Common Use Cases</h2>
  /// <ul>
  /// <li>Find all running jobs: Filter by status=RUNNING</li>
  /// <li>List recent jobs for a dataset: Filter by datasetId with optional date
  /// range</li>
  /// <li>Monitor jobs for a specific sensor: Filter by propertyAlias or
  /// timeSeriesId</li>
  /// <li>Track all event detection jobs: Filter by jobType=EVENT_DETECTION</li>
  /// </ul> <h2>Performance</h2>
  /// Performance is optimal when filtering by supported fields (datasetId,
  /// propertyAlias, timeSeriesId, status, jobType).
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [workspaceName] :
  /// The name of the IoT SiteWise workspace to list enrichment jobs from.
  ///
  /// Parameter [datasetId] :
  /// Filter jobs by dataset ID. Returns only jobs analyzing data from the
  /// specified dataset.
  ///
  /// Parameter [endDate] :
  /// The inclusive end of the date range for filtering jobs by creation time.
  /// Jobs created on or before this timestamp are included. Use ISO 8601 format
  /// (e.g., 2024-01-31T23:59:59Z).
  ///
  /// Parameter [jobType] :
  /// Filter by enrichment job type. Currently only EVENT_DETECTION is
  /// supported. Use this filter to future-proof queries when additional job
  /// types are added.
  ///
  /// Parameter [maxResults] :
  /// Maximum number of jobs to return per page. Defaults to 50 if not
  /// specified. Use smaller values for faster responses, larger values to
  /// reduce API calls.
  ///
  /// Parameter [nextToken] :
  /// Pagination token from a previous ListEnrichmentJobs response. Include this
  /// token to retrieve the next page of results. Omit for the first request.
  ///
  /// Parameter [propertyAlias] :
  /// Filter by property alias (human-readable sensor name). Specify either
  /// propertyAlias or timeSeriesId, but not both. Returns only jobs analyzing
  /// the specified property alias.
  ///
  /// Parameter [startDate] :
  /// The exclusive start of the date range for filtering jobs by creation time.
  /// Jobs created after this timestamp are included. Use ISO 8601 format (e.g.,
  /// 2024-01-01T00:00:00Z).
  ///
  /// Parameter [status] :
  /// Filter by job status. Returns only jobs in the specified status. Use
  /// RUNNING to find active jobs, or FAILED to identify jobs requiring
  /// attention.
  ///
  /// Parameter [timeSeriesId] :
  /// Filter by time series ID (system identifier). Specify either timeSeriesId
  /// or propertyAlias, but not both. Returns only jobs analyzing the specified
  /// time series.
  Future<ListEnrichmentJobsResponse> listEnrichmentJobs({
    required String workspaceName,
    String? datasetId,
    DateTime? endDate,
    JobType? jobType,
    int? maxResults,
    String? nextToken,
    String? propertyAlias,
    DateTime? startDate,
    EnrichmentJobStatus? status,
    String? timeSeriesId,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (datasetId != null) 'datasetId': [datasetId],
      if (endDate != null) 'endDate': [_s.iso8601ToJson(endDate).toString()],
      if (jobType != null) 'jobType': [jobType.value],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
      if (propertyAlias != null) 'propertyAlias': [propertyAlias],
      if (startDate != null)
        'startDate': [_s.iso8601ToJson(startDate).toString()],
      if (status != null) 'status': [status.value],
      if (timeSeriesId != null) 'timeSeriesId': [timeSeriesId],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/enrichment-jobs',
      queryParams: $query,
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return ListEnrichmentJobsResponse.fromJson(response);
  }

  /// Retrieves a paginated list of summaries of all executions.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [targetResourceId] :
  /// The ID of the target resource.
  ///
  /// Parameter [targetResourceType] :
  /// The type of the target resource.
  ///
  /// Parameter [actionType] :
  /// The type of action exectued.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results returned for each paginated request.
  ///
  /// Parameter [nextToken] :
  /// The token used for the next set of paginated results.
  ///
  /// Parameter [resolveToResourceId] :
  /// The ID of the resolved resource.
  ///
  /// Parameter [resolveToResourceType] :
  /// The type of the resolved resource.
  Future<ListExecutionsResponse> listExecutions({
    required String targetResourceId,
    required TargetResourceType targetResourceType,
    String? actionType,
    int? maxResults,
    String? nextToken,
    String? resolveToResourceId,
    ResolveToResourceType? resolveToResourceType,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      'targetResourceId': [targetResourceId],
      'targetResourceType': [targetResourceType.value],
      if (actionType != null) 'actionType': [actionType],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
      if (resolveToResourceId != null)
        'resolveToResourceId': [resolveToResourceId],
      if (resolveToResourceType != null)
        'resolveToResourceType': [resolveToResourceType.value],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/executions',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListExecutionsResponse.fromJson(response);
  }

  /// Retrieves a paginated list of gateways.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  ///
  /// Default: 50
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<ListGatewaysResponse> listGateways({
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/20200301/gateways',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListGatewaysResponse.fromJson(response);
  }

  /// Retrieves a paginated list of asset models that have a specific interface
  /// asset model applied to them.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [interfaceAssetModelId] :
  /// The ID of the interface asset model. This can be either the actual ID in
  /// UUID format, or else externalId: followed by the external ID.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  /// Default: 50
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<ListInterfaceRelationshipsResponse> listInterfaceRelationships({
    required String interfaceAssetModelId,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/interface/${Uri.encodeComponent(interfaceAssetModelId)}/asset-models',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListInterfaceRelationshipsResponse.fromJson(response);
  }

  /// Lists pipeline executions for a specific pipeline in a workspace. Supports
  /// filtering by state and time range. State can be combined with either
  /// startTime or endTime filters. Time range filters are grouped: use
  /// startTime filters (startTimeAfter, startTimeBefore) or endTime filters
  /// (endTimeAfter, endTimeBefore), but not both. Combining startTime and
  /// endTime filters returns an InvalidRequestException. Note: endTime filters
  /// only return executions in terminal states, as in-progress executions have
  /// no endTime.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [pipelineName] :
  /// The name of the pipeline.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace.
  ///
  /// Parameter [endTimeAfter] :
  /// Inclusive lower bound on execution end time (ISO-8601). Only executions
  /// with endTime &gt;= endTimeAfter are returned. Cannot be combined with
  /// startTimeAfter or startTimeBefore. Only matches executions in terminal
  /// states.
  ///
  /// Parameter [endTimeBefore] :
  /// Exclusive upper bound on execution end time (ISO-8601). Only executions
  /// with endTime &lt; endTimeBefore are returned. Cannot be combined with
  /// startTimeAfter or startTimeBefore. Only matches executions in terminal
  /// states.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return per request. This is an upper
  /// bound; the actual number of results may be less. Default: 50.
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  ///
  /// Parameter [startTimeAfter] :
  /// Inclusive lower bound on execution start time (ISO-8601). Only executions
  /// with startTime &gt;= startTimeAfter are returned. Cannot be combined with
  /// endTimeAfter or endTimeBefore.
  ///
  /// Parameter [startTimeBefore] :
  /// Exclusive upper bound on execution start time (ISO-8601). Only executions
  /// with startTime &lt; startTimeBefore are returned. Cannot be combined with
  /// endTimeAfter or endTimeBefore.
  ///
  /// Parameter [state] :
  /// Filter by execution state. If not specified, executions in all states are
  /// returned.
  Future<ListPipelineExecutionsResponse> listPipelineExecutions({
    required String pipelineName,
    required String workspaceName,
    DateTime? endTimeAfter,
    DateTime? endTimeBefore,
    int? maxResults,
    String? nextToken,
    DateTime? startTimeAfter,
    DateTime? startTimeBefore,
    PipelineExecutionState? state,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (endTimeAfter != null)
        'endTimeAfter': [_s.iso8601ToJson(endTimeAfter).toString()],
      if (endTimeBefore != null)
        'endTimeBefore': [_s.iso8601ToJson(endTimeBefore).toString()],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
      if (startTimeAfter != null)
        'startTimeAfter': [_s.iso8601ToJson(startTimeAfter).toString()],
      if (startTimeBefore != null)
        'startTimeBefore': [_s.iso8601ToJson(startTimeBefore).toString()],
      if (state != null) 'state': [state.value],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/pipelines/${Uri.encodeComponent(pipelineName)}/executions',
      queryParams: $query,
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return ListPipelineExecutionsResponse.fromJson(response);
  }

  /// Lists pipelines in a workspace. To get complete details about a pipeline,
  /// use <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_DescribePipeline.html">DescribePipeline</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  /// Default: 50.
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<ListPipelinesResponse> listPipelines({
    required String workspaceName,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/workspaces/${Uri.encodeComponent(workspaceName)}/pipelines',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListPipelinesResponse.fromJson(response);
  }

  /// Retrieves a paginated list of IoT SiteWise Monitor portals.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  ///
  /// Default: 50
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<ListPortalsResponse> listPortals({
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/portals',
      queryParams: $query,
      hostPrefix: 'monitor.',
      exceptionFnMap: _exceptionFns,
    );
    return ListPortalsResponse.fromJson(response);
  }

  /// Retrieves a paginated list of assets associated with an IoT SiteWise
  /// Monitor project.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [projectId] :
  /// The ID of the project.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  ///
  /// Default: 50
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<ListProjectAssetsResponse> listProjectAssets({
    required String projectId,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/projects/${Uri.encodeComponent(projectId)}/assets',
      queryParams: $query,
      hostPrefix: 'monitor.',
      exceptionFnMap: _exceptionFns,
    );
    return ListProjectAssetsResponse.fromJson(response);
  }

  /// Retrieves a paginated list of projects for an IoT SiteWise Monitor portal.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [portalId] :
  /// The ID of the portal.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  ///
  /// Default: 50
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<ListProjectsResponse> listProjects({
    required String portalId,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      'portalId': [portalId],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/projects',
      queryParams: $query,
      hostPrefix: 'monitor.',
      exceptionFnMap: _exceptionFns,
    );
    return ListProjectsResponse.fromJson(response);
  }

  /// Retrieves a paginated list of queries for a workspace.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace to list queries for.
  ///
  /// Parameter [filter] :
  /// An optional filter to return only queries with the specified status. The
  /// value must be one of the supported query statuses: SUBMITTED, RUNNING,
  /// COMPLETED, FAILED, CANCELED, or CANCELING.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<ListQueriesResponse> listQueries({
    required String workspaceName,
    String? filter,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      10000,
    );
    final $query = <String, List<String>>{
      if (filter != null) 'filter': [filter],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/workspaces/${Uri.encodeComponent(workspaceName)}/queries',
      queryParams: $query,
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return ListQueriesResponse.fromJson(response);
  }

  /// Lists the searches in a workspace, most recently started first. Results
  /// can be narrowed with optional filters (status, search type, group, and
  /// started-at time range) and are paginated: when <code>nextToken</code> is
  /// present, pass it on a subsequent call to retrieve the next page.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace whose searches are listed.
  ///
  /// Parameter [listSearchesFilters] :
  /// Optional filters that restrict which searches are returned.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of searches to return in a single page. Valid range is
  /// 1 to 1,000; if omitted, a service-defined default is used.
  ///
  /// Parameter [nextToken] :
  /// The pagination token returned by a previous ListSearches call. Provide it
  /// to retrieve the next page; omit it to retrieve the first page.
  Future<ListSearchesResponse> listSearches({
    required String workspaceName,
    ListSearchesFilters? listSearchesFilters,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      1000,
    );
    final $payload = <String, dynamic>{
      if (listSearchesFilters != null)
        'listSearchesFilters': listSearchesFilters,
      if (maxResults != null) 'maxResults': maxResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/searches/list',
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return ListSearchesResponse.fromJson(response);
  }

  /// Retrieves the list of tags for an IoT SiteWise resource.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [resourceArn] :
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the resource.
  Future<ListTagsForResourceResponse> listTagsForResource({
    required String resourceArn,
  }) async {
    final $query = <String, List<String>>{
      'resourceArn': [resourceArn],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/tags',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListTagsForResourceResponse.fromJson(response);
  }

  /// Lists tasks in a workspace. To get complete details about a task, use <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_DescribeTask.html">DescribeTask</a>.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  /// Default: 50.
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<ListTasksResponse> listTasks({
    required String workspaceName,
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/workspaces/${Uri.encodeComponent(workspaceName)}/tasks',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListTasksResponse.fromJson(response);
  }

  /// Retrieves a paginated list of time series (data streams).
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [aliasPrefix] :
  /// The alias prefix of the time series.
  ///
  /// Parameter [assetId] :
  /// The ID of the asset in which the asset property was created. This can be
  /// either the actual ID in UUID format, or else <code>externalId:</code>
  /// followed by the external ID, if it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  ///
  /// Parameter [timeSeriesType] :
  /// The type of the time series. The time series type can be one of the
  /// following values:
  ///
  /// <ul>
  /// <li>
  /// <code>ASSOCIATED</code> – The time series is associated with an asset
  /// property.
  /// </li>
  /// <li>
  /// <code>DISASSOCIATED</code> – The time series isn't associated with any
  /// asset property.
  /// </li>
  /// </ul>
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace.
  Future<ListTimeSeriesResponse> listTimeSeries({
    String? aliasPrefix,
    String? assetId,
    int? maxResults,
    String? nextToken,
    ListTimeSeriesType? timeSeriesType,
    String? workspaceName,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (aliasPrefix != null) 'aliasPrefix': [aliasPrefix],
      if (assetId != null) 'assetId': [assetId],
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
      if (timeSeriesType != null) 'timeSeriesType': [timeSeriesType.value],
      if (workspaceName != null) 'workspaceName': [workspaceName],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/timeseries',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListTimeSeriesResponse.fromJson(response);
  }

  /// Retrieves a paginated list of workspaces. Use the <code>nextToken</code>
  /// parameter to retrieve additional results.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [maxResults] :
  /// The maximum number of results to return for each paginated request.
  /// Default: 50.
  ///
  /// Parameter [nextToken] :
  /// The token to be used for the next set of paginated results.
  Future<ListWorkspacesResponse> listWorkspaces({
    int? maxResults,
    String? nextToken,
  }) async {
    _s.validateNumRange(
      'maxResults',
      maxResults,
      1,
      250,
    );
    final $query = <String, List<String>>{
      if (maxResults != null) 'maxResults': [maxResults.toString()],
      if (nextToken != null) 'nextToken': [nextToken],
    };
    final response = await _protocol.send(
      payload: null,
      method: 'GET',
      requestUri: '/workspaces',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return ListWorkspacesResponse.fromJson(response);
  }

  /// Creates or updates an interface relationship between an asset model and an
  /// interface asset model. This operation applies an interface to an asset
  /// model.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetModelId] :
  /// The ID of the asset model. This can be either the actual ID in UUID
  /// format, or else externalId: followed by the external ID.
  ///
  /// Parameter [interfaceAssetModelId] :
  /// The ID of the interface asset model. This can be either the actual ID in
  /// UUID format, or else externalId: followed by the external ID.
  ///
  /// Parameter [propertyMappingConfiguration] :
  /// The configuration for mapping properties from the interface asset model to
  /// the asset model where the interface is applied. This configuration
  /// controls how properties are matched and created during the interface
  /// application process.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  Future<PutAssetModelInterfaceRelationshipResponse>
      putAssetModelInterfaceRelationship({
    required String assetModelId,
    required String interfaceAssetModelId,
    required PropertyMappingConfiguration propertyMappingConfiguration,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'propertyMappingConfiguration': propertyMappingConfiguration,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri:
          '/asset-models/${Uri.encodeComponent(assetModelId)}/interface/${Uri.encodeComponent(interfaceAssetModelId)}/asset-model-interface-relationship',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return PutAssetModelInterfaceRelationshipResponse.fromJson(response);
  }

  /// Sets the default encryption configuration for the Amazon Web Services
  /// account. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/key-management.html">Key
  /// management</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [encryptionType] :
  /// The type of encryption used for the encryption configuration.
  ///
  /// Parameter [kmsKeyId] :
  /// The Key ID of the customer managed key used for KMS encryption. This is
  /// required if you use <code>KMS_BASED_ENCRYPTION</code>.
  Future<PutDefaultEncryptionConfigurationResponse>
      putDefaultEncryptionConfiguration({
    required EncryptionType encryptionType,
    String? kmsKeyId,
  }) async {
    final $payload = <String, dynamic>{
      'encryptionType': encryptionType.value,
      if (kmsKeyId != null) 'kmsKeyId': kmsKeyId,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/configuration/account/encryption',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return PutDefaultEncryptionConfigurationResponse.fromJson(response);
  }

  /// Sets logging options for IoT SiteWise.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [loggingOptions] :
  /// The logging options to set.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace.
  Future<void> putLoggingOptions({
    required LoggingOptions loggingOptions,
    String? workspaceName,
  }) async {
    final $payload = <String, dynamic>{
      'loggingOptions': loggingOptions,
      if (workspaceName != null) 'workspaceName': workspaceName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/logging',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Configures storage settings for IoT SiteWise.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [storageType] :
  /// The storage tier that you specified for your data. The
  /// <code>storageType</code> parameter can be one of the following values:
  ///
  /// <ul>
  /// <li>
  /// <code>SITEWISE_DEFAULT_STORAGE</code> – IoT SiteWise saves your data into
  /// the hot tier. The hot tier is a service-managed database.
  /// </li>
  /// <li>
  /// <code>MULTI_LAYER_STORAGE</code> – IoT SiteWise saves your data in both
  /// the cold tier and the hot tier. The cold tier is a customer-managed Amazon
  /// S3 bucket.
  /// </li>
  /// </ul>
  ///
  /// Parameter [disallowIngestNullNaN] :
  /// Describes the configuration for ingesting NULL and NaN data. By default
  /// the feature is allowed. The feature is disallowed if the value is
  /// <code>true</code>.
  ///
  /// Parameter [disassociatedDataStorage] :
  /// Contains the storage configuration for time series (data streams) that
  /// aren't associated with asset properties. The
  /// <code>disassociatedDataStorage</code> can be one of the following values:
  ///
  /// <ul>
  /// <li>
  /// <code>ENABLED</code> – IoT SiteWise accepts time series that aren't
  /// associated with asset properties.
  /// <important>
  /// After the <code>disassociatedDataStorage</code> is enabled, you can't
  /// disable it.
  /// </important> </li>
  /// <li>
  /// <code>DISABLED</code> – IoT SiteWise doesn't accept time series (data
  /// streams) that aren't associated with asset properties.
  /// </li>
  /// </ul>
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/data-streams.html">Data
  /// streams</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [multiLayerStorage] :
  /// Identifies a storage destination. If you specified
  /// <code>MULTI_LAYER_STORAGE</code> for the storage type, you must specify a
  /// <code>MultiLayerStorage</code> object.
  ///
  /// Parameter [warmTier] :
  /// A service managed storage tier optimized for analytical queries. It stores
  /// periodically uploaded, buffered and historical data ingested with the
  /// CreaeBulkImportJob API.
  ///
  /// Parameter [warmTierRetentionPeriod] :
  /// Set this period to specify how long your data is stored in the warm tier
  /// before it is deleted. You can set this only if cold tier is enabled.
  Future<PutStorageConfigurationResponse> putStorageConfiguration({
    required StorageType storageType,
    bool? disallowIngestNullNaN,
    DisassociatedDataStorageState? disassociatedDataStorage,
    MultiLayerStorage? multiLayerStorage,
    RetentionPeriod? retentionPeriod,
    WarmTierState? warmTier,
    WarmTierRetentionPeriod? warmTierRetentionPeriod,
  }) async {
    final $payload = <String, dynamic>{
      'storageType': storageType.value,
      if (disallowIngestNullNaN != null)
        'disallowIngestNullNaN': disallowIngestNullNaN,
      if (disassociatedDataStorage != null)
        'disassociatedDataStorage': disassociatedDataStorage.value,
      if (multiLayerStorage != null) 'multiLayerStorage': multiLayerStorage,
      if (retentionPeriod != null) 'retentionPeriod': retentionPeriod,
      if (warmTier != null) 'warmTier': warmTier.value,
      if (warmTierRetentionPeriod != null)
        'warmTierRetentionPeriod': warmTierRetentionPeriod,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/configuration/account/storage',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return PutStorageConfigurationResponse.fromJson(response);
  }

  /// Starts execution of a pipeline in the specified workspace. Each compute
  /// node runs according to the DAG dependency order defined in the pipeline.
  /// Nodes without dependencies start immediately, while dependent nodes wait
  /// for all upstream nodes to complete successfully.
  ///
  /// You can provide runtime environment variable overrides that take the
  /// highest priority in the environment variable hierarchy, without modifying
  /// the pipeline definition.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [pipelineName] :
  /// The name of the pipeline to execute.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace containing the pipeline.
  ///
  /// Parameter [clientToken] :
  /// A unique, case-sensitive identifier that you provide to ensure the
  /// idempotency of the request. If you retry a request that completed
  /// successfully using the same client token, the server returns the cached
  /// result from the original successful request without performing the
  /// operation again.
  ///
  /// Parameter [executionEnvironmentVariableOverrides] :
  /// Runtime environment variable overrides for the execution. Includes global
  /// variables that apply to all compute nodes and computeNodes for per-node
  /// overrides. These take the highest priority in the environment variable
  /// hierarchy.
  ///
  /// Parameter [executionPriority] :
  /// Scheduling priority for the execution. Lower values indicate higher
  /// priority. Defaults to 2 when not specified.
  Future<StartPipelineExecutionResponse> startPipelineExecution({
    required String pipelineName,
    required String workspaceName,
    String? clientToken,
    ExecutionEnvironmentVariables? executionEnvironmentVariableOverrides,
    int? executionPriority,
  }) async {
    _s.validateNumRange(
      'executionPriority',
      executionPriority,
      0,
      2,
    );
    final $payload = <String, dynamic>{
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (executionEnvironmentVariableOverrides != null)
        'executionEnvironmentVariableOverrides':
            executionEnvironmentVariableOverrides,
      if (executionPriority != null) 'executionPriority': executionPriority,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/pipelines/${Uri.encodeComponent(pipelineName)}/executions',
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return StartPipelineExecutionResponse.fromJson(response);
  }

  /// Starts an asynchronous SQL query against workspace telemetry, annotations,
  /// data segment, and dataset data.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [queryStatement] :
  /// The SQL query to execute against the workspace telemetry, annotations,
  /// data segment, and dataset data.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace to query.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  Future<StartQueryResponse> startQuery({
    required String queryStatement,
    required String workspaceName,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'queryStatement': queryStatement,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/workspaces/${Uri.encodeComponent(workspaceName)}/queries',
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return StartQueryResponse.fromJson(response);
  }

  /// Starts an asynchronous search over the data in a workspace. The search
  /// runs in the background; the response returns immediately with a
  /// <code>searchId</code> and an initial status of <code>QUEUED</code>. Use
  /// <code>DescribeSearch</code> to poll for completion and
  /// <code>GetSearchResults</code> to retrieve the results once the search
  /// reaches <code>SUCCEEDED</code>. The request is idempotent on
  /// <code>clientToken</code>: repeating a call with the same token returns the
  /// original search instead of starting a new one.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [queryStatement] :
  /// The natural-language query describing the data to search for.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace whose data is searched.
  ///
  /// Parameter [clientToken] :
  /// A unique, case-sensitive identifier you provide to ensure the request is
  /// idempotent. Repeating a StartSearch call with the same
  /// <code>clientToken</code> returns the original search rather than starting
  /// a new one. If omitted, the SDK autogenerates one.
  ///
  /// Parameter [groupId] :
  /// An optional caller-supplied identifier used to group related searches
  /// together.
  ///
  /// Parameter [searchFilters] :
  /// Optional filters that restrict the search to a subset of the workspace's
  /// data.
  ///
  /// Parameter [searchType] :
  /// The search strategy to use. Defaults to <code>QUICK</code> when omitted.
  Future<StartSearchResponse> startSearch({
    required String queryStatement,
    required String workspaceName,
    String? clientToken,
    String? groupId,
    SearchFilters? searchFilters,
    SearchType? searchType,
  }) async {
    final $payload = <String, dynamic>{
      'queryStatement': queryStatement,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (groupId != null) 'groupId': groupId,
      if (searchFilters != null) 'searchFilters': searchFilters,
      if (searchType != null) 'searchType': searchType.value,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/workspaces/${Uri.encodeComponent(workspaceName)}/searches',
      hostPrefix: 'data.',
      exceptionFnMap: _exceptionFns,
    );
    return StartSearchResponse.fromJson(response);
  }

  /// Adds tags to an IoT SiteWise resource. If a tag already exists for the
  /// resource, this operation updates the tag's value.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [TooManyTagsException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [resourceArn] :
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the resource to tag.
  ///
  /// Parameter [tags] :
  /// A list of key-value pairs that contain metadata for the resource. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html">Tagging
  /// your IoT SiteWise resources</a> in the <i>IoT SiteWise User Guide</i>.
  Future<void> tagResource({
    required String resourceArn,
    required Map<String, String> tags,
  }) async {
    final $query = <String, List<String>>{
      'resourceArn': [resourceArn],
    };
    final $payload = <String, dynamic>{
      'tags': tags,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri: '/tags',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Removes a tag from an IoT SiteWise resource.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  /// May throw [UnauthorizedException].
  ///
  /// Parameter [resourceArn] :
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the resource to untag.
  ///
  /// Parameter [tagKeys] :
  /// A list of keys for tags to remove from the resource.
  Future<void> untagResource({
    required String resourceArn,
    required List<String> tagKeys,
  }) async {
    final $query = <String, List<String>>{
      'resourceArn': [resourceArn],
      'tagKeys': tagKeys,
    };
    final response = await _protocol.send(
      payload: null,
      method: 'DELETE',
      requestUri: '/tags',
      queryParams: $query,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// <important>
  /// The IoT SiteWise Monitor feature will no longer be open to new customers
  /// starting November 7, 2025. If you would like to use the IoT SiteWise
  /// Monitor feature, sign up prior to that date. Existing customers can
  /// continue to use the service as normal. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/appguide/iotsitewise-monitor-availability-change.html">IoT
  /// SiteWise Monitor availability change</a>.
  /// </important>
  /// Updates an existing access policy that specifies an identity's access to
  /// an IoT SiteWise Monitor portal or project resource.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [accessPolicyId] :
  /// The ID of the access policy.
  ///
  /// Parameter [accessPolicyIdentity] :
  /// The identity for this access policy. Choose an IAM Identity Center user,
  /// an IAM Identity Center group, or an IAM user.
  ///
  /// Parameter [accessPolicyPermission] :
  /// The permission level for this access policy. Note that a project
  /// <code>ADMINISTRATOR</code> is also known as a project owner.
  ///
  /// Parameter [accessPolicyResource] :
  /// The IoT SiteWise Monitor resource for this access policy. Choose either a
  /// portal or a project.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  Future<void> updateAccessPolicy({
    required String accessPolicyId,
    required Identity accessPolicyIdentity,
    required Permission accessPolicyPermission,
    required Resource accessPolicyResource,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'accessPolicyIdentity': accessPolicyIdentity,
      'accessPolicyPermission': accessPolicyPermission.value,
      'accessPolicyResource': accessPolicyResource,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/access-policies/${Uri.encodeComponent(accessPolicyId)}',
      hostPrefix: 'monitor.',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Updates an asset's name. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/update-assets-and-models.html">Updating
  /// assets and models</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetId] :
  /// The ID of the asset to update. This can be either the actual ID in UUID
  /// format, or else <code>externalId:</code> followed by the external ID, if
  /// it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [assetName] :
  /// A friendly name for the asset.
  ///
  /// Parameter [assetDescription] :
  /// A description for the asset.
  ///
  /// Parameter [assetExternalId] :
  /// An external ID to assign to the asset. The asset must not already have an
  /// external ID. The external ID must be unique within your Amazon Web
  /// Services account. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  Future<UpdateAssetResponse> updateAsset({
    required String assetId,
    required String assetName,
    String? assetDescription,
    String? assetExternalId,
    String? clientToken,
  }) async {
    final $payload = <String, dynamic>{
      'assetName': assetName,
      if (assetDescription != null) 'assetDescription': assetDescription,
      if (assetExternalId != null) 'assetExternalId': assetExternalId,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/assets/${Uri.encodeComponent(assetId)}',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateAssetResponse.fromJson(response);
  }

  /// Updates an asset model and all of the assets that were created from the
  /// model. Each asset created from the model inherits the updated asset
  /// model's property and hierarchy definitions. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/update-assets-and-models.html">Updating
  /// assets and models</a> in the <i>IoT SiteWise User Guide</i>.
  /// <important>
  /// If you remove a property from an asset model, IoT SiteWise deletes all
  /// previous data for that property. You can’t change the type or data type of
  /// an existing property.
  ///
  /// To replace an existing asset model property with a new one with the same
  /// <code>name</code>, do the following:
  /// <ol>
  /// <li>
  /// Submit an <code>UpdateAssetModel</code> request with the entire existing
  /// property removed.
  /// </li>
  /// <li>
  /// Submit a second <code>UpdateAssetModel</code> request that includes the
  /// new property. The new asset property will have the same <code>name</code>
  /// as the previous one and IoT SiteWise will generate a new unique
  /// <code>id</code>.
  /// </li> </ol> </important>
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [PreconditionFailedException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetModelId] :
  /// The ID of the asset model to update. This can be either the actual ID in
  /// UUID format, or else <code>externalId:</code> followed by the external ID,
  /// if it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [assetModelName] :
  /// A unique name for the asset model.
  ///
  /// Parameter [assetModelCompositeModels] :
  /// The composite models that are part of this asset model. It groups
  /// properties (such as attributes, measurements, transforms, and metrics) and
  /// child composite models that model parts of your industrial equipment. Each
  /// composite model has a type that defines the properties that the composite
  /// model supports. Use composite models to define alarms on this asset model.
  /// <note>
  /// When creating custom composite models, you need to use <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_CreateAssetModelCompositeModel.html">CreateAssetModelCompositeModel</a>.
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/create-custom-composite-models.html">Creating
  /// custom composite models (Components)</a> in the <i>IoT SiteWise User
  /// Guide</i>.
  /// </note>
  ///
  /// Parameter [assetModelDescription] :
  /// A description for the asset model.
  ///
  /// Parameter [assetModelExternalId] :
  /// An external ID to assign to the asset model. The asset model must not
  /// already have an external ID. The external ID must be unique within your
  /// Amazon Web Services account. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [assetModelHierarchies] :
  /// The updated hierarchy definitions of the asset model. Each hierarchy
  /// specifies an asset model whose assets can be children of any other assets
  /// created from this asset model. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-hierarchies.html">Asset
  /// hierarchies</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// You can specify up to 10 hierarchies per asset model. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/quotas.html">Quotas</a>
  /// in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [assetModelProperties] :
  /// The updated property definitions of the asset model. For more information,
  /// see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-properties.html">Asset
  /// properties</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// You can specify up to 200 properties per asset model. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/quotas.html">Quotas</a>
  /// in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  ///
  /// Parameter [ifMatch] :
  /// The expected current entity tag (ETag) for the asset model’s latest or
  /// active version (specified using <code>matchForVersionType</code>). The
  /// update request is rejected if the tag does not match the latest or active
  /// version's current entity tag. See <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/opt-locking-for-model.html">Optimistic
  /// locking for asset model writes</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [ifNoneMatch] :
  /// Accepts <b>*</b> to reject the update request if an active version
  /// (specified using <code>matchForVersionType</code> as <code>ACTIVE</code>)
  /// already exists for the asset model.
  ///
  /// Parameter [matchForVersionType] :
  /// Specifies the asset model version type (<code>LATEST</code> or
  /// <code>ACTIVE</code>) used in conjunction with <code>If-Match</code> or
  /// <code>If-None-Match</code> headers to determine the target ETag for the
  /// update operation.
  Future<UpdateAssetModelResponse> updateAssetModel({
    required String assetModelId,
    required String assetModelName,
    List<AssetModelCompositeModel>? assetModelCompositeModels,
    String? assetModelDescription,
    String? assetModelExternalId,
    List<AssetModelHierarchy>? assetModelHierarchies,
    List<AssetModelProperty>? assetModelProperties,
    String? clientToken,
    String? ifMatch,
    String? ifNoneMatch,
    AssetModelVersionType? matchForVersionType,
  }) async {
    final headers = <String, String>{
      if (ifMatch != null) 'If-Match': ifMatch.toString(),
      if (ifNoneMatch != null) 'If-None-Match': ifNoneMatch.toString(),
      if (matchForVersionType != null)
        'Match-For-Version-Type': matchForVersionType.value,
    };
    final $payload = <String, dynamic>{
      'assetModelName': assetModelName,
      if (assetModelCompositeModels != null)
        'assetModelCompositeModels': assetModelCompositeModels,
      if (assetModelDescription != null)
        'assetModelDescription': assetModelDescription,
      if (assetModelExternalId != null)
        'assetModelExternalId': assetModelExternalId,
      if (assetModelHierarchies != null)
        'assetModelHierarchies': assetModelHierarchies,
      if (assetModelProperties != null)
        'assetModelProperties': assetModelProperties,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/asset-models/${Uri.encodeComponent(assetModelId)}',
      headers: headers,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateAssetModelResponse.fromJson(response);
  }

  /// Updates a composite model and all of the assets that were created from the
  /// model. Each asset created from the model inherits the updated asset
  /// model's property and hierarchy definitions. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/update-assets-and-models.html">Updating
  /// assets and models</a> in the <i>IoT SiteWise User Guide</i>.
  /// <important>
  /// If you remove a property from a composite asset model, IoT SiteWise
  /// deletes all previous data for that property. You can’t change the type or
  /// data type of an existing property.
  ///
  /// To replace an existing composite asset model property with a new one with
  /// the same <code>name</code>, do the following:
  /// <ol>
  /// <li>
  /// Submit an <code>UpdateAssetModelCompositeModel</code> request with the
  /// entire existing property removed.
  /// </li>
  /// <li>
  /// Submit a second <code>UpdateAssetModelCompositeModel</code> request that
  /// includes the new property. The new asset property will have the same
  /// <code>name</code> as the previous one and IoT SiteWise will generate a new
  /// unique <code>id</code>.
  /// </li> </ol> </important>
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [PreconditionFailedException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetModelCompositeModelId] :
  /// The ID of a composite model on this asset model.
  ///
  /// Parameter [assetModelCompositeModelName] :
  /// A unique name for the composite model.
  ///
  /// Parameter [assetModelId] :
  /// The ID of the asset model, in UUID format.
  ///
  /// Parameter [assetModelCompositeModelDescription] :
  /// A description for the composite model.
  ///
  /// Parameter [assetModelCompositeModelExternalId] :
  /// An external ID to assign to the asset model. You can only set the external
  /// ID of the asset model if it wasn't set when it was created, or you're
  /// setting it to the exact same thing as when it was created.
  ///
  /// Parameter [assetModelCompositeModelProperties] :
  /// The property definitions of the composite model. For more information, see
  /// <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/custom-composite-models.html#inline-composite-models">
  /// Inline custom composite models</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// You can specify up to 200 properties per composite model. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/quotas.html">Quotas</a>
  /// in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  ///
  /// Parameter [ifMatch] :
  /// The expected current entity tag (ETag) for the asset model’s latest or
  /// active version (specified using <code>matchForVersionType</code>). The
  /// update request is rejected if the tag does not match the latest or active
  /// version's current entity tag. See <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/opt-locking-for-model.html">Optimistic
  /// locking for asset model writes</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [ifNoneMatch] :
  /// Accepts <b>*</b> to reject the update request if an active version
  /// (specified using <code>matchForVersionType</code> as <code>ACTIVE</code>)
  /// already exists for the asset model.
  ///
  /// Parameter [matchForVersionType] :
  /// Specifies the asset model version type (<code>LATEST</code> or
  /// <code>ACTIVE</code>) used in conjunction with <code>If-Match</code> or
  /// <code>If-None-Match</code> headers to determine the target ETag for the
  /// update operation.
  Future<UpdateAssetModelCompositeModelResponse>
      updateAssetModelCompositeModel({
    required String assetModelCompositeModelId,
    required String assetModelCompositeModelName,
    required String assetModelId,
    String? assetModelCompositeModelDescription,
    String? assetModelCompositeModelExternalId,
    List<AssetModelProperty>? assetModelCompositeModelProperties,
    String? clientToken,
    String? ifMatch,
    String? ifNoneMatch,
    AssetModelVersionType? matchForVersionType,
  }) async {
    final headers = <String, String>{
      if (ifMatch != null) 'If-Match': ifMatch.toString(),
      if (ifNoneMatch != null) 'If-None-Match': ifNoneMatch.toString(),
      if (matchForVersionType != null)
        'Match-For-Version-Type': matchForVersionType.value,
    };
    final $payload = <String, dynamic>{
      'assetModelCompositeModelName': assetModelCompositeModelName,
      if (assetModelCompositeModelDescription != null)
        'assetModelCompositeModelDescription':
            assetModelCompositeModelDescription,
      if (assetModelCompositeModelExternalId != null)
        'assetModelCompositeModelExternalId':
            assetModelCompositeModelExternalId,
      if (assetModelCompositeModelProperties != null)
        'assetModelCompositeModelProperties':
            assetModelCompositeModelProperties,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri:
          '/asset-models/${Uri.encodeComponent(assetModelId)}/composite-models/${Uri.encodeComponent(assetModelCompositeModelId)}',
      headers: headers,
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateAssetModelCompositeModelResponse.fromJson(response);
  }

  /// Updates an asset property's alias and notification state.
  /// <important>
  /// This operation overwrites the property's existing alias and notification
  /// state. To keep your existing property's alias or notification state, you
  /// must include the existing values in the UpdateAssetProperty request. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_DescribeAssetProperty.html">DescribeAssetProperty</a>.
  /// </important>
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [assetId] :
  /// The ID of the asset to be updated. This can be either the actual ID in
  /// UUID format, or else <code>externalId:</code> followed by the external ID,
  /// if it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [propertyId] :
  /// The ID of the asset property to be updated. This can be either the actual
  /// ID in UUID format, or else <code>externalId:</code> followed by the
  /// external ID, if it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  ///
  /// Parameter [propertyAlias] :
  /// The alias that identifies the property, such as an OPC-UA server data
  /// stream path (for example,
  /// <code>/company/windfarm/3/turbine/7/temperature</code>). For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html">Mapping
  /// industrial data streams to asset properties</a> in the <i>IoT SiteWise
  /// User Guide</i>.
  ///
  /// If you omit this parameter, the alias is removed from the property.
  ///
  /// Parameter [propertyNotificationState] :
  /// The MQTT notification state (enabled or disabled) for this asset property.
  /// When the notification state is enabled, IoT SiteWise publishes property
  /// value updates to a unique MQTT topic. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/interact-with-other-services.html">Interacting
  /// with other services</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// If you omit this parameter, the notification state is set to
  /// <code>DISABLED</code>.
  ///
  /// Parameter [propertyUnit] :
  /// The unit of measure (such as Newtons or RPM) of the asset property. If you
  /// don't specify a value for this parameter, the service uses the value of
  /// the <code>assetModelProperty</code> in the asset model.
  Future<void> updateAssetProperty({
    required String assetId,
    required String propertyId,
    String? clientToken,
    String? propertyAlias,
    PropertyNotificationState? propertyNotificationState,
    String? propertyUnit,
  }) async {
    final $payload = <String, dynamic>{
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (propertyAlias != null) 'propertyAlias': propertyAlias,
      if (propertyNotificationState != null)
        'propertyNotificationState': propertyNotificationState.value,
      if (propertyUnit != null) 'propertyUnit': propertyUnit,
    };
    await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri:
          '/assets/${Uri.encodeComponent(assetId)}/properties/${Uri.encodeComponent(propertyId)}',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Updates the computation model.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [computationModelConfiguration] :
  /// The configuration for the computation model.
  ///
  /// Parameter [computationModelDataBinding] :
  /// The data binding for the computation model. Key is a variable name defined
  /// in configuration. Value is a <code>ComputationModelDataBindingValue</code>
  /// referenced by the variable.
  ///
  /// Parameter [computationModelId] :
  /// The ID of the computation model.
  ///
  /// Parameter [computationModelName] :
  /// The name of the computation model.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  ///
  /// Parameter [computationModelDescription] :
  /// The description of the computation model.
  Future<UpdateComputationModelResponse> updateComputationModel({
    required ComputationModelConfiguration computationModelConfiguration,
    required Map<String, ComputationModelDataBindingValue>
        computationModelDataBinding,
    required String computationModelId,
    required String computationModelName,
    String? clientToken,
    String? computationModelDescription,
  }) async {
    final $payload = <String, dynamic>{
      'computationModelConfiguration': computationModelConfiguration,
      'computationModelDataBinding': computationModelDataBinding,
      'computationModelName': computationModelName,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (computationModelDescription != null)
        'computationModelDescription': computationModelDescription,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/computation-models/${Uri.encodeComponent(computationModelId)}',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateComputationModelResponse.fromJson(response);
  }

  /// <important>
  /// The IoT SiteWise Monitor feature will no longer be open to new customers
  /// starting November 7, 2025. If you would like to use the IoT SiteWise
  /// Monitor feature, sign up prior to that date. Existing customers can
  /// continue to use the service as normal. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/appguide/iotsitewise-monitor-availability-change.html">IoT
  /// SiteWise Monitor availability change</a>.
  /// </important>
  /// Updates an IoT SiteWise Monitor dashboard.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [dashboardDefinition] :
  /// The new dashboard definition, as specified in a JSON literal.
  ///
  /// <ul>
  /// <li>
  /// IoT SiteWise Monitor (Classic) see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/create-dashboards-using-aws-cli.html">Create
  /// dashboards (CLI)</a>
  /// </li>
  /// <li>
  /// IoT SiteWise Monitor (AI-aware) see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/create-dashboards-ai-dashboard-cli.html">Create
  /// dashboards (CLI)</a>
  /// </li>
  /// </ul>
  /// in the <i>IoT SiteWise User Guide</i>
  ///
  /// Parameter [dashboardId] :
  /// The ID of the dashboard to update.
  ///
  /// Parameter [dashboardName] :
  /// A new friendly name for the dashboard.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  ///
  /// Parameter [dashboardDescription] :
  /// A new description for the dashboard.
  Future<void> updateDashboard({
    required String dashboardDefinition,
    required String dashboardId,
    required String dashboardName,
    String? clientToken,
    String? dashboardDescription,
  }) async {
    final $payload = <String, dynamic>{
      'dashboardDefinition': dashboardDefinition,
      'dashboardName': dashboardName,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (dashboardDescription != null)
        'dashboardDescription': dashboardDescription,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/dashboards/${Uri.encodeComponent(dashboardId)}',
      hostPrefix: 'monitor.',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Updates a dataset.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceAlreadyExistsException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [datasetId] :
  /// The ID of the dataset.
  ///
  /// Parameter [datasetName] :
  /// The name of the dataset.
  ///
  /// Parameter [datasetSource] :
  /// The data source for the dataset.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  ///
  /// Parameter [datasetConfig] :
  /// The updated configuration for the dataset.
  ///
  /// Parameter [datasetDescription] :
  /// A description about the dataset, and its functionality.
  ///
  /// Parameter [metadata] :
  /// The updated metadata for the dataset.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace that contains the dataset.
  Future<UpdateDatasetResponse> updateDataset({
    required String datasetId,
    required String datasetName,
    required DatasetSource datasetSource,
    String? clientToken,
    DatasetConfig? datasetConfig,
    String? datasetDescription,
    Map<String, String>? metadata,
    String? workspaceName,
  }) async {
    final $payload = <String, dynamic>{
      'datasetName': datasetName,
      'datasetSource': datasetSource,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (datasetConfig != null) 'datasetConfig': datasetConfig,
      if (datasetDescription != null) 'datasetDescription': datasetDescription,
      if (metadata != null) 'metadata': metadata,
      if (workspaceName != null) 'workspaceName': workspaceName,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/datasets/${Uri.encodeComponent(datasetId)}',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateDatasetResponse.fromJson(response);
  }

  /// Updates a gateway's name.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [gatewayId] :
  /// The ID of the gateway to update.
  ///
  /// Parameter [gatewayName] :
  /// A unique name for the gateway.
  Future<void> updateGateway({
    required String gatewayId,
    required String gatewayName,
  }) async {
    final $payload = <String, dynamic>{
      'gatewayName': gatewayName,
    };
    await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/20200301/gateways/${Uri.encodeComponent(gatewayId)}',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Updates a gateway capability configuration or defines a new capability
  /// configuration. Each gateway capability defines data sources for a gateway.
  ///
  /// Important workflow notes:
  ///
  /// Each gateway capability defines data sources for a gateway. This is the
  /// namespace of the gateway capability.
  ///
  /// . The namespace follows the format
  /// <code>service:capability:version</code>, where:
  ///
  /// <ul>
  /// <li>
  /// <code>service</code> - The service providing the capability, or
  /// <code>iotsitewise</code>.
  /// </li>
  /// <li>
  /// <code>capability</code> - The specific capability type. Options include:
  /// <code>opcuacollector</code> for the OPC UA data source collector, or
  /// <code>publisher</code> for data publisher capability.
  /// </li>
  /// <li>
  /// <code>version</code> - The version number of the capability. Option
  /// include <code>2</code> for Classic streams, V2 gateways, and
  /// <code>3</code> for MQTT-enabled, V3 gateways.
  /// </li>
  /// </ul>
  /// After updating a capability configuration, the sync status becomes
  /// <code>OUT_OF_SYNC</code> until the gateway processes the configuration.Use
  /// <code>DescribeGatewayCapabilityConfiguration</code> to check the sync
  /// status and verify the configuration was applied.
  ///
  /// A gateway can have multiple capability configurations with different
  /// namespaces.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [capabilityConfiguration] :
  /// The JSON document that defines the configuration for the gateway
  /// capability. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/configure-sources.html#configure-source-cli">Configuring
  /// data sources (CLI)</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// Parameter [capabilityNamespace] :
  /// The namespace of the gateway capability configuration to be updated. For
  /// example, if you configure OPC UA sources for an MQTT-enabled gateway, your
  /// OPC-UA capability configuration has the namespace
  /// <code>iotsitewise:opcuacollector:3</code>.
  ///
  /// Parameter [gatewayId] :
  /// The ID of the gateway to be updated.
  Future<UpdateGatewayCapabilityConfigurationResponse>
      updateGatewayCapabilityConfiguration({
    required String capabilityConfiguration,
    required String capabilityNamespace,
    required String gatewayId,
  }) async {
    final $payload = <String, dynamic>{
      'capabilityConfiguration': capabilityConfiguration,
      'capabilityNamespace': capabilityNamespace,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'POST',
      requestUri:
          '/20200301/gateways/${Uri.encodeComponent(gatewayId)}/capability',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateGatewayCapabilityConfigurationResponse.fromJson(response);
  }

  /// Updates an existing pipeline in the specified workspace. Only the fields
  /// provided in the request are updated; fields not included in the request
  /// are preserved unchanged. You can update the pipeline description,
  /// environment variables, and the list of compute nodes independently.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [LimitExceededException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [pipelineName] :
  /// The name of the pipeline to update.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace.
  ///
  /// Parameter [computations] :
  /// Updated list of compute nodes forming the pipeline DAG.
  ///
  /// Parameter [description] :
  /// A new description for the pipeline.
  ///
  /// Parameter [environmentVariables] :
  /// Updated environment variables shared across all compute nodes.
  Future<UpdatePipelineResponse> updatePipeline({
    required String pipelineName,
    required String workspaceName,
    List<ComputeNode>? computations,
    String? description,
    Map<String, String>? environmentVariables,
  }) async {
    final $payload = <String, dynamic>{
      if (computations != null) 'computations': computations,
      if (description != null) 'description': description,
      if (environmentVariables != null)
        'environmentVariables': environmentVariables,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/pipelines/${Uri.encodeComponent(pipelineName)}',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return UpdatePipelineResponse.fromJson(response);
  }

  /// <important>
  /// The IoT SiteWise Monitor feature will no longer be open to new customers
  /// starting November 7, 2025. If you would like to use the IoT SiteWise
  /// Monitor feature, sign up prior to that date. Existing customers can
  /// continue to use the service as normal. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/appguide/iotsitewise-monitor-availability-change.html">IoT
  /// SiteWise Monitor availability change</a>.
  /// </important>
  /// Updates an IoT SiteWise Monitor portal.
  ///
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [portalContactEmail] :
  /// The Amazon Web Services administrator's contact email address.
  ///
  /// Parameter [portalId] :
  /// The ID of the portal to update.
  ///
  /// Parameter [portalName] :
  /// A new friendly name for the portal.
  ///
  /// Parameter [roleArn] :
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of a service role that allows the portal's users to access your IoT
  /// SiteWise resources on your behalf. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/monitor-service-role.html">Using
  /// service roles for IoT SiteWise Monitor</a> in the <i>IoT SiteWise User
  /// Guide</i>.
  ///
  /// Parameter [alarms] :
  /// Contains the configuration information of an alarm created in an IoT
  /// SiteWise Monitor portal. You can use the alarm to monitor an asset
  /// property and get notified when the asset property value is outside a
  /// specified range. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/appguide/monitor-alarms.html">Monitoring
  /// with alarms</a> in the <i>IoT SiteWise Application Guide</i>.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  ///
  /// Parameter [notificationSenderEmail] :
  /// The email address that sends alarm notifications.
  ///
  /// Parameter [portalDescription] :
  /// A new description for the portal.
  ///
  /// Parameter [portalType] :
  /// Define the type of portal. The value for IoT SiteWise Monitor (Classic) is
  /// <code>SITEWISE_PORTAL_V1</code>. The value for IoT SiteWise Monitor
  /// (AI-aware) is <code>SITEWISE_PORTAL_V2</code>.
  ///
  /// Parameter [portalTypeConfiguration] :
  /// The configuration entry associated with the specific portal type. The
  /// value for IoT SiteWise Monitor (Classic) is
  /// <code>SITEWISE_PORTAL_V1</code>. The value for IoT SiteWise Monitor
  /// (AI-aware) is <code>SITEWISE_PORTAL_V2</code>.
  Future<UpdatePortalResponse> updatePortal({
    required String portalContactEmail,
    required String portalId,
    required String portalName,
    required String roleArn,
    Alarms? alarms,
    String? clientToken,
    String? notificationSenderEmail,
    String? portalDescription,
    Image? portalLogoImage,
    PortalType? portalType,
    Map<String, PortalTypeEntry>? portalTypeConfiguration,
  }) async {
    final $payload = <String, dynamic>{
      'portalContactEmail': portalContactEmail,
      'portalName': portalName,
      'roleArn': roleArn,
      if (alarms != null) 'alarms': alarms,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (notificationSenderEmail != null)
        'notificationSenderEmail': notificationSenderEmail,
      if (portalDescription != null) 'portalDescription': portalDescription,
      if (portalLogoImage != null) 'portalLogoImage': portalLogoImage,
      if (portalType != null) 'portalType': portalType.value,
      if (portalTypeConfiguration != null)
        'portalTypeConfiguration': portalTypeConfiguration,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/portals/${Uri.encodeComponent(portalId)}',
      hostPrefix: 'monitor.',
      exceptionFnMap: _exceptionFns,
    );
    return UpdatePortalResponse.fromJson(response);
  }

  /// <important>
  /// The IoT SiteWise Monitor feature will no longer be open to new customers
  /// starting November 7, 2025. If you would like to use the IoT SiteWise
  /// Monitor feature, sign up prior to that date. Existing customers can
  /// continue to use the service as normal. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/appguide/iotsitewise-monitor-availability-change.html">IoT
  /// SiteWise Monitor availability change</a>.
  /// </important>
  /// Updates an IoT SiteWise Monitor project.
  ///
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [projectId] :
  /// The ID of the project to update.
  ///
  /// Parameter [projectName] :
  /// A new friendly name for the project.
  ///
  /// Parameter [clientToken] :
  /// A unique case-sensitive identifier that you can provide to ensure the
  /// idempotency of the request. Don't reuse this client token if a new
  /// idempotent request is required.
  ///
  /// Parameter [projectDescription] :
  /// A new description for the project.
  Future<void> updateProject({
    required String projectId,
    required String projectName,
    String? clientToken,
    String? projectDescription,
  }) async {
    final $payload = <String, dynamic>{
      'projectName': projectName,
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (projectDescription != null) 'projectDescription': projectDescription,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/projects/${Uri.encodeComponent(projectId)}',
      hostPrefix: 'monitor.',
      exceptionFnMap: _exceptionFns,
    );
  }

  /// Updates an existing task in the specified workspace. Only the fields
  /// provided in the request are updated; fields not included in the request
  /// are preserved unchanged.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [taskName] :
  /// The name of the task to update.
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace.
  ///
  /// Parameter [description] :
  /// A new description for the task.
  ///
  /// Parameter [taskConfiguration] :
  /// The updated task execution configuration.
  Future<UpdateTaskResponse> updateTask({
    required String taskName,
    required String workspaceName,
    String? description,
    TaskConfiguration? taskConfiguration,
  }) async {
    final $payload = <String, dynamic>{
      if (description != null) 'description': description,
      if (taskConfiguration != null) 'taskConfiguration': taskConfiguration,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri:
          '/workspaces/${Uri.encodeComponent(workspaceName)}/tasks/${Uri.encodeComponent(taskName)}',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateTaskResponse.fromJson(response);
  }

  /// Updates a workspace. You can update only workspaces in the
  /// <code>ACTIVE</code> or <code>FAILED</code> state. Fields that you omit
  /// from the request are left unchanged. To recover a workspace in the
  /// <code>FAILED</code> state, call this operation and supply its encryption
  /// configuration again.
  ///
  /// May throw [AccessDeniedException].
  /// May throw [ConflictingOperationException].
  /// May throw [InternalFailureException].
  /// May throw [InvalidRequestException].
  /// May throw [ResourceNotFoundException].
  /// May throw [ThrottlingException].
  ///
  /// Parameter [workspaceName] :
  /// The name of the workspace to update.
  ///
  /// Parameter [clientToken] :
  /// A unique, case-sensitive identifier that you provide to ensure that the
  /// request is idempotent. If you retry a request that completed successfully
  /// using the same client token, the retry succeeds without performing any
  /// further actions.
  ///
  /// Parameter [encryptionConfiguration] :
  /// The encryption configuration for the workspace. Omit this field to leave
  /// encryption unchanged. After a customer managed key configuration becomes
  /// active, the key can't be changed; supplying the same key is accepted.
  ///
  /// Parameter [workspaceDescription] :
  /// A new description for the workspace.
  Future<UpdateWorkspaceResponse> updateWorkspace({
    required String workspaceName,
    String? clientToken,
    WorkspaceEncryptionConfiguration? encryptionConfiguration,
    String? workspaceDescription,
  }) async {
    final $payload = <String, dynamic>{
      'clientToken': clientToken ?? _s.generateIdempotencyToken(),
      if (encryptionConfiguration != null)
        'encryptionConfiguration': encryptionConfiguration,
      if (workspaceDescription != null)
        'workspaceDescription': workspaceDescription,
    };
    final response = await _protocol.send(
      payload: $payload,
      method: 'PUT',
      requestUri: '/workspaces/${Uri.encodeComponent(workspaceName)}',
      hostPrefix: 'api.',
      exceptionFnMap: _exceptionFns,
    );
    return UpdateWorkspaceResponse.fromJson(response);
  }
}

/// Your request has conflicting operations. This can occur if you're trying to
/// perform more than one operation on the same resource at the same time.
///
/// @nodoc
class ConflictingOperationException implements _s.AwsException {
  final String? message;

  /// The ARN of the resource that conflicts with this operation.
  final String? resourceArn;

  /// The ID of the resource that conflicts with this operation.
  final String? resourceId;

  ConflictingOperationException({
    this.message,
    this.resourceArn,
    this.resourceId,
  });

  factory ConflictingOperationException.fromJson(Map<String, dynamic> json) {
    return ConflictingOperationException(
      message: json['message'] as String?,
      resourceArn: json['resourceArn'] as String?,
      resourceId: json['resourceId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final message = this.message;
    final resourceArn = this.resourceArn;
    final resourceId = this.resourceId;
    return {
      if (message != null) 'message': message,
      if (resourceArn != null) 'resourceArn': resourceArn,
      if (resourceId != null) 'resourceId': resourceId,
    };
  }
}

/// IoT SiteWise can't process your request right now. Try again later.
///
/// @nodoc
class InternalFailureException implements _s.AwsException {
  final String? message;

  InternalFailureException({
    this.message,
  });

  factory InternalFailureException.fromJson(Map<String, dynamic> json) {
    return InternalFailureException(
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final message = this.message;
    return {
      if (message != null) 'message': message,
    };
  }
}

/// The request isn't valid. This can occur if your request contains malformed
/// JSON or unsupported characters. Check your request and try again.
///
/// @nodoc
class InvalidRequestException implements _s.AwsException {
  final String? message;

  InvalidRequestException({
    this.message,
  });

  factory InvalidRequestException.fromJson(Map<String, dynamic> json) {
    return InvalidRequestException(
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final message = this.message;
    return {
      if (message != null) 'message': message,
    };
  }
}

/// You've reached the quota for a resource. For example, this can occur if
/// you're trying to associate more than the allowed number of child assets or
/// attempting to create more than the allowed number of properties for an asset
/// model.
///
/// For more information, see <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/quotas.html">Quotas</a>
/// in the <i>IoT SiteWise User Guide</i>.
///
/// @nodoc
class LimitExceededException implements _s.AwsException {
  final String? message;

  LimitExceededException({
    this.message,
  });

  factory LimitExceededException.fromJson(Map<String, dynamic> json) {
    return LimitExceededException(
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final message = this.message;
    return {
      if (message != null) 'message': message,
    };
  }
}

/// The requested resource can't be found.
///
/// @nodoc
class ResourceNotFoundException implements _s.AwsException {
  final String? message;

  ResourceNotFoundException({
    this.message,
  });

  factory ResourceNotFoundException.fromJson(Map<String, dynamic> json) {
    return ResourceNotFoundException(
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final message = this.message;
    return {
      if (message != null) 'message': message,
    };
  }
}

/// Your request exceeded a rate limit. For example, you might have exceeded the
/// number of IoT SiteWise assets that can be created per second, the allowed
/// number of messages per second, and so on.
///
/// For more information, see <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/quotas.html">Quotas</a>
/// in the <i>IoT SiteWise User Guide</i>.
///
/// @nodoc
class ThrottlingException implements _s.AwsException {
  final String? message;

  ThrottlingException({
    this.message,
  });

  factory ThrottlingException.fromJson(Map<String, dynamic> json) {
    return ThrottlingException(
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final message = this.message;
    return {
      if (message != null) 'message': message,
    };
  }
}

/// @nodoc
class BatchAssociateDataSegmentsToDatasetResponse {
  /// The ID of the dataset.
  final String datasetId;

  /// The version of the dataset after association.
  final String datasetVersion;

  /// A list of data segment associations that failed.
  final List<FailedDataSegmentAssociation> failedAssociations;

  BatchAssociateDataSegmentsToDatasetResponse({
    required this.datasetId,
    required this.datasetVersion,
    required this.failedAssociations,
  });

  factory BatchAssociateDataSegmentsToDatasetResponse.fromJson(
      Map<String, dynamic> json) {
    return BatchAssociateDataSegmentsToDatasetResponse(
      datasetId: (json['datasetId'] as String?) ?? '',
      datasetVersion: (json['datasetVersion'] as String?) ?? '',
      failedAssociations: ((json['failedAssociations'] as List?) ?? const [])
          .nonNulls
          .map((e) =>
              FailedDataSegmentAssociation.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final datasetId = this.datasetId;
    final datasetVersion = this.datasetVersion;
    final failedAssociations = this.failedAssociations;
    return {
      'datasetId': datasetId,
      'datasetVersion': datasetVersion,
      'failedAssociations': failedAssociations,
    };
  }
}

/// @nodoc
class BatchAssociateProjectAssetsResponse {
  /// A list of associated error information, if any.
  final List<AssetErrorDetails>? errors;

  BatchAssociateProjectAssetsResponse({
    this.errors,
  });

  factory BatchAssociateProjectAssetsResponse.fromJson(
      Map<String, dynamic> json) {
    return BatchAssociateProjectAssetsResponse(
      errors: (json['errors'] as List?)
          ?.nonNulls
          .map((e) => AssetErrorDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final errors = this.errors;
    return {
      if (errors != null) 'errors': errors,
    };
  }
}

/// @nodoc
class BatchDeleteDatasetDataSegmentsResponse {
  /// The ID of the dataset.
  final String datasetId;

  /// The version of the dataset after deletion.
  final String datasetVersion;

  /// A list of data segment deletions that failed.
  final List<FailedDataSegmentDeletion> errors;

  BatchDeleteDatasetDataSegmentsResponse({
    required this.datasetId,
    required this.datasetVersion,
    required this.errors,
  });

  factory BatchDeleteDatasetDataSegmentsResponse.fromJson(
      Map<String, dynamic> json) {
    return BatchDeleteDatasetDataSegmentsResponse(
      datasetId: (json['datasetId'] as String?) ?? '',
      datasetVersion: (json['datasetVersion'] as String?) ?? '',
      errors: ((json['errors'] as List?) ?? const [])
          .nonNulls
          .map((e) =>
              FailedDataSegmentDeletion.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final datasetId = this.datasetId;
    final datasetVersion = this.datasetVersion;
    final errors = this.errors;
    return {
      'datasetId': datasetId,
      'datasetVersion': datasetVersion,
      'errors': errors,
    };
  }
}

/// @nodoc
class BatchDisassociateDataSegmentsFromDatasetResponse {
  /// The ID of the dataset.
  final String datasetId;

  /// The version of the dataset after disassociation.
  final String datasetVersion;

  /// A list of data segment disassociations that failed.
  final List<FailedDataSegmentDisassociation> failedDisassociations;

  BatchDisassociateDataSegmentsFromDatasetResponse({
    required this.datasetId,
    required this.datasetVersion,
    required this.failedDisassociations,
  });

  factory BatchDisassociateDataSegmentsFromDatasetResponse.fromJson(
      Map<String, dynamic> json) {
    return BatchDisassociateDataSegmentsFromDatasetResponse(
      datasetId: (json['datasetId'] as String?) ?? '',
      datasetVersion: (json['datasetVersion'] as String?) ?? '',
      failedDisassociations:
          ((json['failedDisassociations'] as List?) ?? const [])
              .nonNulls
              .map((e) => FailedDataSegmentDisassociation.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final datasetId = this.datasetId;
    final datasetVersion = this.datasetVersion;
    final failedDisassociations = this.failedDisassociations;
    return {
      'datasetId': datasetId,
      'datasetVersion': datasetVersion,
      'failedDisassociations': failedDisassociations,
    };
  }
}

/// @nodoc
class BatchDisassociateProjectAssetsResponse {
  /// A list of associated error information, if any.
  final List<AssetErrorDetails>? errors;

  BatchDisassociateProjectAssetsResponse({
    this.errors,
  });

  factory BatchDisassociateProjectAssetsResponse.fromJson(
      Map<String, dynamic> json) {
    return BatchDisassociateProjectAssetsResponse(
      errors: (json['errors'] as List?)
          ?.nonNulls
          .map((e) => AssetErrorDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final errors = this.errors;
    return {
      if (errors != null) 'errors': errors,
    };
  }
}

/// @nodoc
class BatchGetAssetPropertyAggregatesResponse {
  /// A list of the errors (if any) associated with the batch request. Each error
  /// entry contains the <code>entryId</code> of the entry that failed.
  final List<BatchGetAssetPropertyAggregatesErrorEntry> errorEntries;

  /// A list of entries that were not processed by this batch request. because
  /// these entries had been completely processed by previous paginated requests.
  /// Each skipped entry contains the <code>entryId</code> of the entry that
  /// skipped.
  final List<BatchGetAssetPropertyAggregatesSkippedEntry> skippedEntries;

  /// A list of entries that were processed successfully by this batch request.
  /// Each success entry contains the <code>entryId</code> of the entry that
  /// succeeded and the latest query result.
  final List<BatchGetAssetPropertyAggregatesSuccessEntry> successEntries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  BatchGetAssetPropertyAggregatesResponse({
    required this.errorEntries,
    required this.skippedEntries,
    required this.successEntries,
    this.nextToken,
  });

  factory BatchGetAssetPropertyAggregatesResponse.fromJson(
      Map<String, dynamic> json) {
    return BatchGetAssetPropertyAggregatesResponse(
      errorEntries: ((json['errorEntries'] as List?) ?? const [])
          .nonNulls
          .map((e) => BatchGetAssetPropertyAggregatesErrorEntry.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      skippedEntries: ((json['skippedEntries'] as List?) ?? const [])
          .nonNulls
          .map((e) => BatchGetAssetPropertyAggregatesSkippedEntry.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      successEntries: ((json['successEntries'] as List?) ?? const [])
          .nonNulls
          .map((e) => BatchGetAssetPropertyAggregatesSuccessEntry.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final errorEntries = this.errorEntries;
    final skippedEntries = this.skippedEntries;
    final successEntries = this.successEntries;
    final nextToken = this.nextToken;
    return {
      'errorEntries': errorEntries,
      'skippedEntries': skippedEntries,
      'successEntries': successEntries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class BatchGetAssetPropertyValueResponse {
  /// A list of the errors (if any) associated with the batch request. Each error
  /// entry contains the <code>entryId</code> of the entry that failed.
  final List<BatchGetAssetPropertyValueErrorEntry> errorEntries;

  /// A list of entries that were not processed by this batch request. because
  /// these entries had been completely processed by previous paginated requests.
  /// Each skipped entry contains the <code>entryId</code> of the entry that
  /// skipped.
  final List<BatchGetAssetPropertyValueSkippedEntry> skippedEntries;

  /// A list of entries that were processed successfully by this batch request.
  /// Each success entry contains the <code>entryId</code> of the entry that
  /// succeeded and the latest query result.
  final List<BatchGetAssetPropertyValueSuccessEntry> successEntries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  BatchGetAssetPropertyValueResponse({
    required this.errorEntries,
    required this.skippedEntries,
    required this.successEntries,
    this.nextToken,
  });

  factory BatchGetAssetPropertyValueResponse.fromJson(
      Map<String, dynamic> json) {
    return BatchGetAssetPropertyValueResponse(
      errorEntries: ((json['errorEntries'] as List?) ?? const [])
          .nonNulls
          .map((e) => BatchGetAssetPropertyValueErrorEntry.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      skippedEntries: ((json['skippedEntries'] as List?) ?? const [])
          .nonNulls
          .map((e) => BatchGetAssetPropertyValueSkippedEntry.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      successEntries: ((json['successEntries'] as List?) ?? const [])
          .nonNulls
          .map((e) => BatchGetAssetPropertyValueSuccessEntry.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final errorEntries = this.errorEntries;
    final skippedEntries = this.skippedEntries;
    final successEntries = this.successEntries;
    final nextToken = this.nextToken;
    return {
      'errorEntries': errorEntries,
      'skippedEntries': skippedEntries,
      'successEntries': successEntries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class BatchGetAssetPropertyValueHistoryResponse {
  /// A list of the errors (if any) associated with the batch request. Each error
  /// entry contains the <code>entryId</code> of the entry that failed.
  final List<BatchGetAssetPropertyValueHistoryErrorEntry> errorEntries;

  /// A list of entries that were not processed by this batch request. because
  /// these entries had been completely processed by previous paginated requests.
  /// Each skipped entry contains the <code>entryId</code> of the entry that
  /// skipped.
  final List<BatchGetAssetPropertyValueHistorySkippedEntry> skippedEntries;

  /// A list of entries that were processed successfully by this batch request.
  /// Each success entry contains the <code>entryId</code> of the entry that
  /// succeeded and the latest query result.
  final List<BatchGetAssetPropertyValueHistorySuccessEntry> successEntries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  BatchGetAssetPropertyValueHistoryResponse({
    required this.errorEntries,
    required this.skippedEntries,
    required this.successEntries,
    this.nextToken,
  });

  factory BatchGetAssetPropertyValueHistoryResponse.fromJson(
      Map<String, dynamic> json) {
    return BatchGetAssetPropertyValueHistoryResponse(
      errorEntries: ((json['errorEntries'] as List?) ?? const [])
          .nonNulls
          .map((e) => BatchGetAssetPropertyValueHistoryErrorEntry.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      skippedEntries: ((json['skippedEntries'] as List?) ?? const [])
          .nonNulls
          .map((e) => BatchGetAssetPropertyValueHistorySkippedEntry.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      successEntries: ((json['successEntries'] as List?) ?? const [])
          .nonNulls
          .map((e) => BatchGetAssetPropertyValueHistorySuccessEntry.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final errorEntries = this.errorEntries;
    final skippedEntries = this.skippedEntries;
    final successEntries = this.successEntries;
    final nextToken = this.nextToken;
    return {
      'errorEntries': errorEntries,
      'skippedEntries': skippedEntries,
      'successEntries': successEntries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class BatchPutAssetPropertyValueResponse {
  /// A list of the errors (if any) associated with the batch put request. Each
  /// error entry contains the <code>entryId</code> of the entry that failed.
  final List<BatchPutAssetPropertyErrorEntry> errorEntries;

  BatchPutAssetPropertyValueResponse({
    required this.errorEntries,
  });

  factory BatchPutAssetPropertyValueResponse.fromJson(
      Map<String, dynamic> json) {
    return BatchPutAssetPropertyValueResponse(
      errorEntries: ((json['errorEntries'] as List?) ?? const [])
          .nonNulls
          .map((e) => BatchPutAssetPropertyErrorEntry.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final errorEntries = this.errorEntries;
    return {
      'errorEntries': errorEntries,
    };
  }
}

/// @nodoc
class CancelEnrichmentJobResponse {
  /// The unique identifier of the cancelled enrichment job.
  final String jobId;

  /// The status of the enrichment job after cancellation. This will be CANCELLED,
  /// indicating the job was successfully cancelled or was already in CANCELLED
  /// state (idempotent behavior).
  final EnrichmentJobStatus status;

  CancelEnrichmentJobResponse({
    required this.jobId,
    required this.status,
  });

  factory CancelEnrichmentJobResponse.fromJson(Map<String, dynamic> json) {
    return CancelEnrichmentJobResponse(
      jobId: (json['jobId'] as String?) ?? '',
      status: EnrichmentJobStatus.fromString((json['status'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final jobId = this.jobId;
    final status = this.status;
    return {
      'jobId': jobId,
      'status': status.value,
    };
  }
}

/// Access is denied.
///
/// @nodoc
class AccessDeniedException implements _s.AwsException {
  final String? message;

  AccessDeniedException({
    this.message,
  });

  factory AccessDeniedException.fromJson(Map<String, dynamic> json) {
    return AccessDeniedException(
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final message = this.message;
    return {
      if (message != null) 'message': message,
    };
  }
}

/// Response structure for CancelPipelineExecution operation.
///
/// @nodoc
class CancelPipelineExecutionResponse {
  /// The current execution state of the pipeline. Can only be CANCELLING or
  /// CANCELLED.
  final PipelineExecutionState state;

  CancelPipelineExecutionResponse({
    required this.state,
  });

  factory CancelPipelineExecutionResponse.fromJson(Map<String, dynamic> json) {
    return CancelPipelineExecutionResponse(
      state:
          PipelineExecutionState.fromString((json['state'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final state = this.state;
    return {
      'state': state.value,
    };
  }
}

/// Contains the response for the CancelQuery operation.
///
/// @nodoc
class CancelQueryResponse {
  /// The unique identifier for the cancelled query.
  final String queryId;

  /// The current query status.
  final QueryStatus status;

  CancelQueryResponse({
    required this.queryId,
    required this.status,
  });

  factory CancelQueryResponse.fromJson(Map<String, dynamic> json) {
    return CancelQueryResponse(
      queryId: (json['queryId'] as String?) ?? '',
      status: QueryStatus.fromString((json['status'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final queryId = this.queryId;
    final status = this.status;
    return {
      'queryId': queryId,
      'status': status.value,
    };
  }
}

/// @nodoc
class CreateAccessPolicyResponse {
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the access policy, which has the following format.
  ///
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:access-policy/${AccessPolicyId}</code>
  final String accessPolicyArn;

  /// The ID of the access policy.
  final String accessPolicyId;

  CreateAccessPolicyResponse({
    required this.accessPolicyArn,
    required this.accessPolicyId,
  });

  factory CreateAccessPolicyResponse.fromJson(Map<String, dynamic> json) {
    return CreateAccessPolicyResponse(
      accessPolicyArn: (json['accessPolicyArn'] as String?) ?? '',
      accessPolicyId: (json['accessPolicyId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final accessPolicyArn = this.accessPolicyArn;
    final accessPolicyId = this.accessPolicyId;
    return {
      'accessPolicyArn': accessPolicyArn,
      'accessPolicyId': accessPolicyId,
    };
  }
}

/// @nodoc
class CreateApplicationResponse {
  /// ARN of the application
  final String arn;

  /// DNS subdomain for the application
  final String dnsSubdomain;

  /// Unique identifier of the application
  final String id;

  /// Name of the application
  final String name;

  /// Current status of the application
  final ApplicationStatus status;

  CreateApplicationResponse({
    required this.arn,
    required this.dnsSubdomain,
    required this.id,
    required this.name,
    required this.status,
  });

  factory CreateApplicationResponse.fromJson(Map<String, dynamic> json) {
    return CreateApplicationResponse(
      arn: (json['arn'] as String?) ?? '',
      dnsSubdomain: (json['dnsSubdomain'] as String?) ?? '',
      id: (json['id'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      status: ApplicationStatus.fromString((json['status'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final dnsSubdomain = this.dnsSubdomain;
    final id = this.id;
    final name = this.name;
    final status = this.status;
    return {
      'arn': arn,
      'dnsSubdomain': dnsSubdomain,
      'id': id,
      'name': name,
      'status': status.value,
    };
  }
}

/// @nodoc
class CreateAssetResponse {
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the asset, which has the following format.
  ///
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:asset/${AssetId}</code>
  final String assetArn;

  /// The ID of the asset, in UUID format. This ID uniquely identifies the asset
  /// within IoT SiteWise and can be used with other IoT SiteWise API operations.
  final String assetId;

  /// The status of the asset, which contains a state (<code>CREATING</code> after
  /// successfully calling this operation) and any error message.
  final AssetStatus assetStatus;

  CreateAssetResponse({
    required this.assetArn,
    required this.assetId,
    required this.assetStatus,
  });

  factory CreateAssetResponse.fromJson(Map<String, dynamic> json) {
    return CreateAssetResponse(
      assetArn: (json['assetArn'] as String?) ?? '',
      assetId: (json['assetId'] as String?) ?? '',
      assetStatus: AssetStatus.fromJson(
          (json['assetStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final assetArn = this.assetArn;
    final assetId = this.assetId;
    final assetStatus = this.assetStatus;
    return {
      'assetArn': assetArn,
      'assetId': assetId,
      'assetStatus': assetStatus,
    };
  }
}

/// @nodoc
class CreateAssetModelResponse {
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the asset model, which has the following format.
  ///
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:asset-model/${AssetModelId}</code>
  final String assetModelArn;

  /// The ID of the asset model, in UUID format. You can use this ID when you call
  /// other IoT SiteWise API operations.
  final String assetModelId;

  /// The status of the asset model, which contains a state (<code>CREATING</code>
  /// after successfully calling this operation) and any error message.
  final AssetModelStatus assetModelStatus;

  CreateAssetModelResponse({
    required this.assetModelArn,
    required this.assetModelId,
    required this.assetModelStatus,
  });

  factory CreateAssetModelResponse.fromJson(Map<String, dynamic> json) {
    return CreateAssetModelResponse(
      assetModelArn: (json['assetModelArn'] as String?) ?? '',
      assetModelId: (json['assetModelId'] as String?) ?? '',
      assetModelStatus: AssetModelStatus.fromJson(
          (json['assetModelStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final assetModelArn = this.assetModelArn;
    final assetModelId = this.assetModelId;
    final assetModelStatus = this.assetModelStatus;
    return {
      'assetModelArn': assetModelArn,
      'assetModelId': assetModelId,
      'assetModelStatus': assetModelStatus,
    };
  }
}

/// @nodoc
class CreateAssetModelCompositeModelResponse {
  /// The ID of the composed asset model. You can use this ID when you call other
  /// IoT SiteWise APIs.
  final String assetModelCompositeModelId;

  /// The path to the composite model listing the parent composite models.
  final List<AssetModelCompositeModelPathSegment> assetModelCompositeModelPath;
  final AssetModelStatus assetModelStatus;

  /// The ID of the asset model.
  final String? assetModelId;

  CreateAssetModelCompositeModelResponse({
    required this.assetModelCompositeModelId,
    required this.assetModelCompositeModelPath,
    required this.assetModelStatus,
    this.assetModelId,
  });

  factory CreateAssetModelCompositeModelResponse.fromJson(
      Map<String, dynamic> json) {
    return CreateAssetModelCompositeModelResponse(
      assetModelCompositeModelId:
          (json['assetModelCompositeModelId'] as String?) ?? '',
      assetModelCompositeModelPath:
          ((json['assetModelCompositeModelPath'] as List?) ?? const [])
              .nonNulls
              .map((e) => AssetModelCompositeModelPathSegment.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      assetModelStatus: AssetModelStatus.fromJson(
          (json['assetModelStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      assetModelId: json['assetModelId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final assetModelCompositeModelId = this.assetModelCompositeModelId;
    final assetModelCompositeModelPath = this.assetModelCompositeModelPath;
    final assetModelStatus = this.assetModelStatus;
    final assetModelId = this.assetModelId;
    return {
      'assetModelCompositeModelId': assetModelCompositeModelId,
      'assetModelCompositeModelPath': assetModelCompositeModelPath,
      'assetModelStatus': assetModelStatus,
      if (assetModelId != null) 'assetModelId': assetModelId,
    };
  }
}

/// @nodoc
class CreateBulkImportJobResponse {
  /// The ID of the job.
  final String jobId;

  /// The unique name that helps identify the job request.
  final String jobName;

  /// The status of the bulk import job can be one of following values:
  ///
  /// <ul>
  /// <li>
  /// <code>PENDING</code> – IoT SiteWise is waiting for the current bulk import
  /// job to finish.
  /// </li>
  /// <li>
  /// <code>CANCELLED</code> – The bulk import job has been canceled.
  /// </li>
  /// <li>
  /// <code>RUNNING</code> – IoT SiteWise is processing your request to import
  /// your data from Amazon S3.
  /// </li>
  /// <li>
  /// <code>COMPLETED</code> – IoT SiteWise successfully completed your request to
  /// import data from Amazon S3.
  /// </li>
  /// <li>
  /// <code>FAILED</code> – IoT SiteWise couldn't process your request to import
  /// data from Amazon S3. You can use logs saved in the specified error report
  /// location in Amazon S3 to troubleshoot issues.
  /// </li>
  /// <li>
  /// <code>COMPLETED_WITH_FAILURES</code> – IoT SiteWise completed your request
  /// to import data from Amazon S3 with errors. You can use logs saved in the
  /// specified error report location in Amazon S3 to troubleshoot issues.
  /// </li>
  /// </ul>
  final JobStatus jobStatus;

  CreateBulkImportJobResponse({
    required this.jobId,
    required this.jobName,
    required this.jobStatus,
  });

  factory CreateBulkImportJobResponse.fromJson(Map<String, dynamic> json) {
    return CreateBulkImportJobResponse(
      jobId: (json['jobId'] as String?) ?? '',
      jobName: (json['jobName'] as String?) ?? '',
      jobStatus: JobStatus.fromString((json['jobStatus'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final jobId = this.jobId;
    final jobName = this.jobName;
    final jobStatus = this.jobStatus;
    return {
      'jobId': jobId,
      'jobName': jobName,
      'jobStatus': jobStatus.value,
    };
  }
}

/// @nodoc
class CreateComputationModelResponse {
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the computation model, which has the following format.
  ///
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:computation-model/${ComputationModelId}</code>
  final String computationModelArn;

  /// The ID of the computation model.
  final String computationModelId;

  /// The status of the computation model, containing a state (CREATING after
  /// successfully calling this operation) and any error messages.
  final ComputationModelStatus computationModelStatus;

  CreateComputationModelResponse({
    required this.computationModelArn,
    required this.computationModelId,
    required this.computationModelStatus,
  });

  factory CreateComputationModelResponse.fromJson(Map<String, dynamic> json) {
    return CreateComputationModelResponse(
      computationModelArn: (json['computationModelArn'] as String?) ?? '',
      computationModelId: (json['computationModelId'] as String?) ?? '',
      computationModelStatus: ComputationModelStatus.fromJson(
          (json['computationModelStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final computationModelArn = this.computationModelArn;
    final computationModelId = this.computationModelId;
    final computationModelStatus = this.computationModelStatus;
    return {
      'computationModelArn': computationModelArn,
      'computationModelId': computationModelId,
      'computationModelStatus': computationModelStatus,
    };
  }
}

/// @nodoc
class CreateDashboardResponse {
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the dashboard, which has the following format.
  ///
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:dashboard/${DashboardId}</code>
  final String dashboardArn;

  /// The ID of the dashboard.
  final String dashboardId;

  CreateDashboardResponse({
    required this.dashboardArn,
    required this.dashboardId,
  });

  factory CreateDashboardResponse.fromJson(Map<String, dynamic> json) {
    return CreateDashboardResponse(
      dashboardArn: (json['dashboardArn'] as String?) ?? '',
      dashboardId: (json['dashboardId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final dashboardArn = this.dashboardArn;
    final dashboardId = this.dashboardId;
    return {
      'dashboardArn': dashboardArn,
      'dashboardId': dashboardId,
    };
  }
}

/// @nodoc
class CreateDatasetResponse {
  /// The <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html">ARN</a>
  /// of the dataset. The format is
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:dataset/${DatasetId}</code>.
  final String datasetArn;

  /// The ID of the dataset.
  final String datasetId;

  /// The status of the dataset. This contains the state and any error messages.
  /// State is <code>CREATING</code> after a successfull call to this API, and any
  /// associated error message. The state is <code>ACTIVE</code> when ready to
  /// use.
  final DatasetStatus datasetStatus;

  CreateDatasetResponse({
    required this.datasetArn,
    required this.datasetId,
    required this.datasetStatus,
  });

  factory CreateDatasetResponse.fromJson(Map<String, dynamic> json) {
    return CreateDatasetResponse(
      datasetArn: (json['datasetArn'] as String?) ?? '',
      datasetId: (json['datasetId'] as String?) ?? '',
      datasetStatus: DatasetStatus.fromJson(
          (json['datasetStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final datasetArn = this.datasetArn;
    final datasetId = this.datasetId;
    final datasetStatus = this.datasetStatus;
    return {
      'datasetArn': datasetArn,
      'datasetId': datasetId,
      'datasetStatus': datasetStatus,
    };
  }
}

/// Response for create dataset export job request.
///
/// @nodoc
class CreateDatasetExportJobResponse {
  /// The unique identifier for the dataset export job.
  final String jobId;

  /// The name of the workspace in which the dataset export job was created.
  final String workspaceName;

  CreateDatasetExportJobResponse({
    required this.jobId,
    required this.workspaceName,
  });

  factory CreateDatasetExportJobResponse.fromJson(Map<String, dynamic> json) {
    return CreateDatasetExportJobResponse(
      jobId: (json['jobId'] as String?) ?? '',
      workspaceName: (json['workspaceName'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final jobId = this.jobId;
    final workspaceName = this.workspaceName;
    return {
      'jobId': jobId,
      'workspaceName': workspaceName,
    };
  }
}

/// @nodoc
class CreateEnrichmentJobResponse {
  /// Timestamp when the enrichment job was created in ISO 8601 format.
  final DateTime createdAt;

  /// Unique identifier for the enrichment job. Use this ID with
  /// DescribeEnrichmentJob to monitor progress or with CancelEnrichmentJob to
  /// cancel the job.
  final String jobId;

  /// Initial status of the enrichment job, typically PENDING. The job will
  /// transition to RUNNING when processing begins, then to a terminal state
  /// (COMPLETED, FAILED, TIMED_OUT, or CANCELLED). Use DescribeEnrichmentJob to
  /// track status changes.
  final EnrichmentJobStatus status;

  CreateEnrichmentJobResponse({
    required this.createdAt,
    required this.jobId,
    required this.status,
  });

  factory CreateEnrichmentJobResponse.fromJson(Map<String, dynamic> json) {
    return CreateEnrichmentJobResponse(
      createdAt: nonNullableTimeStampFromJson(json['createdAt'] ?? 0),
      jobId: (json['jobId'] as String?) ?? '',
      status: EnrichmentJobStatus.fromString((json['status'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final createdAt = this.createdAt;
    final jobId = this.jobId;
    final status = this.status;
    return {
      'createdAt': unixTimestampToJson(createdAt),
      'jobId': jobId,
      'status': status.value,
    };
  }
}

/// @nodoc
class CreateGatewayResponse {
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the gateway, which has the following format.
  ///
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:gateway/${GatewayId}</code>
  final String gatewayArn;

  /// The ID of the gateway device. You can use this ID when you call other IoT
  /// SiteWise API operations.
  final String gatewayId;

  CreateGatewayResponse({
    required this.gatewayArn,
    required this.gatewayId,
  });

  factory CreateGatewayResponse.fromJson(Map<String, dynamic> json) {
    return CreateGatewayResponse(
      gatewayArn: (json['gatewayArn'] as String?) ?? '',
      gatewayId: (json['gatewayId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final gatewayArn = this.gatewayArn;
    final gatewayId = this.gatewayId;
    return {
      'gatewayArn': gatewayArn,
      'gatewayId': gatewayId,
    };
  }
}

/// Response structure for CreatePipeline operation.
///
/// @nodoc
class CreatePipelineResponse {
  /// The ARN of the created pipeline.
  final String pipelineArn;

  /// The name of the created pipeline.
  final String pipelineName;

  /// The current lifecycle status of the pipeline.
  final ResourceStatus status;

  /// The version of the newly created pipeline.
  final String version;

  CreatePipelineResponse({
    required this.pipelineArn,
    required this.pipelineName,
    required this.status,
    required this.version,
  });

  factory CreatePipelineResponse.fromJson(Map<String, dynamic> json) {
    return CreatePipelineResponse(
      pipelineArn: (json['pipelineArn'] as String?) ?? '',
      pipelineName: (json['pipelineName'] as String?) ?? '',
      status: ResourceStatus.fromJson(
          (json['status'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      version: (json['version'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final pipelineArn = this.pipelineArn;
    final pipelineName = this.pipelineName;
    final status = this.status;
    final version = this.version;
    return {
      'pipelineArn': pipelineArn,
      'pipelineName': pipelineName,
      'status': status,
      'version': version,
    };
  }
}

/// @nodoc
class CreatePortalResponse {
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the portal, which has the following format.
  ///
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:portal/${PortalId}</code>
  final String portalArn;

  /// The ID of the created portal.
  final String portalId;

  /// The URL for the IoT SiteWise Monitor portal. You can use this URL to access
  /// portals that use IAM Identity Center for authentication. For portals that
  /// use IAM for authentication, you must use the IoT SiteWise console to get a
  /// URL that you can use to access the portal.
  final String portalStartUrl;

  /// The status of the portal, which contains a state (<code>CREATING</code>
  /// after successfully calling this operation) and any error message.
  final PortalStatus portalStatus;

  /// The associated IAM Identity Center application ID, if the portal uses IAM
  /// Identity Center.
  final String ssoApplicationId;

  CreatePortalResponse({
    required this.portalArn,
    required this.portalId,
    required this.portalStartUrl,
    required this.portalStatus,
    required this.ssoApplicationId,
  });

  factory CreatePortalResponse.fromJson(Map<String, dynamic> json) {
    return CreatePortalResponse(
      portalArn: (json['portalArn'] as String?) ?? '',
      portalId: (json['portalId'] as String?) ?? '',
      portalStartUrl: (json['portalStartUrl'] as String?) ?? '',
      portalStatus: PortalStatus.fromJson(
          (json['portalStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      ssoApplicationId: (json['ssoApplicationId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final portalArn = this.portalArn;
    final portalId = this.portalId;
    final portalStartUrl = this.portalStartUrl;
    final portalStatus = this.portalStatus;
    final ssoApplicationId = this.ssoApplicationId;
    return {
      'portalArn': portalArn,
      'portalId': portalId,
      'portalStartUrl': portalStartUrl,
      'portalStatus': portalStatus,
      'ssoApplicationId': ssoApplicationId,
    };
  }
}

/// @nodoc
class CreateProjectResponse {
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the project, which has the following format.
  ///
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:project/${ProjectId}</code>
  final String projectArn;

  /// The ID of the project.
  final String projectId;

  CreateProjectResponse({
    required this.projectArn,
    required this.projectId,
  });

  factory CreateProjectResponse.fromJson(Map<String, dynamic> json) {
    return CreateProjectResponse(
      projectArn: (json['projectArn'] as String?) ?? '',
      projectId: (json['projectId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final projectArn = this.projectArn;
    final projectId = this.projectId;
    return {
      'projectArn': projectArn,
      'projectId': projectId,
    };
  }
}

/// Response structure for CreateTask operation.
///
/// @nodoc
class CreateTaskResponse {
  /// The current lifecycle status of the task.
  final ResourceStatus status;

  /// The ARN of the created task.
  final String taskArn;

  /// The name of the created task.
  final String taskName;

  /// The version of the newly created task.
  final String version;

  CreateTaskResponse({
    required this.status,
    required this.taskArn,
    required this.taskName,
    required this.version,
  });

  factory CreateTaskResponse.fromJson(Map<String, dynamic> json) {
    return CreateTaskResponse(
      status: ResourceStatus.fromJson(
          (json['status'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      taskArn: (json['taskArn'] as String?) ?? '',
      taskName: (json['taskName'] as String?) ?? '',
      version: (json['version'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    final taskArn = this.taskArn;
    final taskName = this.taskName;
    final version = this.version;
    return {
      'status': status,
      'taskArn': taskArn,
      'taskName': taskName,
      'version': version,
    };
  }
}

/// @nodoc
class CreateWorkspaceResponse {
  /// The ARN of the workspace.
  final String workspaceArn;

  /// The name of the workspace.
  final String workspaceName;

  /// The status of the workspace, which is <code>CREATING</code> when the
  /// operation returns.
  final WorkspaceStatus workspaceStatus;

  CreateWorkspaceResponse({
    required this.workspaceArn,
    required this.workspaceName,
    required this.workspaceStatus,
  });

  factory CreateWorkspaceResponse.fromJson(Map<String, dynamic> json) {
    return CreateWorkspaceResponse(
      workspaceArn: (json['workspaceArn'] as String?) ?? '',
      workspaceName: (json['workspaceName'] as String?) ?? '',
      workspaceStatus: WorkspaceStatus.fromJson(
          (json['workspaceStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final workspaceArn = this.workspaceArn;
    final workspaceName = this.workspaceName;
    final workspaceStatus = this.workspaceStatus;
    return {
      'workspaceArn': workspaceArn,
      'workspaceName': workspaceName,
      'workspaceStatus': workspaceStatus,
    };
  }
}

/// @nodoc
class DeleteAccessPolicyResponse {
  DeleteAccessPolicyResponse();

  factory DeleteAccessPolicyResponse.fromJson(Map<String, dynamic> _) {
    return DeleteAccessPolicyResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteApplicationResponse {
  DeleteApplicationResponse();

  factory DeleteApplicationResponse.fromJson(Map<String, dynamic> _) {
    return DeleteApplicationResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteAssetResponse {
  /// The status of the asset, which contains a state (<code>DELETING</code> after
  /// successfully calling this operation) and any error message.
  final AssetStatus assetStatus;

  /// The ID of the asset.
  final String? assetId;

  DeleteAssetResponse({
    required this.assetStatus,
    this.assetId,
  });

  factory DeleteAssetResponse.fromJson(Map<String, dynamic> json) {
    return DeleteAssetResponse(
      assetStatus: AssetStatus.fromJson(
          (json['assetStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      assetId: json['assetId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final assetStatus = this.assetStatus;
    final assetId = this.assetId;
    return {
      'assetStatus': assetStatus,
      if (assetId != null) 'assetId': assetId,
    };
  }
}

/// @nodoc
class DeleteAssetModelResponse {
  /// The status of the asset model, which contains a state (<code>DELETING</code>
  /// after successfully calling this operation) and any error message.
  final AssetModelStatus assetModelStatus;

  /// The ID of the asset model.
  final String? assetModelId;

  DeleteAssetModelResponse({
    required this.assetModelStatus,
    this.assetModelId,
  });

  factory DeleteAssetModelResponse.fromJson(Map<String, dynamic> json) {
    return DeleteAssetModelResponse(
      assetModelStatus: AssetModelStatus.fromJson(
          (json['assetModelStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      assetModelId: json['assetModelId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final assetModelStatus = this.assetModelStatus;
    final assetModelId = this.assetModelId;
    return {
      'assetModelStatus': assetModelStatus,
      if (assetModelId != null) 'assetModelId': assetModelId,
    };
  }
}

/// @nodoc
class DeleteAssetModelCompositeModelResponse {
  final AssetModelStatus assetModelStatus;

  /// The ID of the asset model.
  final String? assetModelId;

  DeleteAssetModelCompositeModelResponse({
    required this.assetModelStatus,
    this.assetModelId,
  });

  factory DeleteAssetModelCompositeModelResponse.fromJson(
      Map<String, dynamic> json) {
    return DeleteAssetModelCompositeModelResponse(
      assetModelStatus: AssetModelStatus.fromJson(
          (json['assetModelStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      assetModelId: json['assetModelId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final assetModelStatus = this.assetModelStatus;
    final assetModelId = this.assetModelId;
    return {
      'assetModelStatus': assetModelStatus,
      if (assetModelId != null) 'assetModelId': assetModelId,
    };
  }
}

/// @nodoc
class DeleteAssetModelInterfaceRelationshipResponse {
  /// The ARN of the asset model, which has the following format.
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:asset-model/${AssetModelId}</code>
  final String assetModelArn;

  /// The ID of the asset model.
  final String assetModelId;
  final AssetModelStatus assetModelStatus;

  /// The ID of the interface asset model.
  final String interfaceAssetModelId;

  DeleteAssetModelInterfaceRelationshipResponse({
    required this.assetModelArn,
    required this.assetModelId,
    required this.assetModelStatus,
    required this.interfaceAssetModelId,
  });

  factory DeleteAssetModelInterfaceRelationshipResponse.fromJson(
      Map<String, dynamic> json) {
    return DeleteAssetModelInterfaceRelationshipResponse(
      assetModelArn: (json['assetModelArn'] as String?) ?? '',
      assetModelId: (json['assetModelId'] as String?) ?? '',
      assetModelStatus: AssetModelStatus.fromJson(
          (json['assetModelStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      interfaceAssetModelId: (json['interfaceAssetModelId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final assetModelArn = this.assetModelArn;
    final assetModelId = this.assetModelId;
    final assetModelStatus = this.assetModelStatus;
    final interfaceAssetModelId = this.interfaceAssetModelId;
    return {
      'assetModelArn': assetModelArn,
      'assetModelId': assetModelId,
      'assetModelStatus': assetModelStatus,
      'interfaceAssetModelId': interfaceAssetModelId,
    };
  }
}

/// @nodoc
class DeleteComputationModelResponse {
  /// The status of the computation model. It contains a state (DELETING after
  /// successfully calling this operation) and any error messages.
  final ComputationModelStatus computationModelStatus;

  DeleteComputationModelResponse({
    required this.computationModelStatus,
  });

  factory DeleteComputationModelResponse.fromJson(Map<String, dynamic> json) {
    return DeleteComputationModelResponse(
      computationModelStatus: ComputationModelStatus.fromJson(
          (json['computationModelStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final computationModelStatus = this.computationModelStatus;
    return {
      'computationModelStatus': computationModelStatus,
    };
  }
}

/// @nodoc
class DeleteDashboardResponse {
  DeleteDashboardResponse();

  factory DeleteDashboardResponse.fromJson(Map<String, dynamic> _) {
    return DeleteDashboardResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class DeleteDatasetResponse {
  /// The status of the dataset. This contains the state and any error messages.
  /// State is <code>DELETING</code> after a successfull call to this API, and any
  /// associated error message.
  final DatasetStatus datasetStatus;

  DeleteDatasetResponse({
    required this.datasetStatus,
  });

  factory DeleteDatasetResponse.fromJson(Map<String, dynamic> json) {
    return DeleteDatasetResponse(
      datasetStatus: DatasetStatus.fromJson(
          (json['datasetStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final datasetStatus = this.datasetStatus;
    return {
      'datasetStatus': datasetStatus,
    };
  }
}

/// Response structure for DeletePipeline operation.
///
/// @nodoc
class DeletePipelineResponse {
  /// The current lifecycle status of the pipeline.
  final ResourceStatus status;

  DeletePipelineResponse({
    required this.status,
  });

  factory DeletePipelineResponse.fromJson(Map<String, dynamic> json) {
    return DeletePipelineResponse(
      status: ResourceStatus.fromJson(
          (json['status'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    return {
      'status': status,
    };
  }
}

/// @nodoc
class DeletePortalResponse {
  /// The status of the portal, which contains a state (<code>DELETING</code>
  /// after successfully calling this operation) and any error message.
  final PortalStatus portalStatus;

  DeletePortalResponse({
    required this.portalStatus,
  });

  factory DeletePortalResponse.fromJson(Map<String, dynamic> json) {
    return DeletePortalResponse(
      portalStatus: PortalStatus.fromJson(
          (json['portalStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final portalStatus = this.portalStatus;
    return {
      'portalStatus': portalStatus,
    };
  }
}

/// @nodoc
class DeleteProjectResponse {
  DeleteProjectResponse();

  factory DeleteProjectResponse.fromJson(Map<String, dynamic> _) {
    return DeleteProjectResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// Response structure for DeleteTask operation.
///
/// @nodoc
class DeleteTaskResponse {
  /// The current lifecycle status of the task.
  final ResourceStatus status;

  DeleteTaskResponse({
    required this.status,
  });

  factory DeleteTaskResponse.fromJson(Map<String, dynamic> json) {
    return DeleteTaskResponse(
      status: ResourceStatus.fromJson(
          (json['status'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    return {
      'status': status,
    };
  }
}

/// @nodoc
class DeleteWorkspaceResponse {
  /// The status of the workspace after the deletion request, which is
  /// <code>DELETING</code> when the operation returns.
  final WorkspaceStatus workspaceStatus;

  DeleteWorkspaceResponse({
    required this.workspaceStatus,
  });

  factory DeleteWorkspaceResponse.fromJson(Map<String, dynamic> json) {
    return DeleteWorkspaceResponse(
      workspaceStatus: WorkspaceStatus.fromJson(
          (json['workspaceStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final workspaceStatus = this.workspaceStatus;
    return {
      'workspaceStatus': workspaceStatus,
    };
  }
}

/// @nodoc
class DescribeAccessPolicyResponse {
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the access policy, which has the following format.
  ///
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:access-policy/${AccessPolicyId}</code>
  final String accessPolicyArn;

  /// The date the access policy was created, in Unix epoch time.
  final DateTime accessPolicyCreationDate;

  /// The ID of the access policy.
  final String accessPolicyId;

  /// The identity (IAM Identity Center user, IAM Identity Center group, or IAM
  /// user) to which this access policy applies.
  final Identity accessPolicyIdentity;

  /// The date the access policy was last updated, in Unix epoch time.
  final DateTime accessPolicyLastUpdateDate;

  /// The access policy permission. Note that a project <code>ADMINISTRATOR</code>
  /// is also known as a project owner.
  final Permission accessPolicyPermission;

  /// The IoT SiteWise Monitor resource (portal or project) to which this access
  /// policy provides access.
  final Resource accessPolicyResource;

  DescribeAccessPolicyResponse({
    required this.accessPolicyArn,
    required this.accessPolicyCreationDate,
    required this.accessPolicyId,
    required this.accessPolicyIdentity,
    required this.accessPolicyLastUpdateDate,
    required this.accessPolicyPermission,
    required this.accessPolicyResource,
  });

  factory DescribeAccessPolicyResponse.fromJson(Map<String, dynamic> json) {
    return DescribeAccessPolicyResponse(
      accessPolicyArn: (json['accessPolicyArn'] as String?) ?? '',
      accessPolicyCreationDate:
          nonNullableTimeStampFromJson(json['accessPolicyCreationDate'] ?? 0),
      accessPolicyId: (json['accessPolicyId'] as String?) ?? '',
      accessPolicyIdentity: Identity.fromJson(
          (json['accessPolicyIdentity'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      accessPolicyLastUpdateDate:
          nonNullableTimeStampFromJson(json['accessPolicyLastUpdateDate'] ?? 0),
      accessPolicyPermission: Permission.fromString(
          (json['accessPolicyPermission'] as String?) ?? ''),
      accessPolicyResource: Resource.fromJson(
          (json['accessPolicyResource'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final accessPolicyArn = this.accessPolicyArn;
    final accessPolicyCreationDate = this.accessPolicyCreationDate;
    final accessPolicyId = this.accessPolicyId;
    final accessPolicyIdentity = this.accessPolicyIdentity;
    final accessPolicyLastUpdateDate = this.accessPolicyLastUpdateDate;
    final accessPolicyPermission = this.accessPolicyPermission;
    final accessPolicyResource = this.accessPolicyResource;
    return {
      'accessPolicyArn': accessPolicyArn,
      'accessPolicyCreationDate': unixTimestampToJson(accessPolicyCreationDate),
      'accessPolicyId': accessPolicyId,
      'accessPolicyIdentity': accessPolicyIdentity,
      'accessPolicyLastUpdateDate':
          unixTimestampToJson(accessPolicyLastUpdateDate),
      'accessPolicyPermission': accessPolicyPermission.value,
      'accessPolicyResource': accessPolicyResource,
    };
  }
}

/// @nodoc
class DescribeActionResponse {
  /// The ID of the action definition.
  final String actionDefinitionId;

  /// The ID of the action.
  final String actionId;

  /// The JSON payload of the action.
  final ActionPayload actionPayload;

  /// The time the action was executed.
  final DateTime executionTime;

  /// The resource the action will be taken on.
  final TargetResource targetResource;

  /// The detailed resource this action resolves to.
  final ResolveTo? resolveTo;

  DescribeActionResponse({
    required this.actionDefinitionId,
    required this.actionId,
    required this.actionPayload,
    required this.executionTime,
    required this.targetResource,
    this.resolveTo,
  });

  factory DescribeActionResponse.fromJson(Map<String, dynamic> json) {
    return DescribeActionResponse(
      actionDefinitionId: (json['actionDefinitionId'] as String?) ?? '',
      actionId: (json['actionId'] as String?) ?? '',
      actionPayload: ActionPayload.fromJson(
          (json['actionPayload'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      executionTime: nonNullableTimeStampFromJson(json['executionTime'] ?? 0),
      targetResource: TargetResource.fromJson(
          (json['targetResource'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      resolveTo: json['resolveTo'] != null
          ? ResolveTo.fromJson(json['resolveTo'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final actionDefinitionId = this.actionDefinitionId;
    final actionId = this.actionId;
    final actionPayload = this.actionPayload;
    final executionTime = this.executionTime;
    final targetResource = this.targetResource;
    final resolveTo = this.resolveTo;
    return {
      'actionDefinitionId': actionDefinitionId,
      'actionId': actionId,
      'actionPayload': actionPayload,
      'executionTime': unixTimestampToJson(executionTime),
      'targetResource': targetResource,
      if (resolveTo != null) 'resolveTo': resolveTo,
    };
  }
}

/// @nodoc
class DescribeApplicationResponse {
  /// ARN of the application
  final String arn;

  /// Timestamp when the application was created
  final DateTime createdAt;

  /// DNS subdomain for the application
  final String dnsSubdomain;

  /// Unique identifier of the application
  final String id;

  /// Identity Center Application ARN associated with this application
  final String idcApplicationArn;

  /// Name of the application
  final String name;

  /// Current status of the application
  final ApplicationStatus status;

  /// Timestamp when the application was last updated
  final DateTime updatedAt;

  /// Name of the workspace this application belongs to
  final String workspaceName;

  /// Description of the application
  final String? description;

  DescribeApplicationResponse({
    required this.arn,
    required this.createdAt,
    required this.dnsSubdomain,
    required this.id,
    required this.idcApplicationArn,
    required this.name,
    required this.status,
    required this.updatedAt,
    required this.workspaceName,
    this.description,
  });

  factory DescribeApplicationResponse.fromJson(Map<String, dynamic> json) {
    return DescribeApplicationResponse(
      arn: (json['arn'] as String?) ?? '',
      createdAt: nonNullableTimeStampFromJson(json['createdAt'] ?? 0),
      dnsSubdomain: (json['dnsSubdomain'] as String?) ?? '',
      id: (json['id'] as String?) ?? '',
      idcApplicationArn: (json['idcApplicationArn'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      status: ApplicationStatus.fromString((json['status'] as String?) ?? ''),
      updatedAt: nonNullableTimeStampFromJson(json['updatedAt'] ?? 0),
      workspaceName: (json['workspaceName'] as String?) ?? '',
      description: json['description'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final createdAt = this.createdAt;
    final dnsSubdomain = this.dnsSubdomain;
    final id = this.id;
    final idcApplicationArn = this.idcApplicationArn;
    final name = this.name;
    final status = this.status;
    final updatedAt = this.updatedAt;
    final workspaceName = this.workspaceName;
    final description = this.description;
    return {
      'arn': arn,
      'createdAt': unixTimestampToJson(createdAt),
      'dnsSubdomain': dnsSubdomain,
      'id': id,
      'idcApplicationArn': idcApplicationArn,
      'name': name,
      'status': status.value,
      'updatedAt': unixTimestampToJson(updatedAt),
      'workspaceName': workspaceName,
      if (description != null) 'description': description,
    };
  }
}

/// @nodoc
class DescribeAssetResponse {
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the asset, which has the following format.
  ///
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:asset/${AssetId}</code>
  final String assetArn;

  /// The date the asset was created, in Unix epoch time.
  final DateTime assetCreationDate;

  /// A list of asset hierarchies that each contain a <code>hierarchyId</code>. A
  /// hierarchy specifies allowed parent/child asset relationships.
  final List<AssetHierarchy> assetHierarchies;

  /// The ID of the asset, in UUID format.
  final String assetId;

  /// The date the asset was last updated, in Unix epoch time.
  final DateTime assetLastUpdateDate;

  /// The ID of the asset model that was used to create the asset.
  final String assetModelId;

  /// The name of the asset.
  final String assetName;

  /// The list of asset properties for the asset.
  ///
  /// This object doesn't include properties that you define in composite models.
  /// You can find composite model properties in the
  /// <code>assetCompositeModels</code> object.
  final List<AssetProperty> assetProperties;

  /// The current status of the asset, which contains a state and any error
  /// message.
  final AssetStatus assetStatus;

  /// The list of the immediate child custom composite model summaries for the
  /// asset.
  final List<AssetCompositeModelSummary>? assetCompositeModelSummaries;

  /// The composite models for the asset.
  final List<AssetCompositeModel>? assetCompositeModels;

  /// A description for the asset.
  final String? assetDescription;

  /// The external ID of the asset, if any.
  final String? assetExternalId;

  DescribeAssetResponse({
    required this.assetArn,
    required this.assetCreationDate,
    required this.assetHierarchies,
    required this.assetId,
    required this.assetLastUpdateDate,
    required this.assetModelId,
    required this.assetName,
    required this.assetProperties,
    required this.assetStatus,
    this.assetCompositeModelSummaries,
    this.assetCompositeModels,
    this.assetDescription,
    this.assetExternalId,
  });

  factory DescribeAssetResponse.fromJson(Map<String, dynamic> json) {
    return DescribeAssetResponse(
      assetArn: (json['assetArn'] as String?) ?? '',
      assetCreationDate:
          nonNullableTimeStampFromJson(json['assetCreationDate'] ?? 0),
      assetHierarchies: ((json['assetHierarchies'] as List?) ?? const [])
          .nonNulls
          .map((e) => AssetHierarchy.fromJson(e as Map<String, dynamic>))
          .toList(),
      assetId: (json['assetId'] as String?) ?? '',
      assetLastUpdateDate:
          nonNullableTimeStampFromJson(json['assetLastUpdateDate'] ?? 0),
      assetModelId: (json['assetModelId'] as String?) ?? '',
      assetName: (json['assetName'] as String?) ?? '',
      assetProperties: ((json['assetProperties'] as List?) ?? const [])
          .nonNulls
          .map((e) => AssetProperty.fromJson(e as Map<String, dynamic>))
          .toList(),
      assetStatus: AssetStatus.fromJson(
          (json['assetStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      assetCompositeModelSummaries: (json['assetCompositeModelSummaries']
              as List?)
          ?.nonNulls
          .map((e) =>
              AssetCompositeModelSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      assetCompositeModels: (json['assetCompositeModels'] as List?)
          ?.nonNulls
          .map((e) => AssetCompositeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      assetDescription: json['assetDescription'] as String?,
      assetExternalId: json['assetExternalId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final assetArn = this.assetArn;
    final assetCreationDate = this.assetCreationDate;
    final assetHierarchies = this.assetHierarchies;
    final assetId = this.assetId;
    final assetLastUpdateDate = this.assetLastUpdateDate;
    final assetModelId = this.assetModelId;
    final assetName = this.assetName;
    final assetProperties = this.assetProperties;
    final assetStatus = this.assetStatus;
    final assetCompositeModelSummaries = this.assetCompositeModelSummaries;
    final assetCompositeModels = this.assetCompositeModels;
    final assetDescription = this.assetDescription;
    final assetExternalId = this.assetExternalId;
    return {
      'assetArn': assetArn,
      'assetCreationDate': unixTimestampToJson(assetCreationDate),
      'assetHierarchies': assetHierarchies,
      'assetId': assetId,
      'assetLastUpdateDate': unixTimestampToJson(assetLastUpdateDate),
      'assetModelId': assetModelId,
      'assetName': assetName,
      'assetProperties': assetProperties,
      'assetStatus': assetStatus,
      if (assetCompositeModelSummaries != null)
        'assetCompositeModelSummaries': assetCompositeModelSummaries,
      if (assetCompositeModels != null)
        'assetCompositeModels': assetCompositeModels,
      if (assetDescription != null) 'assetDescription': assetDescription,
      if (assetExternalId != null) 'assetExternalId': assetExternalId,
    };
  }
}

/// @nodoc
class DescribeAssetCompositeModelResponse {
  /// A description for the composite model.
  final String assetCompositeModelDescription;

  /// The ID of a composite model on this asset.
  final String assetCompositeModelId;

  /// The unique, friendly name for the composite model.
  final String assetCompositeModelName;

  /// The path to the composite model listing the parent composite models.
  final List<AssetCompositeModelPathSegment> assetCompositeModelPath;

  /// The property definitions of the composite model that was used to create the
  /// asset.
  final List<AssetProperty> assetCompositeModelProperties;

  /// The list of composite model summaries.
  final List<AssetCompositeModelSummary> assetCompositeModelSummaries;

  /// The composite model type. Valid values are <code>AWS/ALARM</code>,
  /// <code>CUSTOM</code>, or <code> AWS/L4E_ANOMALY</code>.
  final String assetCompositeModelType;

  /// The ID of the asset, in UUID format. This ID uniquely identifies the asset
  /// within IoT SiteWise and can be used with other IoT SiteWise APIs.
  final String assetId;

  /// The available actions for a composite model on this asset.
  final List<ActionDefinition>? actionDefinitions;

  /// An external ID to assign to the asset model.
  ///
  /// If the composite model is a component-based composite model, or one nested
  /// inside a component model, you can only set the external ID using
  /// <code>UpdateAssetModelCompositeModel</code> and specifying the derived ID of
  /// the model or property from the created model it's a part of.
  final String? assetCompositeModelExternalId;

  DescribeAssetCompositeModelResponse({
    required this.assetCompositeModelDescription,
    required this.assetCompositeModelId,
    required this.assetCompositeModelName,
    required this.assetCompositeModelPath,
    required this.assetCompositeModelProperties,
    required this.assetCompositeModelSummaries,
    required this.assetCompositeModelType,
    required this.assetId,
    this.actionDefinitions,
    this.assetCompositeModelExternalId,
  });

  factory DescribeAssetCompositeModelResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeAssetCompositeModelResponse(
      assetCompositeModelDescription:
          (json['assetCompositeModelDescription'] as String?) ?? '',
      assetCompositeModelId: (json['assetCompositeModelId'] as String?) ?? '',
      assetCompositeModelName:
          (json['assetCompositeModelName'] as String?) ?? '',
      assetCompositeModelPath:
          ((json['assetCompositeModelPath'] as List?) ?? const [])
              .nonNulls
              .map((e) => AssetCompositeModelPathSegment.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      assetCompositeModelProperties:
          ((json['assetCompositeModelProperties'] as List?) ?? const [])
              .nonNulls
              .map((e) => AssetProperty.fromJson(e as Map<String, dynamic>))
              .toList(),
      assetCompositeModelSummaries: ((json['assetCompositeModelSummaries']
                  as List?) ??
              const [])
          .nonNulls
          .map((e) =>
              AssetCompositeModelSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      assetCompositeModelType:
          (json['assetCompositeModelType'] as String?) ?? '',
      assetId: (json['assetId'] as String?) ?? '',
      actionDefinitions: (json['actionDefinitions'] as List?)
          ?.nonNulls
          .map((e) => ActionDefinition.fromJson(e as Map<String, dynamic>))
          .toList(),
      assetCompositeModelExternalId:
          json['assetCompositeModelExternalId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final assetCompositeModelDescription = this.assetCompositeModelDescription;
    final assetCompositeModelId = this.assetCompositeModelId;
    final assetCompositeModelName = this.assetCompositeModelName;
    final assetCompositeModelPath = this.assetCompositeModelPath;
    final assetCompositeModelProperties = this.assetCompositeModelProperties;
    final assetCompositeModelSummaries = this.assetCompositeModelSummaries;
    final assetCompositeModelType = this.assetCompositeModelType;
    final assetId = this.assetId;
    final actionDefinitions = this.actionDefinitions;
    final assetCompositeModelExternalId = this.assetCompositeModelExternalId;
    return {
      'assetCompositeModelDescription': assetCompositeModelDescription,
      'assetCompositeModelId': assetCompositeModelId,
      'assetCompositeModelName': assetCompositeModelName,
      'assetCompositeModelPath': assetCompositeModelPath,
      'assetCompositeModelProperties': assetCompositeModelProperties,
      'assetCompositeModelSummaries': assetCompositeModelSummaries,
      'assetCompositeModelType': assetCompositeModelType,
      'assetId': assetId,
      if (actionDefinitions != null) 'actionDefinitions': actionDefinitions,
      if (assetCompositeModelExternalId != null)
        'assetCompositeModelExternalId': assetCompositeModelExternalId,
    };
  }
}

/// @nodoc
class DescribeAssetModelResponse {
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the asset model, which has the following format.
  ///
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:asset-model/${AssetModelId}</code>
  final String assetModelArn;

  /// The date the asset model was created, in Unix epoch time.
  final DateTime assetModelCreationDate;

  /// The asset model's description.
  final String assetModelDescription;

  /// A list of asset model hierarchies that each contain a
  /// <code>childAssetModelId</code> and a <code>hierarchyId</code> (named
  /// <code>id</code>). A hierarchy specifies allowed parent/child asset
  /// relationships for an asset model.
  final List<AssetModelHierarchy> assetModelHierarchies;

  /// The ID of the asset model, in UUID format.
  final String assetModelId;

  /// The date the asset model was last updated, in Unix epoch time.
  final DateTime assetModelLastUpdateDate;

  /// The name of the asset model.
  final String assetModelName;

  /// The list of asset properties for the asset model.
  ///
  /// This object doesn't include properties that you define in composite models.
  /// You can find composite model properties in the
  /// <code>assetModelCompositeModels</code> object.
  final List<AssetModelProperty> assetModelProperties;

  /// The current status of the asset model, which contains a state and any error
  /// message.
  final AssetModelStatus assetModelStatus;

  /// The list of the immediate child custom composite model summaries for the
  /// asset model.
  final List<AssetModelCompositeModelSummary>?
      assetModelCompositeModelSummaries;

  /// The list of built-in composite models for the asset model, such as those
  /// with those of type <code>AWS/ALARMS</code>.
  final List<AssetModelCompositeModel>? assetModelCompositeModels;

  /// The external ID of the asset model, if any.
  final String? assetModelExternalId;

  /// The type of asset model.
  ///
  /// <ul>
  /// <li>
  /// <b>ASSET_MODEL</b> – (default) An asset model that you can use to create
  /// assets. Can't be included as a component in another asset model.
  /// </li>
  /// <li>
  /// <b>COMPONENT_MODEL</b> – A reusable component that you can include in the
  /// composite models of other asset models. You can't create assets directly
  /// from this type of asset model.
  /// </li>
  /// </ul>
  final AssetModelType? assetModelType;

  /// The version of the asset model. See <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/model-active-version.html">
  /// Asset model versions</a> in the <i>IoT SiteWise User Guide</i>.
  final String? assetModelVersion;

  /// The entity tag (ETag) is a hash of the retrieved version of the asset model.
  /// It's used to make concurrent updates safely to the resource. See <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/opt-locking-for-model.html">Optimistic
  /// locking for asset model writes</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// See <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/opt-locking-for-model.html">
  /// Optimistic locking for asset model writes</a> in the <i>IoT SiteWise User
  /// Guide</i>.
  final String? eTag;

  /// A list of interface details that describe the interfaces implemented by this
  /// asset model, including interface asset model IDs and property mappings.
  final List<InterfaceRelationship>? interfaceDetails;

  DescribeAssetModelResponse({
    required this.assetModelArn,
    required this.assetModelCreationDate,
    required this.assetModelDescription,
    required this.assetModelHierarchies,
    required this.assetModelId,
    required this.assetModelLastUpdateDate,
    required this.assetModelName,
    required this.assetModelProperties,
    required this.assetModelStatus,
    this.assetModelCompositeModelSummaries,
    this.assetModelCompositeModels,
    this.assetModelExternalId,
    this.assetModelType,
    this.assetModelVersion,
    this.eTag,
    this.interfaceDetails,
  });

  Map<String, dynamic> toJson() {
    final assetModelArn = this.assetModelArn;
    final assetModelCreationDate = this.assetModelCreationDate;
    final assetModelDescription = this.assetModelDescription;
    final assetModelHierarchies = this.assetModelHierarchies;
    final assetModelId = this.assetModelId;
    final assetModelLastUpdateDate = this.assetModelLastUpdateDate;
    final assetModelName = this.assetModelName;
    final assetModelProperties = this.assetModelProperties;
    final assetModelStatus = this.assetModelStatus;
    final assetModelCompositeModelSummaries =
        this.assetModelCompositeModelSummaries;
    final assetModelCompositeModels = this.assetModelCompositeModels;
    final assetModelExternalId = this.assetModelExternalId;
    final assetModelType = this.assetModelType;
    final assetModelVersion = this.assetModelVersion;
    final eTag = this.eTag;
    final interfaceDetails = this.interfaceDetails;
    return {
      'assetModelArn': assetModelArn,
      'assetModelCreationDate': unixTimestampToJson(assetModelCreationDate),
      'assetModelDescription': assetModelDescription,
      'assetModelHierarchies': assetModelHierarchies,
      'assetModelId': assetModelId,
      'assetModelLastUpdateDate': unixTimestampToJson(assetModelLastUpdateDate),
      'assetModelName': assetModelName,
      'assetModelProperties': assetModelProperties,
      'assetModelStatus': assetModelStatus,
      if (assetModelCompositeModelSummaries != null)
        'assetModelCompositeModelSummaries': assetModelCompositeModelSummaries,
      if (assetModelCompositeModels != null)
        'assetModelCompositeModels': assetModelCompositeModels,
      if (assetModelExternalId != null)
        'assetModelExternalId': assetModelExternalId,
      if (assetModelType != null) 'assetModelType': assetModelType.value,
      if (assetModelVersion != null) 'assetModelVersion': assetModelVersion,
      if (interfaceDetails != null) 'interfaceDetails': interfaceDetails,
    };
  }
}

/// @nodoc
class DescribeAssetModelCompositeModelResponse {
  /// The description for the composite model.
  final String assetModelCompositeModelDescription;

  /// The ID of a composite model on this asset model.
  final String assetModelCompositeModelId;

  /// The unique, friendly name for the composite model.
  final String assetModelCompositeModelName;

  /// The path to the composite model listing the parent composite models.
  final List<AssetModelCompositeModelPathSegment> assetModelCompositeModelPath;

  /// The property definitions of the composite model.
  final List<AssetModelProperty> assetModelCompositeModelProperties;

  /// The list of composite model summaries for the composite model.
  final List<AssetModelCompositeModelSummary> assetModelCompositeModelSummaries;

  /// The composite model type. Valid values are <code>AWS/ALARM</code>,
  /// <code>CUSTOM</code>, or <code> AWS/L4E_ANOMALY</code>.
  final String assetModelCompositeModelType;

  /// The ID of the asset model, in UUID format.
  final String assetModelId;

  /// The available actions for a composite model on this asset model.
  final List<ActionDefinition>? actionDefinitions;

  /// The external ID of a composite model on this asset model.
  final String? assetModelCompositeModelExternalId;

  /// Metadata for the composition relationship established by using
  /// <code>composedAssetModelId</code> in <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_CreateAssetModelCompositeModel.html">
  /// <code>CreateAssetModelCompositeModel</code> </a>. For instance, an array
  /// detailing the path of the composition relationship for this composite model.
  final CompositionDetails? compositionDetails;

  DescribeAssetModelCompositeModelResponse({
    required this.assetModelCompositeModelDescription,
    required this.assetModelCompositeModelId,
    required this.assetModelCompositeModelName,
    required this.assetModelCompositeModelPath,
    required this.assetModelCompositeModelProperties,
    required this.assetModelCompositeModelSummaries,
    required this.assetModelCompositeModelType,
    required this.assetModelId,
    this.actionDefinitions,
    this.assetModelCompositeModelExternalId,
    this.compositionDetails,
  });

  factory DescribeAssetModelCompositeModelResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeAssetModelCompositeModelResponse(
      assetModelCompositeModelDescription:
          (json['assetModelCompositeModelDescription'] as String?) ?? '',
      assetModelCompositeModelId:
          (json['assetModelCompositeModelId'] as String?) ?? '',
      assetModelCompositeModelName:
          (json['assetModelCompositeModelName'] as String?) ?? '',
      assetModelCompositeModelPath:
          ((json['assetModelCompositeModelPath'] as List?) ?? const [])
              .nonNulls
              .map((e) => AssetModelCompositeModelPathSegment.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      assetModelCompositeModelProperties:
          ((json['assetModelCompositeModelProperties'] as List?) ?? const [])
              .nonNulls
              .map(
                  (e) => AssetModelProperty.fromJson(e as Map<String, dynamic>))
              .toList(),
      assetModelCompositeModelSummaries:
          ((json['assetModelCompositeModelSummaries'] as List?) ?? const [])
              .nonNulls
              .map((e) => AssetModelCompositeModelSummary.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      assetModelCompositeModelType:
          (json['assetModelCompositeModelType'] as String?) ?? '',
      assetModelId: (json['assetModelId'] as String?) ?? '',
      actionDefinitions: (json['actionDefinitions'] as List?)
          ?.nonNulls
          .map((e) => ActionDefinition.fromJson(e as Map<String, dynamic>))
          .toList(),
      assetModelCompositeModelExternalId:
          json['assetModelCompositeModelExternalId'] as String?,
      compositionDetails: json['compositionDetails'] != null
          ? CompositionDetails.fromJson(
              json['compositionDetails'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final assetModelCompositeModelDescription =
        this.assetModelCompositeModelDescription;
    final assetModelCompositeModelId = this.assetModelCompositeModelId;
    final assetModelCompositeModelName = this.assetModelCompositeModelName;
    final assetModelCompositeModelPath = this.assetModelCompositeModelPath;
    final assetModelCompositeModelProperties =
        this.assetModelCompositeModelProperties;
    final assetModelCompositeModelSummaries =
        this.assetModelCompositeModelSummaries;
    final assetModelCompositeModelType = this.assetModelCompositeModelType;
    final assetModelId = this.assetModelId;
    final actionDefinitions = this.actionDefinitions;
    final assetModelCompositeModelExternalId =
        this.assetModelCompositeModelExternalId;
    final compositionDetails = this.compositionDetails;
    return {
      'assetModelCompositeModelDescription':
          assetModelCompositeModelDescription,
      'assetModelCompositeModelId': assetModelCompositeModelId,
      'assetModelCompositeModelName': assetModelCompositeModelName,
      'assetModelCompositeModelPath': assetModelCompositeModelPath,
      'assetModelCompositeModelProperties': assetModelCompositeModelProperties,
      'assetModelCompositeModelSummaries': assetModelCompositeModelSummaries,
      'assetModelCompositeModelType': assetModelCompositeModelType,
      'assetModelId': assetModelId,
      if (actionDefinitions != null) 'actionDefinitions': actionDefinitions,
      if (assetModelCompositeModelExternalId != null)
        'assetModelCompositeModelExternalId':
            assetModelCompositeModelExternalId,
      if (compositionDetails != null) 'compositionDetails': compositionDetails,
    };
  }
}

/// @nodoc
class DescribeAssetModelInterfaceRelationshipResponse {
  /// The ID of the asset model.
  final String assetModelId;

  /// A list of hierarchy mappings between the interface asset model and the asset
  /// model where the interface is applied.
  final List<HierarchyMapping> hierarchyMappings;

  /// The ID of the interface asset model.
  final String interfaceAssetModelId;

  /// A list of property mappings between the interface asset model and the asset
  /// model where the interface is applied.
  final List<PropertyMapping> propertyMappings;

  DescribeAssetModelInterfaceRelationshipResponse({
    required this.assetModelId,
    required this.hierarchyMappings,
    required this.interfaceAssetModelId,
    required this.propertyMappings,
  });

  factory DescribeAssetModelInterfaceRelationshipResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeAssetModelInterfaceRelationshipResponse(
      assetModelId: (json['assetModelId'] as String?) ?? '',
      hierarchyMappings: ((json['hierarchyMappings'] as List?) ?? const [])
          .nonNulls
          .map((e) => HierarchyMapping.fromJson(e as Map<String, dynamic>))
          .toList(),
      interfaceAssetModelId: (json['interfaceAssetModelId'] as String?) ?? '',
      propertyMappings: ((json['propertyMappings'] as List?) ?? const [])
          .nonNulls
          .map((e) => PropertyMapping.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final assetModelId = this.assetModelId;
    final hierarchyMappings = this.hierarchyMappings;
    final interfaceAssetModelId = this.interfaceAssetModelId;
    final propertyMappings = this.propertyMappings;
    return {
      'assetModelId': assetModelId,
      'hierarchyMappings': hierarchyMappings,
      'interfaceAssetModelId': interfaceAssetModelId,
      'propertyMappings': propertyMappings,
    };
  }
}

/// @nodoc
class DescribeAssetPropertyResponse {
  /// The ID of the asset, in UUID format.
  final String assetId;

  /// The ID of the asset model, in UUID format.
  final String assetModelId;

  /// The name of the asset.
  final String assetName;

  /// The external ID of the asset. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  final String? assetExternalId;

  /// The asset property's definition, alias, and notification state.
  ///
  /// This response includes this object for normal asset properties. If you
  /// describe an asset property in a composite model, this response includes the
  /// asset property information in <code>compositeModel</code>.
  final Property? assetProperty;

  /// The composite model that declares this asset property, if this asset
  /// property exists in a composite model.
  final CompositeModelProperty? compositeModel;

  DescribeAssetPropertyResponse({
    required this.assetId,
    required this.assetModelId,
    required this.assetName,
    this.assetExternalId,
    this.assetProperty,
    this.compositeModel,
  });

  factory DescribeAssetPropertyResponse.fromJson(Map<String, dynamic> json) {
    return DescribeAssetPropertyResponse(
      assetId: (json['assetId'] as String?) ?? '',
      assetModelId: (json['assetModelId'] as String?) ?? '',
      assetName: (json['assetName'] as String?) ?? '',
      assetExternalId: json['assetExternalId'] as String?,
      assetProperty: json['assetProperty'] != null
          ? Property.fromJson(json['assetProperty'] as Map<String, dynamic>)
          : null,
      compositeModel: json['compositeModel'] != null
          ? CompositeModelProperty.fromJson(
              json['compositeModel'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final assetId = this.assetId;
    final assetModelId = this.assetModelId;
    final assetName = this.assetName;
    final assetExternalId = this.assetExternalId;
    final assetProperty = this.assetProperty;
    final compositeModel = this.compositeModel;
    return {
      'assetId': assetId,
      'assetModelId': assetModelId,
      'assetName': assetName,
      if (assetExternalId != null) 'assetExternalId': assetExternalId,
      if (assetProperty != null) 'assetProperty': assetProperty,
      if (compositeModel != null) 'compositeModel': compositeModel,
    };
  }
}

/// @nodoc
class DescribeBulkImportJobResponse {
  /// The Amazon S3 destination where errors associated with the job creation
  /// request are saved.
  final ErrorReportLocation errorReportLocation;

  /// The files in the specified Amazon S3 bucket that contain your data. You can
  /// specify up to 100 files for each bulk import job. Each file supports the
  /// following size limits:
  ///
  /// <ul>
  /// <li>
  /// Parquet files – Up to 256 MiB.
  /// </li>
  /// <li>
  /// Other file formats – Up to 5 GiB.
  /// </li>
  /// </ul>
  final List<File> files;

  /// The date the job was created, in Unix epoch TIME.
  final DateTime jobCreationDate;

  /// The ID of the job.
  final String jobId;

  /// The date the job was last updated, in Unix epoch time.
  final DateTime jobLastUpdateDate;

  /// The unique name that helps identify the job request.
  final String jobName;

  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the IAM role that allows IoT SiteWise to read Amazon S3 data.
  final String jobRoleArn;

  /// The status of the bulk import job can be one of following values:
  ///
  /// <ul>
  /// <li>
  /// <code>PENDING</code> – IoT SiteWise is waiting for the current bulk import
  /// job to finish.
  /// </li>
  /// <li>
  /// <code>CANCELLED</code> – The bulk import job has been canceled.
  /// </li>
  /// <li>
  /// <code>RUNNING</code> – IoT SiteWise is processing your request to import
  /// your data from Amazon S3.
  /// </li>
  /// <li>
  /// <code>COMPLETED</code> – IoT SiteWise successfully completed your request to
  /// import data from Amazon S3.
  /// </li>
  /// <li>
  /// <code>FAILED</code> – IoT SiteWise couldn't process your request to import
  /// data from Amazon S3. You can use logs saved in the specified error report
  /// location in Amazon S3 to troubleshoot issues.
  /// </li>
  /// <li>
  /// <code>COMPLETED_WITH_FAILURES</code> – IoT SiteWise completed your request
  /// to import data from Amazon S3 with errors. You can use logs saved in the
  /// specified error report location in Amazon S3 to troubleshoot issues.
  /// </li>
  /// </ul>
  final JobStatus jobStatus;

  /// If set to true, ingest new data into IoT SiteWise storage. Measurements with
  /// notifications, metrics and transforms are computed. If set to false,
  /// historical data is ingested into IoT SiteWise as is.
  final bool? adaptiveIngestion;

  /// The ID of the dataset.
  final String? datasetId;

  /// If set to true, your data files is deleted from S3, after ingestion into IoT
  /// SiteWise storage.
  final bool? deleteFilesAfterImport;

  /// Contains the configuration information of a job, such as the file format
  /// used to save data in Amazon S3.
  final JobConfiguration? jobConfiguration;

  /// The name of the workspace.
  final String? workspaceName;

  DescribeBulkImportJobResponse({
    required this.errorReportLocation,
    required this.files,
    required this.jobCreationDate,
    required this.jobId,
    required this.jobLastUpdateDate,
    required this.jobName,
    required this.jobRoleArn,
    required this.jobStatus,
    this.adaptiveIngestion,
    this.datasetId,
    this.deleteFilesAfterImport,
    this.jobConfiguration,
    this.workspaceName,
  });

  factory DescribeBulkImportJobResponse.fromJson(Map<String, dynamic> json) {
    return DescribeBulkImportJobResponse(
      errorReportLocation: ErrorReportLocation.fromJson(
          (json['errorReportLocation'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      files: ((json['files'] as List?) ?? const [])
          .nonNulls
          .map((e) => File.fromJson(e as Map<String, dynamic>))
          .toList(),
      jobCreationDate:
          nonNullableTimeStampFromJson(json['jobCreationDate'] ?? 0),
      jobId: (json['jobId'] as String?) ?? '',
      jobLastUpdateDate:
          nonNullableTimeStampFromJson(json['jobLastUpdateDate'] ?? 0),
      jobName: (json['jobName'] as String?) ?? '',
      jobRoleArn: (json['jobRoleArn'] as String?) ?? '',
      jobStatus: JobStatus.fromString((json['jobStatus'] as String?) ?? ''),
      adaptiveIngestion: json['adaptiveIngestion'] as bool?,
      datasetId: json['datasetId'] as String?,
      deleteFilesAfterImport: json['deleteFilesAfterImport'] as bool?,
      jobConfiguration: json['jobConfiguration'] != null
          ? JobConfiguration.fromJson(
              json['jobConfiguration'] as Map<String, dynamic>)
          : null,
      workspaceName: json['workspaceName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final errorReportLocation = this.errorReportLocation;
    final files = this.files;
    final jobCreationDate = this.jobCreationDate;
    final jobId = this.jobId;
    final jobLastUpdateDate = this.jobLastUpdateDate;
    final jobName = this.jobName;
    final jobRoleArn = this.jobRoleArn;
    final jobStatus = this.jobStatus;
    final adaptiveIngestion = this.adaptiveIngestion;
    final datasetId = this.datasetId;
    final deleteFilesAfterImport = this.deleteFilesAfterImport;
    final jobConfiguration = this.jobConfiguration;
    final workspaceName = this.workspaceName;
    return {
      'errorReportLocation': errorReportLocation,
      'files': files,
      'jobCreationDate': unixTimestampToJson(jobCreationDate),
      'jobId': jobId,
      'jobLastUpdateDate': unixTimestampToJson(jobLastUpdateDate),
      'jobName': jobName,
      'jobRoleArn': jobRoleArn,
      'jobStatus': jobStatus.value,
      if (adaptiveIngestion != null) 'adaptiveIngestion': adaptiveIngestion,
      if (datasetId != null) 'datasetId': datasetId,
      if (deleteFilesAfterImport != null)
        'deleteFilesAfterImport': deleteFilesAfterImport,
      if (jobConfiguration != null) 'jobConfiguration': jobConfiguration,
      if (workspaceName != null) 'workspaceName': workspaceName,
    };
  }
}

/// @nodoc
class DescribeComputationModelResponse {
  /// The available actions for this computation model.
  final List<ActionDefinition> actionDefinitions;

  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the computation model, which has the following format.
  ///
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:computation-model/${ComputationModelId}</code>
  final String computationModelArn;

  /// The configuration for the computation model.
  final ComputationModelConfiguration computationModelConfiguration;

  /// The model creation date, in Unix epoch time.
  final DateTime computationModelCreationDate;

  /// The data binding for the computation model. Key is a variable name defined
  /// in configuration. Value is a <code>ComputationModelDataBindingValue</code>
  /// referenced by the variable.
  final Map<String, ComputationModelDataBindingValue>
      computationModelDataBinding;

  /// The ID of the computation model.
  final String computationModelId;

  /// The date the model was last updated, in Unix epoch time.
  final DateTime computationModelLastUpdateDate;

  /// The name of the computation model.
  final String computationModelName;

  /// The current status of the asset model, which contains a state and an error
  /// message if any.
  final ComputationModelStatus computationModelStatus;

  /// The version of the computation model.
  final String computationModelVersion;

  /// The description of the computation model.
  final String? computationModelDescription;

  DescribeComputationModelResponse({
    required this.actionDefinitions,
    required this.computationModelArn,
    required this.computationModelConfiguration,
    required this.computationModelCreationDate,
    required this.computationModelDataBinding,
    required this.computationModelId,
    required this.computationModelLastUpdateDate,
    required this.computationModelName,
    required this.computationModelStatus,
    required this.computationModelVersion,
    this.computationModelDescription,
  });

  factory DescribeComputationModelResponse.fromJson(Map<String, dynamic> json) {
    return DescribeComputationModelResponse(
      actionDefinitions: ((json['actionDefinitions'] as List?) ?? const [])
          .nonNulls
          .map((e) => ActionDefinition.fromJson(e as Map<String, dynamic>))
          .toList(),
      computationModelArn: (json['computationModelArn'] as String?) ?? '',
      computationModelConfiguration: ComputationModelConfiguration.fromJson(
          (json['computationModelConfiguration'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      computationModelCreationDate: nonNullableTimeStampFromJson(
          json['computationModelCreationDate'] ?? 0),
      computationModelDataBinding:
          ((json['computationModelDataBinding'] as Map<String, dynamic>?) ??
                  const <String, dynamic>{})
              .map((k, e) => MapEntry(
                  k,
                  ComputationModelDataBindingValue.fromJson(
                      e as Map<String, dynamic>))),
      computationModelId: (json['computationModelId'] as String?) ?? '',
      computationModelLastUpdateDate: nonNullableTimeStampFromJson(
          json['computationModelLastUpdateDate'] ?? 0),
      computationModelName: (json['computationModelName'] as String?) ?? '',
      computationModelStatus: ComputationModelStatus.fromJson(
          (json['computationModelStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      computationModelVersion:
          (json['computationModelVersion'] as String?) ?? '',
      computationModelDescription:
          json['computationModelDescription'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final actionDefinitions = this.actionDefinitions;
    final computationModelArn = this.computationModelArn;
    final computationModelConfiguration = this.computationModelConfiguration;
    final computationModelCreationDate = this.computationModelCreationDate;
    final computationModelDataBinding = this.computationModelDataBinding;
    final computationModelId = this.computationModelId;
    final computationModelLastUpdateDate = this.computationModelLastUpdateDate;
    final computationModelName = this.computationModelName;
    final computationModelStatus = this.computationModelStatus;
    final computationModelVersion = this.computationModelVersion;
    final computationModelDescription = this.computationModelDescription;
    return {
      'actionDefinitions': actionDefinitions,
      'computationModelArn': computationModelArn,
      'computationModelConfiguration': computationModelConfiguration,
      'computationModelCreationDate':
          unixTimestampToJson(computationModelCreationDate),
      'computationModelDataBinding': computationModelDataBinding,
      'computationModelId': computationModelId,
      'computationModelLastUpdateDate':
          unixTimestampToJson(computationModelLastUpdateDate),
      'computationModelName': computationModelName,
      'computationModelStatus': computationModelStatus,
      'computationModelVersion': computationModelVersion,
      if (computationModelDescription != null)
        'computationModelDescription': computationModelDescription,
    };
  }
}

/// @nodoc
class DescribeComputationModelExecutionSummaryResponse {
  /// Contains the execution summary of the computation model.
  final Map<String, String> computationModelExecutionSummary;

  /// The ID of the computation model.
  final String computationModelId;

  /// The detailed resource this execution summary resolves to.
  final ResolveTo? resolveTo;

  DescribeComputationModelExecutionSummaryResponse({
    required this.computationModelExecutionSummary,
    required this.computationModelId,
    this.resolveTo,
  });

  factory DescribeComputationModelExecutionSummaryResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeComputationModelExecutionSummaryResponse(
      computationModelExecutionSummary:
          ((json['computationModelExecutionSummary']
                      as Map<String, dynamic>?) ??
                  const <String, dynamic>{})
              .map((k, e) => MapEntry(k, e as String)),
      computationModelId: (json['computationModelId'] as String?) ?? '',
      resolveTo: json['resolveTo'] != null
          ? ResolveTo.fromJson(json['resolveTo'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final computationModelExecutionSummary =
        this.computationModelExecutionSummary;
    final computationModelId = this.computationModelId;
    final resolveTo = this.resolveTo;
    return {
      'computationModelExecutionSummary': computationModelExecutionSummary,
      'computationModelId': computationModelId,
      if (resolveTo != null) 'resolveTo': resolveTo,
    };
  }
}

/// @nodoc
class DescribeDashboardResponse {
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the dashboard, which has the following format.
  ///
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:dashboard/${DashboardId}</code>
  final String dashboardArn;

  /// The date the dashboard was created, in Unix epoch time.
  final DateTime dashboardCreationDate;

  /// The dashboard's definition JSON literal. For detailed information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/create-dashboards-using-aws-cli.html">Creating
  /// dashboards (CLI)</a> in the <i>IoT SiteWise User Guide</i>.
  final String dashboardDefinition;

  /// The ID of the dashboard.
  final String dashboardId;

  /// The date the dashboard was last updated, in Unix epoch time.
  final DateTime dashboardLastUpdateDate;

  /// The name of the dashboard.
  final String dashboardName;

  /// The ID of the project that the dashboard is in.
  final String projectId;

  /// The dashboard's description.
  final String? dashboardDescription;

  DescribeDashboardResponse({
    required this.dashboardArn,
    required this.dashboardCreationDate,
    required this.dashboardDefinition,
    required this.dashboardId,
    required this.dashboardLastUpdateDate,
    required this.dashboardName,
    required this.projectId,
    this.dashboardDescription,
  });

  factory DescribeDashboardResponse.fromJson(Map<String, dynamic> json) {
    return DescribeDashboardResponse(
      dashboardArn: (json['dashboardArn'] as String?) ?? '',
      dashboardCreationDate:
          nonNullableTimeStampFromJson(json['dashboardCreationDate'] ?? 0),
      dashboardDefinition: (json['dashboardDefinition'] as String?) ?? '',
      dashboardId: (json['dashboardId'] as String?) ?? '',
      dashboardLastUpdateDate:
          nonNullableTimeStampFromJson(json['dashboardLastUpdateDate'] ?? 0),
      dashboardName: (json['dashboardName'] as String?) ?? '',
      projectId: (json['projectId'] as String?) ?? '',
      dashboardDescription: json['dashboardDescription'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dashboardArn = this.dashboardArn;
    final dashboardCreationDate = this.dashboardCreationDate;
    final dashboardDefinition = this.dashboardDefinition;
    final dashboardId = this.dashboardId;
    final dashboardLastUpdateDate = this.dashboardLastUpdateDate;
    final dashboardName = this.dashboardName;
    final projectId = this.projectId;
    final dashboardDescription = this.dashboardDescription;
    return {
      'dashboardArn': dashboardArn,
      'dashboardCreationDate': unixTimestampToJson(dashboardCreationDate),
      'dashboardDefinition': dashboardDefinition,
      'dashboardId': dashboardId,
      'dashboardLastUpdateDate': unixTimestampToJson(dashboardLastUpdateDate),
      'dashboardName': dashboardName,
      'projectId': projectId,
      if (dashboardDescription != null)
        'dashboardDescription': dashboardDescription,
    };
  }
}

/// @nodoc
class DescribeDatasetResponse {
  /// The <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html">ARN</a>
  /// of the dataset. The format is
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:dataset/${DatasetId}</code>.
  final String datasetArn;

  /// The dataset creation date, in Unix epoch time.
  final DateTime datasetCreationDate;

  /// A description about the dataset, and its functionality.
  final String datasetDescription;

  /// The ID of the dataset.
  final String datasetId;

  /// The date the dataset was last updated, in Unix epoch time.
  final DateTime datasetLastUpdateDate;

  /// The name of the dataset.
  final String datasetName;

  /// The data source for the dataset.
  final DatasetSource datasetSource;

  /// The status of the dataset. This contains the state and any error messages.
  /// State is <code>CREATING</code> after a successfull call to this API, and any
  /// associated error message. The state is <code>ACTIVE</code> when ready to
  /// use.
  final DatasetStatus datasetStatus;

  /// The configuration for the dataset.
  final DatasetConfig? datasetConfig;

  /// The type of dataset: a session dataset, a curated dataset, or a connection
  /// to an external datasource.
  final DatasetTypeEnum? datasetType;

  /// The version of the dataset.
  final String? datasetVersion;

  /// The enrichment status of the dataset.
  final DatasetEnrichment? enrichmentStatus;

  /// The metadata for the dataset.
  final Map<String, String>? metadata;

  /// The name of the workspace that contains the dataset.
  final String? workspaceName;

  DescribeDatasetResponse({
    required this.datasetArn,
    required this.datasetCreationDate,
    required this.datasetDescription,
    required this.datasetId,
    required this.datasetLastUpdateDate,
    required this.datasetName,
    required this.datasetSource,
    required this.datasetStatus,
    this.datasetConfig,
    this.datasetType,
    this.datasetVersion,
    this.enrichmentStatus,
    this.metadata,
    this.workspaceName,
  });

  factory DescribeDatasetResponse.fromJson(Map<String, dynamic> json) {
    return DescribeDatasetResponse(
      datasetArn: (json['datasetArn'] as String?) ?? '',
      datasetCreationDate:
          nonNullableTimeStampFromJson(json['datasetCreationDate'] ?? 0),
      datasetDescription: (json['datasetDescription'] as String?) ?? '',
      datasetId: (json['datasetId'] as String?) ?? '',
      datasetLastUpdateDate:
          nonNullableTimeStampFromJson(json['datasetLastUpdateDate'] ?? 0),
      datasetName: (json['datasetName'] as String?) ?? '',
      datasetSource: DatasetSource.fromJson(
          (json['datasetSource'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      datasetStatus: DatasetStatus.fromJson(
          (json['datasetStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      datasetConfig: json['datasetConfig'] != null
          ? DatasetConfig.fromJson(
              json['datasetConfig'] as Map<String, dynamic>)
          : null,
      datasetType:
          (json['datasetType'] as String?)?.let(DatasetTypeEnum.fromString),
      datasetVersion: json['datasetVersion'] as String?,
      enrichmentStatus: json['enrichmentStatus'] != null
          ? DatasetEnrichment.fromJson(
              json['enrichmentStatus'] as Map<String, dynamic>)
          : null,
      metadata: (json['metadata'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      workspaceName: json['workspaceName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final datasetArn = this.datasetArn;
    final datasetCreationDate = this.datasetCreationDate;
    final datasetDescription = this.datasetDescription;
    final datasetId = this.datasetId;
    final datasetLastUpdateDate = this.datasetLastUpdateDate;
    final datasetName = this.datasetName;
    final datasetSource = this.datasetSource;
    final datasetStatus = this.datasetStatus;
    final datasetConfig = this.datasetConfig;
    final datasetType = this.datasetType;
    final datasetVersion = this.datasetVersion;
    final enrichmentStatus = this.enrichmentStatus;
    final metadata = this.metadata;
    final workspaceName = this.workspaceName;
    return {
      'datasetArn': datasetArn,
      'datasetCreationDate': unixTimestampToJson(datasetCreationDate),
      'datasetDescription': datasetDescription,
      'datasetId': datasetId,
      'datasetLastUpdateDate': unixTimestampToJson(datasetLastUpdateDate),
      'datasetName': datasetName,
      'datasetSource': datasetSource,
      'datasetStatus': datasetStatus,
      if (datasetConfig != null) 'datasetConfig': datasetConfig,
      if (datasetType != null) 'datasetType': datasetType.value,
      if (datasetVersion != null) 'datasetVersion': datasetVersion,
      if (enrichmentStatus != null) 'enrichmentStatus': enrichmentStatus,
      if (metadata != null) 'metadata': metadata,
      if (workspaceName != null) 'workspaceName': workspaceName,
    };
  }
}

/// Response for describe dataset export job request.
///
/// @nodoc
class DescribeDatasetExportJobResponse {
  /// The S3 URI where output clips are written.
  final String destinationS3Uri;

  /// The location where the error report will be written on failure.
  final ExportErrorReportLocation errorReportLocation;

  /// The processing input that was provided in the CreateDatasetExportJob
  /// request.
  final ProcessingInput input;

  /// The unique identifier for the dataset export job.
  final String jobId;

  /// The timestamp when the job started processing.
  final DateTime startedAt;

  /// The current status of the dataset export job.
  final DatasetExportJobStatus status;

  /// The name of the workspace that contains the dataset export job.
  final String workspaceName;

  /// The timestamp when the job completed, or null if the job is still running.
  final DateTime? completedAt;

  DescribeDatasetExportJobResponse({
    required this.destinationS3Uri,
    required this.errorReportLocation,
    required this.input,
    required this.jobId,
    required this.startedAt,
    required this.status,
    required this.workspaceName,
    this.completedAt,
  });

  factory DescribeDatasetExportJobResponse.fromJson(Map<String, dynamic> json) {
    return DescribeDatasetExportJobResponse(
      destinationS3Uri: (json['destinationS3Uri'] as String?) ?? '',
      errorReportLocation: ExportErrorReportLocation.fromJson(
          (json['errorReportLocation'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      input: ProcessingInput.fromJson(
          (json['input'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      jobId: (json['jobId'] as String?) ?? '',
      startedAt: nonNullableTimeStampFromJson(json['startedAt'] ?? 0),
      status:
          DatasetExportJobStatus.fromString((json['status'] as String?) ?? ''),
      workspaceName: (json['workspaceName'] as String?) ?? '',
      completedAt: timeStampFromJson(json['completedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final destinationS3Uri = this.destinationS3Uri;
    final errorReportLocation = this.errorReportLocation;
    final input = this.input;
    final jobId = this.jobId;
    final startedAt = this.startedAt;
    final status = this.status;
    final workspaceName = this.workspaceName;
    final completedAt = this.completedAt;
    return {
      'destinationS3Uri': destinationS3Uri,
      'errorReportLocation': errorReportLocation,
      'input': input,
      'jobId': jobId,
      'startedAt': unixTimestampToJson(startedAt),
      'status': status.value,
      'workspaceName': workspaceName,
      if (completedAt != null) 'completedAt': unixTimestampToJson(completedAt),
    };
  }
}

/// @nodoc
class DescribeDefaultEncryptionConfigurationResponse {
  /// The status of the account configuration. This contains the
  /// <code>ConfigurationState</code>. If there's an error, it also contains the
  /// <code>ErrorDetails</code>.
  final ConfigurationStatus configurationStatus;

  /// The type of encryption used for the encryption configuration.
  final EncryptionType encryptionType;

  /// The key ARN of the customer managed key used for KMS encryption if you use
  /// <code>KMS_BASED_ENCRYPTION</code>.
  final String? kmsKeyArn;

  DescribeDefaultEncryptionConfigurationResponse({
    required this.configurationStatus,
    required this.encryptionType,
    this.kmsKeyArn,
  });

  factory DescribeDefaultEncryptionConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeDefaultEncryptionConfigurationResponse(
      configurationStatus: ConfigurationStatus.fromJson(
          (json['configurationStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      encryptionType:
          EncryptionType.fromString((json['encryptionType'] as String?) ?? ''),
      kmsKeyArn: json['kmsKeyArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final configurationStatus = this.configurationStatus;
    final encryptionType = this.encryptionType;
    final kmsKeyArn = this.kmsKeyArn;
    return {
      'configurationStatus': configurationStatus,
      'encryptionType': encryptionType.value,
      if (kmsKeyArn != null) 'kmsKeyArn': kmsKeyArn,
    };
  }
}

/// @nodoc
class DescribeEnrichmentJobResponse {
  /// Timestamp when the enrichment job was created in ISO 8601 format.
  final DateTime createdAt;

  /// The complete job configuration as originally submitted, including the
  /// analysis type and parameters. For event detection jobs, this includes the
  /// dataset ID, time series identifier, and trim settings defining the analysis
  /// time range.
  final EnrichmentJobConfiguration jobConfiguration;

  /// The unique identifier of the enrichment job.
  final String jobId;

  /// The type of enrichment job, derived from the job configuration. Currently
  /// EVENT_DETECTION is the only supported type.
  final JobType jobType;

  /// Current status of the enrichment job. Possible values:
  ///
  /// <ul>
  /// <li>PENDING: Job is waiting to start processing</li>
  /// <li>RUNNING: Job is actively processing video data</li>
  /// <li>COMPLETED: Job finished successfully; embeddings available in IoT
  /// SiteWise</li>
  /// <li>FAILED: Job encountered an error; see failureMessage for details</li>
  /// <li>TIMED_OUT: Job exceeded maximum processing time limit</li>
  /// <li>CANCELLED: Job was cancelled by user request</li>
  /// </ul>
  final EnrichmentJobStatus status;

  /// The name of the IoT SiteWise workspace containing the job.
  final String workspaceName;

  /// Timestamp when the job was cancelled in ISO 8601 format. Only present if
  /// status is CANCELLED.
  final DateTime? cancelledAt;

  /// Timestamp when the job completed successfully in ISO 8601 format. Only
  /// present if status is COMPLETED.
  final DateTime? completedAt;

  /// Human-readable error message explaining why the job failed. Only present if
  /// status is FAILED. Use this information to diagnose configuration issues,
  /// permission problems, or data processing errors.
  final String? failureMessage;

  /// Timestamp when the job status was last updated in ISO 8601 format. Useful
  /// for tracking recent activity.
  final DateTime? updatedAt;

  DescribeEnrichmentJobResponse({
    required this.createdAt,
    required this.jobConfiguration,
    required this.jobId,
    required this.jobType,
    required this.status,
    required this.workspaceName,
    this.cancelledAt,
    this.completedAt,
    this.failureMessage,
    this.updatedAt,
  });

  factory DescribeEnrichmentJobResponse.fromJson(Map<String, dynamic> json) {
    return DescribeEnrichmentJobResponse(
      createdAt: nonNullableTimeStampFromJson(json['createdAt'] ?? 0),
      jobConfiguration: EnrichmentJobConfiguration.fromJson(
          (json['jobConfiguration'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      jobId: (json['jobId'] as String?) ?? '',
      jobType: JobType.fromString((json['jobType'] as String?) ?? ''),
      status: EnrichmentJobStatus.fromString((json['status'] as String?) ?? ''),
      workspaceName: (json['workspaceName'] as String?) ?? '',
      cancelledAt: timeStampFromJson(json['cancelledAt']),
      completedAt: timeStampFromJson(json['completedAt']),
      failureMessage: json['failureMessage'] as String?,
      updatedAt: timeStampFromJson(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final createdAt = this.createdAt;
    final jobConfiguration = this.jobConfiguration;
    final jobId = this.jobId;
    final jobType = this.jobType;
    final status = this.status;
    final workspaceName = this.workspaceName;
    final cancelledAt = this.cancelledAt;
    final completedAt = this.completedAt;
    final failureMessage = this.failureMessage;
    final updatedAt = this.updatedAt;
    return {
      'createdAt': unixTimestampToJson(createdAt),
      'jobConfiguration': jobConfiguration,
      'jobId': jobId,
      'jobType': jobType.value,
      'status': status.value,
      'workspaceName': workspaceName,
      if (cancelledAt != null) 'cancelledAt': unixTimestampToJson(cancelledAt),
      if (completedAt != null) 'completedAt': unixTimestampToJson(completedAt),
      if (failureMessage != null) 'failureMessage': failureMessage,
      if (updatedAt != null) 'updatedAt': unixTimestampToJson(updatedAt),
    };
  }
}

/// @nodoc
class DescribeExecutionResponse {
  /// The ID of the execution.
  final String executionId;

  /// The time the process started.
  final DateTime executionStartTime;

  /// The status of the execution process.
  final ExecutionStatus executionStatus;
  final TargetResource targetResource;

  /// The version of the target resource.
  final String targetResourceVersion;

  /// The type of action exectued.
  final String? actionType;

  /// Provides detailed information about the execution of your anomaly detection
  /// models. This includes model metrics and training timestamps for both
  /// training and inference actions.
  ///
  /// <ul>
  /// <li>
  /// The training action (Amazon Web Services/ANOMALY_DETECTION_TRAINING),
  /// includes performance metrics that help you compare different versions of
  /// your anomaly detection models. These metrics provide insights into the
  /// model's performance during the training process.
  /// </li>
  /// <li>
  /// The inference action (Amazon Web Services/ANOMALY_DETECTION_INFERENCE),
  /// includes information about the results of executing your anomaly detection
  /// models. This helps you understand the output of your models and assess their
  /// performance.
  /// </li>
  /// </ul>
  final Map<String, String>? executionDetails;

  /// The time the process ended.
  final DateTime? executionEndTime;

  /// Entity version used for the execution.
  final String? executionEntityVersion;

  /// The result of the execution.
  final Map<String, String>? executionResult;

  /// The detailed resource this execution resolves to.
  final ResolveTo? resolveTo;

  DescribeExecutionResponse({
    required this.executionId,
    required this.executionStartTime,
    required this.executionStatus,
    required this.targetResource,
    required this.targetResourceVersion,
    this.actionType,
    this.executionDetails,
    this.executionEndTime,
    this.executionEntityVersion,
    this.executionResult,
    this.resolveTo,
  });

  factory DescribeExecutionResponse.fromJson(Map<String, dynamic> json) {
    return DescribeExecutionResponse(
      executionId: (json['executionId'] as String?) ?? '',
      executionStartTime:
          nonNullableTimeStampFromJson(json['executionStartTime'] ?? 0),
      executionStatus: ExecutionStatus.fromJson(
          (json['executionStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      targetResource: TargetResource.fromJson(
          (json['targetResource'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      targetResourceVersion: (json['targetResourceVersion'] as String?) ?? '',
      actionType: json['actionType'] as String?,
      executionDetails: (json['executionDetails'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      executionEndTime: timeStampFromJson(json['executionEndTime']),
      executionEntityVersion: json['executionEntityVersion'] as String?,
      executionResult: (json['executionResult'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
      resolveTo: json['resolveTo'] != null
          ? ResolveTo.fromJson(json['resolveTo'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final executionId = this.executionId;
    final executionStartTime = this.executionStartTime;
    final executionStatus = this.executionStatus;
    final targetResource = this.targetResource;
    final targetResourceVersion = this.targetResourceVersion;
    final actionType = this.actionType;
    final executionDetails = this.executionDetails;
    final executionEndTime = this.executionEndTime;
    final executionEntityVersion = this.executionEntityVersion;
    final executionResult = this.executionResult;
    final resolveTo = this.resolveTo;
    return {
      'executionId': executionId,
      'executionStartTime': unixTimestampToJson(executionStartTime),
      'executionStatus': executionStatus,
      'targetResource': targetResource,
      'targetResourceVersion': targetResourceVersion,
      if (actionType != null) 'actionType': actionType,
      if (executionDetails != null) 'executionDetails': executionDetails,
      if (executionEndTime != null)
        'executionEndTime': unixTimestampToJson(executionEndTime),
      if (executionEntityVersion != null)
        'executionEntityVersion': executionEntityVersion,
      if (executionResult != null) 'executionResult': executionResult,
      if (resolveTo != null) 'resolveTo': resolveTo,
    };
  }
}

/// @nodoc
class DescribeGatewayResponse {
  /// The date the gateway was created, in Unix epoch time.
  final DateTime creationDate;

  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the gateway, which has the following format.
  ///
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:gateway/${GatewayId}</code>
  final String gatewayArn;

  /// A list of gateway capability summaries that each contain a namespace and
  /// status. Each gateway capability defines data sources for the gateway. To
  /// retrieve a capability configuration's definition, use <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_DescribeGatewayCapabilityConfiguration.html">DescribeGatewayCapabilityConfiguration</a>.
  final List<GatewayCapabilitySummary> gatewayCapabilitySummaries;

  /// The ID of the gateway device.
  final String gatewayId;

  /// The name of the gateway.
  final String gatewayName;

  /// The date the gateway was last updated, in Unix epoch time.
  final DateTime lastUpdateDate;

  /// The gateway's platform.
  final GatewayPlatform? gatewayPlatform;

  /// The version of the gateway. A value of <code>3</code> indicates an
  /// MQTT-enabled, V3 gateway, while <code>2</code> indicates a Classic streams,
  /// V2 gateway.
  final String? gatewayVersion;

  DescribeGatewayResponse({
    required this.creationDate,
    required this.gatewayArn,
    required this.gatewayCapabilitySummaries,
    required this.gatewayId,
    required this.gatewayName,
    required this.lastUpdateDate,
    this.gatewayPlatform,
    this.gatewayVersion,
  });

  factory DescribeGatewayResponse.fromJson(Map<String, dynamic> json) {
    return DescribeGatewayResponse(
      creationDate: nonNullableTimeStampFromJson(json['creationDate'] ?? 0),
      gatewayArn: (json['gatewayArn'] as String?) ?? '',
      gatewayCapabilitySummaries:
          ((json['gatewayCapabilitySummaries'] as List?) ?? const [])
              .nonNulls
              .map((e) =>
                  GatewayCapabilitySummary.fromJson(e as Map<String, dynamic>))
              .toList(),
      gatewayId: (json['gatewayId'] as String?) ?? '',
      gatewayName: (json['gatewayName'] as String?) ?? '',
      lastUpdateDate: nonNullableTimeStampFromJson(json['lastUpdateDate'] ?? 0),
      gatewayPlatform: json['gatewayPlatform'] != null
          ? GatewayPlatform.fromJson(
              json['gatewayPlatform'] as Map<String, dynamic>)
          : null,
      gatewayVersion: json['gatewayVersion'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final creationDate = this.creationDate;
    final gatewayArn = this.gatewayArn;
    final gatewayCapabilitySummaries = this.gatewayCapabilitySummaries;
    final gatewayId = this.gatewayId;
    final gatewayName = this.gatewayName;
    final lastUpdateDate = this.lastUpdateDate;
    final gatewayPlatform = this.gatewayPlatform;
    final gatewayVersion = this.gatewayVersion;
    return {
      'creationDate': unixTimestampToJson(creationDate),
      'gatewayArn': gatewayArn,
      'gatewayCapabilitySummaries': gatewayCapabilitySummaries,
      'gatewayId': gatewayId,
      'gatewayName': gatewayName,
      'lastUpdateDate': unixTimestampToJson(lastUpdateDate),
      if (gatewayPlatform != null) 'gatewayPlatform': gatewayPlatform,
      if (gatewayVersion != null) 'gatewayVersion': gatewayVersion,
    };
  }
}

/// @nodoc
class DescribeGatewayCapabilityConfigurationResponse {
  /// The JSON document that defines the gateway capability's configuration. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/configure-sources.html#configure-source-cli">Configuring
  /// data sources (CLI)</a> in the <i>IoT SiteWise User Guide</i>.
  final String capabilityConfiguration;

  /// The namespace of the gateway capability.
  final String capabilityNamespace;

  /// The synchronization status of the gateway capability configuration. The sync
  /// status can be one of the following:
  ///
  /// <ul>
  /// <li>
  /// <code>IN_SYNC</code> - The gateway is running with the latest configuration.
  /// </li>
  /// <li>
  /// <code>OUT_OF_SYNC</code> - The gateway hasn't received the latest
  /// configuration.
  /// </li>
  /// <li>
  /// <code>SYNC_FAILED</code> - The gateway rejected the latest configuration.
  /// </li>
  /// <li>
  /// <code>UNKNOWN</code> - The gateway hasn't reported its sync status.
  /// </li>
  /// <li>
  /// <code>NOT_APPLICABLE</code> - The gateway doesn't support this capability.
  /// This is most common when integrating partner data sources, because the data
  /// integration is handled externally by the partner.
  /// </li>
  /// </ul>
  final CapabilitySyncStatus capabilitySyncStatus;

  /// The ID of the gateway that defines the capability configuration.
  final String gatewayId;

  DescribeGatewayCapabilityConfigurationResponse({
    required this.capabilityConfiguration,
    required this.capabilityNamespace,
    required this.capabilitySyncStatus,
    required this.gatewayId,
  });

  factory DescribeGatewayCapabilityConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeGatewayCapabilityConfigurationResponse(
      capabilityConfiguration:
          (json['capabilityConfiguration'] as String?) ?? '',
      capabilityNamespace: (json['capabilityNamespace'] as String?) ?? '',
      capabilitySyncStatus: CapabilitySyncStatus.fromString(
          (json['capabilitySyncStatus'] as String?) ?? ''),
      gatewayId: (json['gatewayId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final capabilityConfiguration = this.capabilityConfiguration;
    final capabilityNamespace = this.capabilityNamespace;
    final capabilitySyncStatus = this.capabilitySyncStatus;
    final gatewayId = this.gatewayId;
    return {
      'capabilityConfiguration': capabilityConfiguration,
      'capabilityNamespace': capabilityNamespace,
      'capabilitySyncStatus': capabilitySyncStatus.value,
      'gatewayId': gatewayId,
    };
  }
}

/// @nodoc
class DescribeLoggingOptionsResponse {
  /// The current logging options.
  final LoggingOptions loggingOptions;

  DescribeLoggingOptionsResponse({
    required this.loggingOptions,
  });

  factory DescribeLoggingOptionsResponse.fromJson(Map<String, dynamic> json) {
    return DescribeLoggingOptionsResponse(
      loggingOptions: LoggingOptions.fromJson(
          (json['loggingOptions'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final loggingOptions = this.loggingOptions;
    return {
      'loggingOptions': loggingOptions,
    };
  }
}

/// Response structure for DescribePipeline operation.
///
/// @nodoc
class DescribePipelineResponse {
  /// The list of compute nodes that form the pipeline DAG.
  final List<ComputeNode> computations;

  /// The time the pipeline was created, in Unix epoch time.
  final DateTime createdAt;

  /// The ARN of the pipeline.
  final String pipelineArn;

  /// A unique name of the pipeline within the workspace.
  final String pipelineName;

  /// The current lifecycle status of the pipeline.
  final ResourceStatus status;

  /// The time the pipeline was last updated, in Unix epoch time.
  final DateTime updatedAt;

  /// The version of the pipeline.
  final String version;

  /// The name of the workspace.
  final String workspaceName;

  /// The description of the pipeline.
  final String? description;

  /// The environment variables shared across all compute nodes in the pipeline.
  final Map<String, String>? environmentVariables;

  DescribePipelineResponse({
    required this.computations,
    required this.createdAt,
    required this.pipelineArn,
    required this.pipelineName,
    required this.status,
    required this.updatedAt,
    required this.version,
    required this.workspaceName,
    this.description,
    this.environmentVariables,
  });

  factory DescribePipelineResponse.fromJson(Map<String, dynamic> json) {
    return DescribePipelineResponse(
      computations: ((json['computations'] as List?) ?? const [])
          .nonNulls
          .map((e) => ComputeNode.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: nonNullableTimeStampFromJson(json['createdAt'] ?? 0),
      pipelineArn: (json['pipelineArn'] as String?) ?? '',
      pipelineName: (json['pipelineName'] as String?) ?? '',
      status: ResourceStatus.fromJson(
          (json['status'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      updatedAt: nonNullableTimeStampFromJson(json['updatedAt'] ?? 0),
      version: (json['version'] as String?) ?? '',
      workspaceName: (json['workspaceName'] as String?) ?? '',
      description: json['description'] as String?,
      environmentVariables:
          (json['environmentVariables'] as Map<String, dynamic>?)
              ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final computations = this.computations;
    final createdAt = this.createdAt;
    final pipelineArn = this.pipelineArn;
    final pipelineName = this.pipelineName;
    final status = this.status;
    final updatedAt = this.updatedAt;
    final version = this.version;
    final workspaceName = this.workspaceName;
    final description = this.description;
    final environmentVariables = this.environmentVariables;
    return {
      'computations': computations,
      'createdAt': unixTimestampToJson(createdAt),
      'pipelineArn': pipelineArn,
      'pipelineName': pipelineName,
      'status': status,
      'updatedAt': unixTimestampToJson(updatedAt),
      'version': version,
      'workspaceName': workspaceName,
      if (description != null) 'description': description,
      if (environmentVariables != null)
        'environmentVariables': environmentVariables,
    };
  }
}

/// Response structure for DescribePipelineExecution operation.
///
/// @nodoc
class DescribePipelineExecutionResponse {
  /// A list of compute node execution details within this pipeline execution.
  final List<ComputeNodeExecutionDetails> computeNodeExecutionDetails;

  /// The unique identifier of the pipeline execution.
  final String pipelineExecutionId;

  /// The name of the pipeline.
  final String pipelineName;

  /// The pipeline version this execution ran against.
  final String pipelineVersion;

  /// The environment variables provided as input for the pipeline execution.
  final ExecutionEnvironmentVariables requestEnvironmentVariables;

  /// The current execution status of the pipeline.
  final PipelineExecutionStatus status;

  /// The name of the workspace.
  final String workspaceName;

  /// The time the pipeline execution completed, in Unix epoch time.
  final DateTime? endTime;

  /// Scheduling priority for the execution. When not specified, defaults to
  /// lowest priority.
  final int? executionPriority;

  /// The token to be used for the next set of paginated results.
  final String? nextToken;

  /// The time the pipeline execution started, in Unix epoch time.
  final DateTime? startTime;

  DescribePipelineExecutionResponse({
    required this.computeNodeExecutionDetails,
    required this.pipelineExecutionId,
    required this.pipelineName,
    required this.pipelineVersion,
    required this.requestEnvironmentVariables,
    required this.status,
    required this.workspaceName,
    this.endTime,
    this.executionPriority,
    this.nextToken,
    this.startTime,
  });

  factory DescribePipelineExecutionResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribePipelineExecutionResponse(
      computeNodeExecutionDetails: ((json['computeNodeExecutionDetails']
                  as List?) ??
              const [])
          .nonNulls
          .map((e) =>
              ComputeNodeExecutionDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
      pipelineExecutionId: (json['pipelineExecutionId'] as String?) ?? '',
      pipelineName: (json['pipelineName'] as String?) ?? '',
      pipelineVersion: (json['pipelineVersion'] as String?) ?? '',
      requestEnvironmentVariables: ExecutionEnvironmentVariables.fromJson(
          (json['requestEnvironmentVariables'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      status: PipelineExecutionStatus.fromJson(
          (json['status'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      workspaceName: (json['workspaceName'] as String?) ?? '',
      endTime: timeStampFromJson(json['endTime']),
      executionPriority: json['executionPriority'] as int?,
      nextToken: json['nextToken'] as String?,
      startTime: timeStampFromJson(json['startTime']),
    );
  }

  Map<String, dynamic> toJson() {
    final computeNodeExecutionDetails = this.computeNodeExecutionDetails;
    final pipelineExecutionId = this.pipelineExecutionId;
    final pipelineName = this.pipelineName;
    final pipelineVersion = this.pipelineVersion;
    final requestEnvironmentVariables = this.requestEnvironmentVariables;
    final status = this.status;
    final workspaceName = this.workspaceName;
    final endTime = this.endTime;
    final executionPriority = this.executionPriority;
    final nextToken = this.nextToken;
    final startTime = this.startTime;
    return {
      'computeNodeExecutionDetails': computeNodeExecutionDetails,
      'pipelineExecutionId': pipelineExecutionId,
      'pipelineName': pipelineName,
      'pipelineVersion': pipelineVersion,
      'requestEnvironmentVariables': requestEnvironmentVariables,
      'status': status,
      'workspaceName': workspaceName,
      if (endTime != null) 'endTime': unixTimestampToJson(endTime),
      if (executionPriority != null) 'executionPriority': executionPriority,
      if (nextToken != null) 'nextToken': nextToken,
      if (startTime != null) 'startTime': unixTimestampToJson(startTime),
    };
  }
}

/// @nodoc
class DescribePortalResponse {
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the portal, which has the following format.
  ///
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:portal/${PortalId}</code>
  final String portalArn;

  /// The IAM Identity Center application generated client ID (used with IAM
  /// Identity Center API operations). IoT SiteWise includes
  /// <code>portalClientId</code> for only portals that use IAM Identity Center to
  /// authenticate users.
  final String portalClientId;

  /// The Amazon Web Services administrator's contact email address.
  final String portalContactEmail;

  /// The date the portal was created, in Unix epoch time.
  final DateTime portalCreationDate;

  /// The ID of the portal.
  final String portalId;

  /// The date the portal was last updated, in Unix epoch time.
  final DateTime portalLastUpdateDate;

  /// The name of the portal.
  final String portalName;

  /// The URL for the IoT SiteWise Monitor portal. You can use this URL to access
  /// portals that use IAM Identity Center for authentication. For portals that
  /// use IAM for authentication, you must use the IoT SiteWise console to get a
  /// URL that you can use to access the portal.
  final String portalStartUrl;

  /// The current status of the portal, which contains a state and any error
  /// message.
  final PortalStatus portalStatus;

  /// Contains the configuration information of an alarm created in an IoT
  /// SiteWise Monitor portal.
  final Alarms? alarms;

  /// The email address that sends alarm notifications.
  final String? notificationSenderEmail;

  /// The service to use to authenticate users to the portal.
  final AuthMode? portalAuthMode;

  /// The portal's description.
  final String? portalDescription;

  /// The portal's logo image, which is available at a URL.
  final ImageLocation? portalLogoImageLocation;

  /// Define the type of portal. The value for IoT SiteWise Monitor (Classic) is
  /// <code>SITEWISE_PORTAL_V1</code>. The value for IoT SiteWise Monitor
  /// (AI-aware) is <code>SITEWISE_PORTAL_V2</code>.
  final PortalType? portalType;

  /// The configuration entry associated with the specific portal type. The value
  /// for IoT SiteWise Monitor (Classic) is <code>SITEWISE_PORTAL_V1</code>. The
  /// value for IoT SiteWise Monitor (AI-aware) is
  /// <code>SITEWISE_PORTAL_V2</code>.
  final Map<String, PortalTypeEntry>? portalTypeConfiguration;

  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the service role that allows the portal's users to access your IoT
  /// SiteWise resources on your behalf. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/monitor-service-role.html">Using
  /// service roles for IoT SiteWise Monitor</a> in the <i>IoT SiteWise User
  /// Guide</i>.
  final String? roleArn;

  DescribePortalResponse({
    required this.portalArn,
    required this.portalClientId,
    required this.portalContactEmail,
    required this.portalCreationDate,
    required this.portalId,
    required this.portalLastUpdateDate,
    required this.portalName,
    required this.portalStartUrl,
    required this.portalStatus,
    this.alarms,
    this.notificationSenderEmail,
    this.portalAuthMode,
    this.portalDescription,
    this.portalLogoImageLocation,
    this.portalType,
    this.portalTypeConfiguration,
    this.roleArn,
  });

  factory DescribePortalResponse.fromJson(Map<String, dynamic> json) {
    return DescribePortalResponse(
      portalArn: (json['portalArn'] as String?) ?? '',
      portalClientId: (json['portalClientId'] as String?) ?? '',
      portalContactEmail: (json['portalContactEmail'] as String?) ?? '',
      portalCreationDate:
          nonNullableTimeStampFromJson(json['portalCreationDate'] ?? 0),
      portalId: (json['portalId'] as String?) ?? '',
      portalLastUpdateDate:
          nonNullableTimeStampFromJson(json['portalLastUpdateDate'] ?? 0),
      portalName: (json['portalName'] as String?) ?? '',
      portalStartUrl: (json['portalStartUrl'] as String?) ?? '',
      portalStatus: PortalStatus.fromJson(
          (json['portalStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      alarms: json['alarms'] != null
          ? Alarms.fromJson(json['alarms'] as Map<String, dynamic>)
          : null,
      notificationSenderEmail: json['notificationSenderEmail'] as String?,
      portalAuthMode:
          (json['portalAuthMode'] as String?)?.let(AuthMode.fromString),
      portalDescription: json['portalDescription'] as String?,
      portalLogoImageLocation: json['portalLogoImageLocation'] != null
          ? ImageLocation.fromJson(
              json['portalLogoImageLocation'] as Map<String, dynamic>)
          : null,
      portalType: (json['portalType'] as String?)?.let(PortalType.fromString),
      portalTypeConfiguration: (json['portalTypeConfiguration']
              as Map<String, dynamic>?)
          ?.map((k, e) =>
              MapEntry(k, PortalTypeEntry.fromJson(e as Map<String, dynamic>))),
      roleArn: json['roleArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final portalArn = this.portalArn;
    final portalClientId = this.portalClientId;
    final portalContactEmail = this.portalContactEmail;
    final portalCreationDate = this.portalCreationDate;
    final portalId = this.portalId;
    final portalLastUpdateDate = this.portalLastUpdateDate;
    final portalName = this.portalName;
    final portalStartUrl = this.portalStartUrl;
    final portalStatus = this.portalStatus;
    final alarms = this.alarms;
    final notificationSenderEmail = this.notificationSenderEmail;
    final portalAuthMode = this.portalAuthMode;
    final portalDescription = this.portalDescription;
    final portalLogoImageLocation = this.portalLogoImageLocation;
    final portalType = this.portalType;
    final portalTypeConfiguration = this.portalTypeConfiguration;
    final roleArn = this.roleArn;
    return {
      'portalArn': portalArn,
      'portalClientId': portalClientId,
      'portalContactEmail': portalContactEmail,
      'portalCreationDate': unixTimestampToJson(portalCreationDate),
      'portalId': portalId,
      'portalLastUpdateDate': unixTimestampToJson(portalLastUpdateDate),
      'portalName': portalName,
      'portalStartUrl': portalStartUrl,
      'portalStatus': portalStatus,
      if (alarms != null) 'alarms': alarms,
      if (notificationSenderEmail != null)
        'notificationSenderEmail': notificationSenderEmail,
      if (portalAuthMode != null) 'portalAuthMode': portalAuthMode.value,
      if (portalDescription != null) 'portalDescription': portalDescription,
      if (portalLogoImageLocation != null)
        'portalLogoImageLocation': portalLogoImageLocation,
      if (portalType != null) 'portalType': portalType.value,
      if (portalTypeConfiguration != null)
        'portalTypeConfiguration': portalTypeConfiguration,
      if (roleArn != null) 'roleArn': roleArn,
    };
  }
}

/// @nodoc
class DescribeProjectResponse {
  /// The ID of the portal that the project is in.
  final String portalId;

  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the project, which has the following format.
  ///
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:project/${ProjectId}</code>
  final String projectArn;

  /// The date the project was created, in Unix epoch time.
  final DateTime projectCreationDate;

  /// The ID of the project.
  final String projectId;

  /// The date the project was last updated, in Unix epoch time.
  final DateTime projectLastUpdateDate;

  /// The name of the project.
  final String projectName;

  /// The project's description.
  final String? projectDescription;

  DescribeProjectResponse({
    required this.portalId,
    required this.projectArn,
    required this.projectCreationDate,
    required this.projectId,
    required this.projectLastUpdateDate,
    required this.projectName,
    this.projectDescription,
  });

  factory DescribeProjectResponse.fromJson(Map<String, dynamic> json) {
    return DescribeProjectResponse(
      portalId: (json['portalId'] as String?) ?? '',
      projectArn: (json['projectArn'] as String?) ?? '',
      projectCreationDate:
          nonNullableTimeStampFromJson(json['projectCreationDate'] ?? 0),
      projectId: (json['projectId'] as String?) ?? '',
      projectLastUpdateDate:
          nonNullableTimeStampFromJson(json['projectLastUpdateDate'] ?? 0),
      projectName: (json['projectName'] as String?) ?? '',
      projectDescription: json['projectDescription'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final portalId = this.portalId;
    final projectArn = this.projectArn;
    final projectCreationDate = this.projectCreationDate;
    final projectId = this.projectId;
    final projectLastUpdateDate = this.projectLastUpdateDate;
    final projectName = this.projectName;
    final projectDescription = this.projectDescription;
    return {
      'portalId': portalId,
      'projectArn': projectArn,
      'projectCreationDate': unixTimestampToJson(projectCreationDate),
      'projectId': projectId,
      'projectLastUpdateDate': unixTimestampToJson(projectLastUpdateDate),
      'projectName': projectName,
      if (projectDescription != null) 'projectDescription': projectDescription,
    };
  }
}

/// Contains the response for the DescribeQuery operation.
///
/// @nodoc
class DescribeQueryResponse {
  /// The unique identifier for the query execution.
  final String queryId;

  /// The current query status.
  final QueryStatus status;

  /// The date and time when the query was submitted, in Unix epoch time.
  final DateTime submittedAt;

  /// The date and time when the query reached a terminal state, in Unix epoch
  /// time. This field is present when the query status is COMPLETED, FAILED, or
  /// CANCELED.
  final DateTime? completedAt;

  /// A human-readable error description. This field is present when the query
  /// status is FAILED.
  final String? errorMessage;

  /// The query execution statistics. This field is present when the query status
  /// is COMPLETED.
  final QueryStatistics? statistics;

  DescribeQueryResponse({
    required this.queryId,
    required this.status,
    required this.submittedAt,
    this.completedAt,
    this.errorMessage,
    this.statistics,
  });

  factory DescribeQueryResponse.fromJson(Map<String, dynamic> json) {
    return DescribeQueryResponse(
      queryId: (json['queryId'] as String?) ?? '',
      status: QueryStatus.fromString((json['status'] as String?) ?? ''),
      submittedAt: nonNullableTimeStampFromJson(json['submittedAt'] ?? 0),
      completedAt: timeStampFromJson(json['completedAt']),
      errorMessage: json['errorMessage'] as String?,
      statistics: json['statistics'] != null
          ? QueryStatistics.fromJson(json['statistics'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final queryId = this.queryId;
    final status = this.status;
    final submittedAt = this.submittedAt;
    final completedAt = this.completedAt;
    final errorMessage = this.errorMessage;
    final statistics = this.statistics;
    return {
      'queryId': queryId,
      'status': status.value,
      'submittedAt': unixTimestampToJson(submittedAt),
      if (completedAt != null) 'completedAt': unixTimestampToJson(completedAt),
      if (errorMessage != null) 'errorMessage': errorMessage,
      if (statistics != null) 'statistics': statistics,
    };
  }
}

/// Output of the DescribeSearch operation.
///
/// @nodoc
class DescribeSearchResponse {
  /// The natural-language query that was submitted for the search.
  final String queryStatement;

  /// The unique identifier of the search.
  final String searchId;

  /// The search strategy used for the search.
  final SearchType searchType;

  /// The current status of the search.
  final SearchStatus status;

  /// The name of the workspace the search runs against.
  final String workspaceName;

  /// The group identifier associated with the search, if one was supplied on the
  /// request.
  final String? groupId;

  /// The time at which the search was started.
  final DateTime? startedAt;

  /// A human-readable explanation of the current status. Populated when the
  /// search has <code>FAILED</code>.
  final String? statusReason;

  DescribeSearchResponse({
    required this.queryStatement,
    required this.searchId,
    required this.searchType,
    required this.status,
    required this.workspaceName,
    this.groupId,
    this.startedAt,
    this.statusReason,
  });

  factory DescribeSearchResponse.fromJson(Map<String, dynamic> json) {
    return DescribeSearchResponse(
      queryStatement: (json['queryStatement'] as String?) ?? '',
      searchId: (json['searchId'] as String?) ?? '',
      searchType: SearchType.fromString((json['searchType'] as String?) ?? ''),
      status: SearchStatus.fromString((json['status'] as String?) ?? ''),
      workspaceName: (json['workspaceName'] as String?) ?? '',
      groupId: json['groupId'] as String?,
      startedAt: timeStampFromJson(json['startedAt']),
      statusReason: json['statusReason'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final queryStatement = this.queryStatement;
    final searchId = this.searchId;
    final searchType = this.searchType;
    final status = this.status;
    final workspaceName = this.workspaceName;
    final groupId = this.groupId;
    final startedAt = this.startedAt;
    final statusReason = this.statusReason;
    return {
      'queryStatement': queryStatement,
      'searchId': searchId,
      'searchType': searchType.value,
      'status': status.value,
      'workspaceName': workspaceName,
      if (groupId != null) 'groupId': groupId,
      if (startedAt != null) 'startedAt': unixTimestampToJson(startedAt),
      if (statusReason != null) 'statusReason': statusReason,
    };
  }
}

/// @nodoc
class DescribeStorageConfigurationResponse {
  final ConfigurationStatus configurationStatus;

  /// The storage tier that you specified for your data. The
  /// <code>storageType</code> parameter can be one of the following values:
  ///
  /// <ul>
  /// <li>
  /// <code>SITEWISE_DEFAULT_STORAGE</code> – IoT SiteWise saves your data into
  /// the hot tier. The hot tier is a service-managed database.
  /// </li>
  /// <li>
  /// <code>MULTI_LAYER_STORAGE</code> – IoT SiteWise saves your data in both the
  /// cold tier and the hot tier. The cold tier is a customer-managed Amazon S3
  /// bucket.
  /// </li>
  /// </ul>
  final StorageType storageType;

  /// Describes the configuration for ingesting NULL and NaN data. By default the
  /// feature is allowed. The feature is disallowed if the value is
  /// <code>true</code>.
  final bool? disallowIngestNullNaN;

  /// Contains the storage configuration for time series (data streams) that
  /// aren't associated with asset properties. The
  /// <code>disassociatedDataStorage</code> can be one of the following values:
  ///
  /// <ul>
  /// <li>
  /// <code>ENABLED</code> – IoT SiteWise accepts time series that aren't
  /// associated with asset properties.
  /// <important>
  /// After the <code>disassociatedDataStorage</code> is enabled, you can't
  /// disable it.
  /// </important> </li>
  /// <li>
  /// <code>DISABLED</code> – IoT SiteWise doesn't accept time series (data
  /// streams) that aren't associated with asset properties.
  /// </li>
  /// </ul>
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/data-streams.html">Data
  /// streams</a> in the <i>IoT SiteWise User Guide</i>.
  final DisassociatedDataStorageState? disassociatedDataStorage;

  /// The date the storage configuration was last updated, in Unix epoch time.
  final DateTime? lastUpdateDate;

  /// Contains information about the storage destination.
  final MultiLayerStorage? multiLayerStorage;

  /// The number of days your data is kept in the hot tier. By default, your data
  /// is kept indefinitely in the hot tier.
  final RetentionPeriod? retentionPeriod;

  /// A service managed storage tier optimized for analytical queries. It stores
  /// periodically uploaded, buffered and historical data ingested with the
  /// CreaeBulkImportJob API.
  final WarmTierState? warmTier;

  /// Set this period to specify how long your data is stored in the warm tier
  /// before it is deleted. You can set this only if cold tier is enabled.
  final WarmTierRetentionPeriod? warmTierRetentionPeriod;

  DescribeStorageConfigurationResponse({
    required this.configurationStatus,
    required this.storageType,
    this.disallowIngestNullNaN,
    this.disassociatedDataStorage,
    this.lastUpdateDate,
    this.multiLayerStorage,
    this.retentionPeriod,
    this.warmTier,
    this.warmTierRetentionPeriod,
  });

  factory DescribeStorageConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return DescribeStorageConfigurationResponse(
      configurationStatus: ConfigurationStatus.fromJson(
          (json['configurationStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      storageType:
          StorageType.fromString((json['storageType'] as String?) ?? ''),
      disallowIngestNullNaN: json['disallowIngestNullNaN'] as bool?,
      disassociatedDataStorage: (json['disassociatedDataStorage'] as String?)
          ?.let(DisassociatedDataStorageState.fromString),
      lastUpdateDate: timeStampFromJson(json['lastUpdateDate']),
      multiLayerStorage: json['multiLayerStorage'] != null
          ? MultiLayerStorage.fromJson(
              json['multiLayerStorage'] as Map<String, dynamic>)
          : null,
      retentionPeriod: json['retentionPeriod'] != null
          ? RetentionPeriod.fromJson(
              json['retentionPeriod'] as Map<String, dynamic>)
          : null,
      warmTier: (json['warmTier'] as String?)?.let(WarmTierState.fromString),
      warmTierRetentionPeriod: json['warmTierRetentionPeriod'] != null
          ? WarmTierRetentionPeriod.fromJson(
              json['warmTierRetentionPeriod'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final configurationStatus = this.configurationStatus;
    final storageType = this.storageType;
    final disallowIngestNullNaN = this.disallowIngestNullNaN;
    final disassociatedDataStorage = this.disassociatedDataStorage;
    final lastUpdateDate = this.lastUpdateDate;
    final multiLayerStorage = this.multiLayerStorage;
    final retentionPeriod = this.retentionPeriod;
    final warmTier = this.warmTier;
    final warmTierRetentionPeriod = this.warmTierRetentionPeriod;
    return {
      'configurationStatus': configurationStatus,
      'storageType': storageType.value,
      if (disallowIngestNullNaN != null)
        'disallowIngestNullNaN': disallowIngestNullNaN,
      if (disassociatedDataStorage != null)
        'disassociatedDataStorage': disassociatedDataStorage.value,
      if (lastUpdateDate != null)
        'lastUpdateDate': unixTimestampToJson(lastUpdateDate),
      if (multiLayerStorage != null) 'multiLayerStorage': multiLayerStorage,
      if (retentionPeriod != null) 'retentionPeriod': retentionPeriod,
      if (warmTier != null) 'warmTier': warmTier.value,
      if (warmTierRetentionPeriod != null)
        'warmTierRetentionPeriod': warmTierRetentionPeriod,
    };
  }
}

/// Response structure for DescribeTask operation.
///
/// @nodoc
class DescribeTaskResponse {
  /// The time the task was created, in Unix epoch time.
  final DateTime createdAt;

  /// The current lifecycle status of the task.
  final ResourceStatus status;

  /// The ARN of the task.
  final String taskArn;

  /// The task execution configuration. Contains a <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_ContainerTaskConfiguration.html">containerTaskConfiguration</a>
  /// for custom container workloads.
  final TaskConfiguration taskConfiguration;

  /// The name of the task.
  final String taskName;

  /// The time the task was last updated, in Unix epoch time.
  final DateTime updatedAt;

  /// The version of the task.
  final String version;

  /// The name of the workspace.
  final String workspaceName;

  /// The description of the task.
  final String? description;

  DescribeTaskResponse({
    required this.createdAt,
    required this.status,
    required this.taskArn,
    required this.taskConfiguration,
    required this.taskName,
    required this.updatedAt,
    required this.version,
    required this.workspaceName,
    this.description,
  });

  factory DescribeTaskResponse.fromJson(Map<String, dynamic> json) {
    return DescribeTaskResponse(
      createdAt: nonNullableTimeStampFromJson(json['createdAt'] ?? 0),
      status: ResourceStatus.fromJson(
          (json['status'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      taskArn: (json['taskArn'] as String?) ?? '',
      taskConfiguration: TaskConfiguration.fromJson(
          (json['taskConfiguration'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      taskName: (json['taskName'] as String?) ?? '',
      updatedAt: nonNullableTimeStampFromJson(json['updatedAt'] ?? 0),
      version: (json['version'] as String?) ?? '',
      workspaceName: (json['workspaceName'] as String?) ?? '',
      description: json['description'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final createdAt = this.createdAt;
    final status = this.status;
    final taskArn = this.taskArn;
    final taskConfiguration = this.taskConfiguration;
    final taskName = this.taskName;
    final updatedAt = this.updatedAt;
    final version = this.version;
    final workspaceName = this.workspaceName;
    final description = this.description;
    return {
      'createdAt': unixTimestampToJson(createdAt),
      'status': status,
      'taskArn': taskArn,
      'taskConfiguration': taskConfiguration,
      'taskName': taskName,
      'updatedAt': unixTimestampToJson(updatedAt),
      'version': version,
      'workspaceName': workspaceName,
      if (description != null) 'description': description,
    };
  }
}

/// @nodoc
class DescribeTimeSeriesResponse {
  /// The data type of the time series.
  ///
  /// If you specify <code>STRUCT</code>, you must also specify
  /// <code>dataTypeSpec</code> to identify the type of the structure for this
  /// time series.
  final PropertyDataType dataType;

  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the time series, which has the following format.
  ///
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:time-series/${TimeSeriesId}</code>
  final String timeSeriesArn;

  /// The date that the time series was created, in Unix epoch time.
  final DateTime timeSeriesCreationDate;

  /// The ID of the time series.
  final String timeSeriesId;

  /// The date that the time series was last updated, in Unix epoch time.
  final DateTime timeSeriesLastUpdateDate;

  /// The alias that identifies the time series.
  final String? alias;

  /// The ID of the asset in which the asset property was created.
  final String? assetId;

  /// The data type of the structure for this time series. This parameter is
  /// required for time series that have the <code>STRUCT</code> data type.
  ///
  /// The options for this parameter depend on the type of the composite model in
  /// which you created the asset property that is associated with your time
  /// series. Use <code>AWS/ALARM_STATE</code> for alarm state in alarm composite
  /// models.
  final String? dataTypeSpec;

  /// The ID of the asset property, in UUID format.
  final String? propertyId;

  /// The name of the workspace.
  final String? workspaceName;

  DescribeTimeSeriesResponse({
    required this.dataType,
    required this.timeSeriesArn,
    required this.timeSeriesCreationDate,
    required this.timeSeriesId,
    required this.timeSeriesLastUpdateDate,
    this.alias,
    this.assetId,
    this.dataTypeSpec,
    this.propertyId,
    this.workspaceName,
  });

  factory DescribeTimeSeriesResponse.fromJson(Map<String, dynamic> json) {
    return DescribeTimeSeriesResponse(
      dataType:
          PropertyDataType.fromString((json['dataType'] as String?) ?? ''),
      timeSeriesArn: (json['timeSeriesArn'] as String?) ?? '',
      timeSeriesCreationDate:
          nonNullableTimeStampFromJson(json['timeSeriesCreationDate'] ?? 0),
      timeSeriesId: (json['timeSeriesId'] as String?) ?? '',
      timeSeriesLastUpdateDate:
          nonNullableTimeStampFromJson(json['timeSeriesLastUpdateDate'] ?? 0),
      alias: json['alias'] as String?,
      assetId: json['assetId'] as String?,
      dataTypeSpec: json['dataTypeSpec'] as String?,
      propertyId: json['propertyId'] as String?,
      workspaceName: json['workspaceName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dataType = this.dataType;
    final timeSeriesArn = this.timeSeriesArn;
    final timeSeriesCreationDate = this.timeSeriesCreationDate;
    final timeSeriesId = this.timeSeriesId;
    final timeSeriesLastUpdateDate = this.timeSeriesLastUpdateDate;
    final alias = this.alias;
    final assetId = this.assetId;
    final dataTypeSpec = this.dataTypeSpec;
    final propertyId = this.propertyId;
    final workspaceName = this.workspaceName;
    return {
      'dataType': dataType.value,
      'timeSeriesArn': timeSeriesArn,
      'timeSeriesCreationDate': unixTimestampToJson(timeSeriesCreationDate),
      'timeSeriesId': timeSeriesId,
      'timeSeriesLastUpdateDate': unixTimestampToJson(timeSeriesLastUpdateDate),
      if (alias != null) 'alias': alias,
      if (assetId != null) 'assetId': assetId,
      if (dataTypeSpec != null) 'dataTypeSpec': dataTypeSpec,
      if (propertyId != null) 'propertyId': propertyId,
      if (workspaceName != null) 'workspaceName': workspaceName,
    };
  }
}

/// @nodoc
class DescribeWorkspaceResponse {
  /// The date the workspace was created, in Unix epoch time.
  final DateTime createdAt;

  /// The date the workspace was last updated, in Unix epoch time.
  final DateTime updatedAt;

  /// The ARN of the workspace.
  final String workspaceArn;

  /// The name of the workspace.
  final String workspaceName;

  /// The status of the workspace, which contains the state and any error message.
  final WorkspaceStatus workspaceStatus;

  /// The encryption configuration information for the workspace.
  final WorkspaceEncryptionConfigurationInfo? encryptionConfiguration;

  /// The description of the workspace.
  final String? workspaceDescription;

  DescribeWorkspaceResponse({
    required this.createdAt,
    required this.updatedAt,
    required this.workspaceArn,
    required this.workspaceName,
    required this.workspaceStatus,
    this.encryptionConfiguration,
    this.workspaceDescription,
  });

  factory DescribeWorkspaceResponse.fromJson(Map<String, dynamic> json) {
    return DescribeWorkspaceResponse(
      createdAt: nonNullableTimeStampFromJson(json['createdAt'] ?? 0),
      updatedAt: nonNullableTimeStampFromJson(json['updatedAt'] ?? 0),
      workspaceArn: (json['workspaceArn'] as String?) ?? '',
      workspaceName: (json['workspaceName'] as String?) ?? '',
      workspaceStatus: WorkspaceStatus.fromJson(
          (json['workspaceStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      encryptionConfiguration: json['encryptionConfiguration'] != null
          ? WorkspaceEncryptionConfigurationInfo.fromJson(
              json['encryptionConfiguration'] as Map<String, dynamic>)
          : null,
      workspaceDescription: json['workspaceDescription'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final createdAt = this.createdAt;
    final updatedAt = this.updatedAt;
    final workspaceArn = this.workspaceArn;
    final workspaceName = this.workspaceName;
    final workspaceStatus = this.workspaceStatus;
    final encryptionConfiguration = this.encryptionConfiguration;
    final workspaceDescription = this.workspaceDescription;
    return {
      'createdAt': unixTimestampToJson(createdAt),
      'updatedAt': unixTimestampToJson(updatedAt),
      'workspaceArn': workspaceArn,
      'workspaceName': workspaceName,
      'workspaceStatus': workspaceStatus,
      if (encryptionConfiguration != null)
        'encryptionConfiguration': encryptionConfiguration,
      if (workspaceDescription != null)
        'workspaceDescription': workspaceDescription,
    };
  }
}

/// @nodoc
class ExecuteActionResponse {
  /// The ID of the action.
  final String actionId;

  ExecuteActionResponse({
    required this.actionId,
  });

  factory ExecuteActionResponse.fromJson(Map<String, dynamic> json) {
    return ExecuteActionResponse(
      actionId: (json['actionId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final actionId = this.actionId;
    return {
      'actionId': actionId,
    };
  }
}

/// @nodoc
class ExecuteQueryResponse {
  /// Represents a single column in the query results.
  final List<ColumnInfo>? columns;

  /// The string that specifies the next page of results.
  final String? nextToken;

  /// Represents a single row in the query results.
  final List<Row>? rows;

  ExecuteQueryResponse({
    this.columns,
    this.nextToken,
    this.rows,
  });

  factory ExecuteQueryResponse.fromJson(Map<String, dynamic> json) {
    return ExecuteQueryResponse(
      columns: (json['columns'] as List?)
          ?.nonNulls
          .map((e) => ColumnInfo.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
      rows: (json['rows'] as List?)
          ?.nonNulls
          .map((e) => Row.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final columns = this.columns;
    final nextToken = this.nextToken;
    final rows = this.rows;
    return {
      if (columns != null) 'columns': columns,
      if (nextToken != null) 'nextToken': nextToken,
      if (rows != null) 'rows': rows,
    };
  }
}

/// @nodoc
class GetAssetPropertyAggregatesResponse {
  /// The requested aggregated values.
  final List<AggregatedValue> aggregatedValues;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  GetAssetPropertyAggregatesResponse({
    required this.aggregatedValues,
    this.nextToken,
  });

  factory GetAssetPropertyAggregatesResponse.fromJson(
      Map<String, dynamic> json) {
    return GetAssetPropertyAggregatesResponse(
      aggregatedValues: ((json['aggregatedValues'] as List?) ?? const [])
          .nonNulls
          .map((e) => AggregatedValue.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final aggregatedValues = this.aggregatedValues;
    final nextToken = this.nextToken;
    return {
      'aggregatedValues': aggregatedValues,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class GetAssetPropertyValueResponse {
  /// The current asset property value.
  final AssetPropertyValue? propertyValue;

  GetAssetPropertyValueResponse({
    this.propertyValue,
  });

  factory GetAssetPropertyValueResponse.fromJson(Map<String, dynamic> json) {
    return GetAssetPropertyValueResponse(
      propertyValue: json['propertyValue'] != null
          ? AssetPropertyValue.fromJson(
              json['propertyValue'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final propertyValue = this.propertyValue;
    return {
      if (propertyValue != null) 'propertyValue': propertyValue,
    };
  }
}

/// @nodoc
class GetAssetPropertyValueHistoryResponse {
  /// The asset property's value history.
  final List<AssetPropertyValue> assetPropertyValueHistory;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  GetAssetPropertyValueHistoryResponse({
    required this.assetPropertyValueHistory,
    this.nextToken,
  });

  factory GetAssetPropertyValueHistoryResponse.fromJson(
      Map<String, dynamic> json) {
    return GetAssetPropertyValueHistoryResponse(
      assetPropertyValueHistory: ((json['assetPropertyValueHistory']
                  as List?) ??
              const [])
          .nonNulls
          .map((e) => AssetPropertyValue.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final assetPropertyValueHistory = this.assetPropertyValueHistory;
    final nextToken = this.nextToken;
    return {
      'assetPropertyValueHistory': assetPropertyValueHistory,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// Response containing the video data.
///
/// @nodoc
class GetCaptureDataResponse {
  /// The binary video data.
  final Uint8List data;

  /// The type of the returned data.
  final VideoDataType dataType;

  /// The actual end time of the returned data.
  final TimeInNanos endTime;

  /// The actual start time of the returned data.
  final TimeInNanos startTime;

  /// The token used to retrieve the next chunk. Absent if no more data is
  /// available.
  final String? nextToken;

  GetCaptureDataResponse({
    required this.data,
    required this.dataType,
    required this.endTime,
    required this.startTime,
    this.nextToken,
  });

  factory GetCaptureDataResponse.fromJson(Map<String, dynamic> json) {
    return GetCaptureDataResponse(
      data: _s.decodeUint8List((json['data'] as String?) ?? ''),
      dataType: VideoDataType.fromString((json['dataType'] as String?) ?? ''),
      endTime: TimeInNanos.fromJson(
          (json['endTime'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      startTime: TimeInNanos.fromJson(
          (json['startTime'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final data = this.data;
    final dataType = this.dataType;
    final endTime = this.endTime;
    final startTime = this.startTime;
    final nextToken = this.nextToken;
    return {
      'data': base64Encode(data),
      'dataType': dataType.value,
      'endTime': endTime,
      'startTime': startTime,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class GetInterpolatedAssetPropertyValuesResponse {
  /// The requested interpolated values.
  final List<InterpolatedAssetPropertyValue> interpolatedAssetPropertyValues;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  GetInterpolatedAssetPropertyValuesResponse({
    required this.interpolatedAssetPropertyValues,
    this.nextToken,
  });

  factory GetInterpolatedAssetPropertyValuesResponse.fromJson(
      Map<String, dynamic> json) {
    return GetInterpolatedAssetPropertyValuesResponse(
      interpolatedAssetPropertyValues:
          ((json['interpolatedAssetPropertyValues'] as List?) ?? const [])
              .nonNulls
              .map((e) => InterpolatedAssetPropertyValue.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final interpolatedAssetPropertyValues =
        this.interpolatedAssetPropertyValues;
    final nextToken = this.nextToken;
    return {
      'interpolatedAssetPropertyValues': interpolatedAssetPropertyValues,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// Contains the response for the GetQueryResults operation.
///
/// @nodoc
class GetQueryResultsResponse {
  /// A list of column metadata for the query results. Each entry contains the
  /// column name and data type. Present when the query status is COMPLETED.
  final List<ColumnInformation>? columnInfo;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  /// The result rows. Each row is a list of string column values, positional to
  /// match the columnInfo order. Present when the query status is COMPLETED.
  final List<List<String>>? rows;

  GetQueryResultsResponse({
    this.columnInfo,
    this.nextToken,
    this.rows,
  });

  factory GetQueryResultsResponse.fromJson(Map<String, dynamic> json) {
    return GetQueryResultsResponse(
      columnInfo: (json['columnInfo'] as List?)
          ?.nonNulls
          .map((e) => ColumnInformation.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
      rows: (json['rows'] as List?)
          ?.nonNulls
          .map((e) => (e as List).nonNulls.map((e) => e as String).toList())
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final columnInfo = this.columnInfo;
    final nextToken = this.nextToken;
    final rows = this.rows;
    return {
      if (columnInfo != null) 'columnInfo': columnInfo,
      if (nextToken != null) 'nextToken': nextToken,
      if (rows != null) 'rows': rows,
    };
  }
}

/// Output of the GetSearchResults operation.
///
/// @nodoc
class GetSearchResultsResponse {
  /// A page of search results, ordered by descending relevance score.
  final List<SearchResult> searchResults;

  /// The pagination token to use in a subsequent GetSearchResults call to
  /// retrieve the next page. Absent when there are no more results.
  final String? nextToken;

  GetSearchResultsResponse({
    required this.searchResults,
    this.nextToken,
  });

  factory GetSearchResultsResponse.fromJson(Map<String, dynamic> json) {
    return GetSearchResultsResponse(
      searchResults: ((json['searchResults'] as List?) ?? const [])
          .nonNulls
          .map((e) => SearchResult.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final searchResults = this.searchResults;
    final nextToken = this.nextToken;
    return {
      'searchResults': searchResults,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class InvokeAssistantResponse {
  final ResponseStream body;

  /// The ID of the conversation, in UUID format. This ID uniquely identifies the
  /// conversation within IoT SiteWise.
  final String conversationId;

  InvokeAssistantResponse({
    required this.body,
    required this.conversationId,
  });

  Map<String, dynamic> toJson() {
    final body = this.body;
    final conversationId = this.conversationId;
    return {
      'body': body,
    };
  }
}

/// @nodoc
class ListAccessPoliciesResponse {
  /// A list that summarizes each access policy.
  final List<AccessPolicySummary> accessPolicySummaries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  ListAccessPoliciesResponse({
    required this.accessPolicySummaries,
    this.nextToken,
  });

  factory ListAccessPoliciesResponse.fromJson(Map<String, dynamic> json) {
    return ListAccessPoliciesResponse(
      accessPolicySummaries: ((json['accessPolicySummaries'] as List?) ??
              const [])
          .nonNulls
          .map((e) => AccessPolicySummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final accessPolicySummaries = this.accessPolicySummaries;
    final nextToken = this.nextToken;
    return {
      'accessPolicySummaries': accessPolicySummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListActionsResponse {
  /// A list that summarizes the actions associated with the specified asset.
  final List<ActionSummary> actionSummaries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String nextToken;

  ListActionsResponse({
    required this.actionSummaries,
    required this.nextToken,
  });

  factory ListActionsResponse.fromJson(Map<String, dynamic> json) {
    return ListActionsResponse(
      actionSummaries: ((json['actionSummaries'] as List?) ?? const [])
          .nonNulls
          .map((e) => ActionSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: (json['nextToken'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final actionSummaries = this.actionSummaries;
    final nextToken = this.nextToken;
    return {
      'actionSummaries': actionSummaries,
      'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListApplicationsResponse {
  /// List of applications
  final List<ApplicationSummary> applications;

  /// Next Page Token
  final String? nextToken;

  ListApplicationsResponse({
    required this.applications,
    this.nextToken,
  });

  factory ListApplicationsResponse.fromJson(Map<String, dynamic> json) {
    return ListApplicationsResponse(
      applications: ((json['applications'] as List?) ?? const [])
          .nonNulls
          .map((e) => ApplicationSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final applications = this.applications;
    final nextToken = this.nextToken;
    return {
      'applications': applications,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListAssetModelCompositeModelsResponse {
  /// A list that summarizes each composite model.
  final List<AssetModelCompositeModelSummary> assetModelCompositeModelSummaries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  ListAssetModelCompositeModelsResponse({
    required this.assetModelCompositeModelSummaries,
    this.nextToken,
  });

  factory ListAssetModelCompositeModelsResponse.fromJson(
      Map<String, dynamic> json) {
    return ListAssetModelCompositeModelsResponse(
      assetModelCompositeModelSummaries:
          ((json['assetModelCompositeModelSummaries'] as List?) ?? const [])
              .nonNulls
              .map((e) => AssetModelCompositeModelSummary.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final assetModelCompositeModelSummaries =
        this.assetModelCompositeModelSummaries;
    final nextToken = this.nextToken;
    return {
      'assetModelCompositeModelSummaries': assetModelCompositeModelSummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListAssetModelPropertiesResponse {
  /// A list that summarizes the properties associated with the specified asset
  /// model.
  final List<AssetModelPropertySummary> assetModelPropertySummaries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  ListAssetModelPropertiesResponse({
    required this.assetModelPropertySummaries,
    this.nextToken,
  });

  factory ListAssetModelPropertiesResponse.fromJson(Map<String, dynamic> json) {
    return ListAssetModelPropertiesResponse(
      assetModelPropertySummaries:
          ((json['assetModelPropertySummaries'] as List?) ?? const [])
              .nonNulls
              .map((e) =>
                  AssetModelPropertySummary.fromJson(e as Map<String, dynamic>))
              .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final assetModelPropertySummaries = this.assetModelPropertySummaries;
    final nextToken = this.nextToken;
    return {
      'assetModelPropertySummaries': assetModelPropertySummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListAssetModelsResponse {
  /// A list that summarizes each asset model.
  final List<AssetModelSummary> assetModelSummaries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  ListAssetModelsResponse({
    required this.assetModelSummaries,
    this.nextToken,
  });

  factory ListAssetModelsResponse.fromJson(Map<String, dynamic> json) {
    return ListAssetModelsResponse(
      assetModelSummaries: ((json['assetModelSummaries'] as List?) ?? const [])
          .nonNulls
          .map((e) => AssetModelSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final assetModelSummaries = this.assetModelSummaries;
    final nextToken = this.nextToken;
    return {
      'assetModelSummaries': assetModelSummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListAssetPropertiesResponse {
  /// A list that summarizes the properties associated with the specified asset.
  final List<AssetPropertySummary> assetPropertySummaries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  ListAssetPropertiesResponse({
    required this.assetPropertySummaries,
    this.nextToken,
  });

  factory ListAssetPropertiesResponse.fromJson(Map<String, dynamic> json) {
    return ListAssetPropertiesResponse(
      assetPropertySummaries: ((json['assetPropertySummaries'] as List?) ??
              const [])
          .nonNulls
          .map((e) => AssetPropertySummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final assetPropertySummaries = this.assetPropertySummaries;
    final nextToken = this.nextToken;
    return {
      'assetPropertySummaries': assetPropertySummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListAssetRelationshipsResponse {
  /// A list that summarizes each asset relationship.
  final List<AssetRelationshipSummary> assetRelationshipSummaries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  ListAssetRelationshipsResponse({
    required this.assetRelationshipSummaries,
    this.nextToken,
  });

  factory ListAssetRelationshipsResponse.fromJson(Map<String, dynamic> json) {
    return ListAssetRelationshipsResponse(
      assetRelationshipSummaries:
          ((json['assetRelationshipSummaries'] as List?) ?? const [])
              .nonNulls
              .map((e) =>
                  AssetRelationshipSummary.fromJson(e as Map<String, dynamic>))
              .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final assetRelationshipSummaries = this.assetRelationshipSummaries;
    final nextToken = this.nextToken;
    return {
      'assetRelationshipSummaries': assetRelationshipSummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListAssetsResponse {
  /// A list that summarizes each asset.
  final List<AssetSummary> assetSummaries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  ListAssetsResponse({
    required this.assetSummaries,
    this.nextToken,
  });

  factory ListAssetsResponse.fromJson(Map<String, dynamic> json) {
    return ListAssetsResponse(
      assetSummaries: ((json['assetSummaries'] as List?) ?? const [])
          .nonNulls
          .map((e) => AssetSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final assetSummaries = this.assetSummaries;
    final nextToken = this.nextToken;
    return {
      'assetSummaries': assetSummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListAssociatedAssetsResponse {
  /// A list that summarizes the associated assets.
  final List<AssociatedAssetsSummary> assetSummaries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  ListAssociatedAssetsResponse({
    required this.assetSummaries,
    this.nextToken,
  });

  factory ListAssociatedAssetsResponse.fromJson(Map<String, dynamic> json) {
    return ListAssociatedAssetsResponse(
      assetSummaries: ((json['assetSummaries'] as List?) ?? const [])
          .nonNulls
          .map((e) =>
              AssociatedAssetsSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final assetSummaries = this.assetSummaries;
    final nextToken = this.nextToken;
    return {
      'assetSummaries': assetSummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListBulkImportJobsResponse {
  /// One or more job summaries to list.
  final List<JobSummary> jobSummaries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  ListBulkImportJobsResponse({
    required this.jobSummaries,
    this.nextToken,
  });

  factory ListBulkImportJobsResponse.fromJson(Map<String, dynamic> json) {
    return ListBulkImportJobsResponse(
      jobSummaries: ((json['jobSummaries'] as List?) ?? const [])
          .nonNulls
          .map((e) => JobSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final jobSummaries = this.jobSummaries;
    final nextToken = this.nextToken;
    return {
      'jobSummaries': jobSummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListCompositionRelationshipsResponse {
  /// A list that summarizes each composition relationship.
  final List<CompositionRelationshipSummary> compositionRelationshipSummaries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  ListCompositionRelationshipsResponse({
    required this.compositionRelationshipSummaries,
    this.nextToken,
  });

  factory ListCompositionRelationshipsResponse.fromJson(
      Map<String, dynamic> json) {
    return ListCompositionRelationshipsResponse(
      compositionRelationshipSummaries:
          ((json['compositionRelationshipSummaries'] as List?) ?? const [])
              .nonNulls
              .map((e) => CompositionRelationshipSummary.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final compositionRelationshipSummaries =
        this.compositionRelationshipSummaries;
    final nextToken = this.nextToken;
    return {
      'compositionRelationshipSummaries': compositionRelationshipSummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListComputationModelDataBindingUsagesResponse {
  /// A list of summaries describing the data binding usages across computation
  /// models. Each summary includes the computation model IDs and the matched data
  /// binding details.
  final List<ComputationModelDataBindingUsageSummary> dataBindingUsageSummaries;

  /// The token for the next set of paginated results, or null if there are no
  /// additional results.
  final String? nextToken;

  ListComputationModelDataBindingUsagesResponse({
    required this.dataBindingUsageSummaries,
    this.nextToken,
  });

  factory ListComputationModelDataBindingUsagesResponse.fromJson(
      Map<String, dynamic> json) {
    return ListComputationModelDataBindingUsagesResponse(
      dataBindingUsageSummaries:
          ((json['dataBindingUsageSummaries'] as List?) ?? const [])
              .nonNulls
              .map((e) => ComputationModelDataBindingUsageSummary.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dataBindingUsageSummaries = this.dataBindingUsageSummaries;
    final nextToken = this.nextToken;
    return {
      'dataBindingUsageSummaries': dataBindingUsageSummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListComputationModelResolveToResourcesResponse {
  /// A list of summaries describing the distinct resources that this computation
  /// model resolves to when actions were executed.
  final List<ComputationModelResolveToResourceSummary>
      computationModelResolveToResourceSummaries;

  /// The token for the next set of paginated results, or null if there are no
  /// additional results.
  final String? nextToken;

  ListComputationModelResolveToResourcesResponse({
    required this.computationModelResolveToResourceSummaries,
    this.nextToken,
  });

  factory ListComputationModelResolveToResourcesResponse.fromJson(
      Map<String, dynamic> json) {
    return ListComputationModelResolveToResourcesResponse(
      computationModelResolveToResourceSummaries:
          ((json['computationModelResolveToResourceSummaries'] as List?) ??
                  const [])
              .nonNulls
              .map((e) => ComputationModelResolveToResourceSummary.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final computationModelResolveToResourceSummaries =
        this.computationModelResolveToResourceSummaries;
    final nextToken = this.nextToken;
    return {
      'computationModelResolveToResourceSummaries':
          computationModelResolveToResourceSummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListComputationModelsResponse {
  /// A list summarizing each computation model.
  final List<ComputationModelSummary> computationModelSummaries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  ListComputationModelsResponse({
    required this.computationModelSummaries,
    this.nextToken,
  });

  factory ListComputationModelsResponse.fromJson(Map<String, dynamic> json) {
    return ListComputationModelsResponse(
      computationModelSummaries:
          ((json['computationModelSummaries'] as List?) ?? const [])
              .nonNulls
              .map((e) =>
                  ComputationModelSummary.fromJson(e as Map<String, dynamic>))
              .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final computationModelSummaries = this.computationModelSummaries;
    final nextToken = this.nextToken;
    return {
      'computationModelSummaries': computationModelSummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListDashboardsResponse {
  /// A list that summarizes each dashboard in the project.
  final List<DashboardSummary> dashboardSummaries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  ListDashboardsResponse({
    required this.dashboardSummaries,
    this.nextToken,
  });

  factory ListDashboardsResponse.fromJson(Map<String, dynamic> json) {
    return ListDashboardsResponse(
      dashboardSummaries: ((json['dashboardSummaries'] as List?) ?? const [])
          .nonNulls
          .map((e) => DashboardSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dashboardSummaries = this.dashboardSummaries;
    final nextToken = this.nextToken;
    return {
      'dashboardSummaries': dashboardSummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListDatasetDataSegmentRelationshipsResponse {
  /// A list that summarizes each data segment relationship.
  final List<DataSegmentRelationshipSummary> dataSegmentRelationshipSummaries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  ListDatasetDataSegmentRelationshipsResponse({
    required this.dataSegmentRelationshipSummaries,
    this.nextToken,
  });

  factory ListDatasetDataSegmentRelationshipsResponse.fromJson(
      Map<String, dynamic> json) {
    return ListDatasetDataSegmentRelationshipsResponse(
      dataSegmentRelationshipSummaries:
          ((json['dataSegmentRelationshipSummaries'] as List?) ?? const [])
              .nonNulls
              .map((e) => DataSegmentRelationshipSummary.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dataSegmentRelationshipSummaries =
        this.dataSegmentRelationshipSummaries;
    final nextToken = this.nextToken;
    return {
      'dataSegmentRelationshipSummaries': dataSegmentRelationshipSummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListDatasetDataSegmentsResponse {
  /// A list that summarizes each data segment.
  final List<DataSegmentSummary> dataSegments;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  ListDatasetDataSegmentsResponse({
    required this.dataSegments,
    this.nextToken,
  });

  factory ListDatasetDataSegmentsResponse.fromJson(Map<String, dynamic> json) {
    return ListDatasetDataSegmentsResponse(
      dataSegments: ((json['dataSegments'] as List?) ?? const [])
          .nonNulls
          .map((e) => DataSegmentSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dataSegments = this.dataSegments;
    final nextToken = this.nextToken;
    return {
      'dataSegments': dataSegments,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// Response for list dataset export jobs request.
///
/// @nodoc
class ListDatasetExportJobsResponse {
  /// A list of dataset export job summaries.
  final List<ExportJobSummary> jobs;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  ListDatasetExportJobsResponse({
    required this.jobs,
    this.nextToken,
  });

  factory ListDatasetExportJobsResponse.fromJson(Map<String, dynamic> json) {
    return ListDatasetExportJobsResponse(
      jobs: ((json['jobs'] as List?) ?? const [])
          .nonNulls
          .map((e) => ExportJobSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final jobs = this.jobs;
    final nextToken = this.nextToken;
    return {
      'jobs': jobs,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListDatasetsResponse {
  /// A list that summarizes the dataset response.
  final List<DatasetSummary> datasetSummaries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  /// The name of the workspace.
  final String? workspaceName;

  ListDatasetsResponse({
    required this.datasetSummaries,
    this.nextToken,
    this.workspaceName,
  });

  factory ListDatasetsResponse.fromJson(Map<String, dynamic> json) {
    return ListDatasetsResponse(
      datasetSummaries: ((json['datasetSummaries'] as List?) ?? const [])
          .nonNulls
          .map((e) => DatasetSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
      workspaceName: json['workspaceName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final datasetSummaries = this.datasetSummaries;
    final nextToken = this.nextToken;
    final workspaceName = this.workspaceName;
    return {
      'datasetSummaries': datasetSummaries,
      if (nextToken != null) 'nextToken': nextToken,
      if (workspaceName != null) 'workspaceName': workspaceName,
    };
  }
}

/// @nodoc
class ListEnrichmentJobsResponse {
  /// Array of job summaries matching the filter criteria, ordered by creation
  /// time descending (newest first). Each summary includes key identifiers
  /// (jobId, datasetId, propertyAlias/timeSeriesId) and status information
  /// without the full job configuration. Use DescribeEnrichmentJob to retrieve
  /// complete details.
  final List<EnrichmentJobSummary> jobs;

  /// Pagination token to retrieve the next page of results. If present, more jobs
  /// exist that match the filter criteria. Include this token in a subsequent
  /// ListEnrichmentJobs request to retrieve the next page. If absent, you have
  /// retrieved all matching jobs.
  final String? nextToken;

  ListEnrichmentJobsResponse({
    required this.jobs,
    this.nextToken,
  });

  factory ListEnrichmentJobsResponse.fromJson(Map<String, dynamic> json) {
    return ListEnrichmentJobsResponse(
      jobs: ((json['jobs'] as List?) ?? const [])
          .nonNulls
          .map((e) => EnrichmentJobSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final jobs = this.jobs;
    final nextToken = this.nextToken;
    return {
      'jobs': jobs,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListExecutionsResponse {
  /// Contains the list of execution summaries of the computation models.
  final List<ExecutionSummary> executionSummaries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  ListExecutionsResponse({
    required this.executionSummaries,
    this.nextToken,
  });

  factory ListExecutionsResponse.fromJson(Map<String, dynamic> json) {
    return ListExecutionsResponse(
      executionSummaries: ((json['executionSummaries'] as List?) ?? const [])
          .nonNulls
          .map((e) => ExecutionSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final executionSummaries = this.executionSummaries;
    final nextToken = this.nextToken;
    return {
      'executionSummaries': executionSummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListGatewaysResponse {
  /// A list that summarizes each gateway.
  final List<GatewaySummary> gatewaySummaries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  ListGatewaysResponse({
    required this.gatewaySummaries,
    this.nextToken,
  });

  factory ListGatewaysResponse.fromJson(Map<String, dynamic> json) {
    return ListGatewaysResponse(
      gatewaySummaries: ((json['gatewaySummaries'] as List?) ?? const [])
          .nonNulls
          .map((e) => GatewaySummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final gatewaySummaries = this.gatewaySummaries;
    final nextToken = this.nextToken;
    return {
      'gatewaySummaries': gatewaySummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListInterfaceRelationshipsResponse {
  /// A list that summarizes each interface relationship.
  final List<InterfaceRelationshipSummary> interfaceRelationshipSummaries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  ListInterfaceRelationshipsResponse({
    required this.interfaceRelationshipSummaries,
    this.nextToken,
  });

  factory ListInterfaceRelationshipsResponse.fromJson(
      Map<String, dynamic> json) {
    return ListInterfaceRelationshipsResponse(
      interfaceRelationshipSummaries: ((json['interfaceRelationshipSummaries']
                  as List?) ??
              const [])
          .nonNulls
          .map((e) =>
              InterfaceRelationshipSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final interfaceRelationshipSummaries = this.interfaceRelationshipSummaries;
    final nextToken = this.nextToken;
    return {
      'interfaceRelationshipSummaries': interfaceRelationshipSummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// Response structure for ListPipelineExecutions operation.
///
/// @nodoc
class ListPipelineExecutionsResponse {
  /// A list that summarizes each pipeline execution.
  final List<PipelineExecutionSummary> pipelineExecutionSummaries;

  /// The token to be used for the next set of paginated results.
  final String? nextToken;

  ListPipelineExecutionsResponse({
    required this.pipelineExecutionSummaries,
    this.nextToken,
  });

  factory ListPipelineExecutionsResponse.fromJson(Map<String, dynamic> json) {
    return ListPipelineExecutionsResponse(
      pipelineExecutionSummaries:
          ((json['pipelineExecutionSummaries'] as List?) ?? const [])
              .nonNulls
              .map((e) =>
                  PipelineExecutionSummary.fromJson(e as Map<String, dynamic>))
              .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final pipelineExecutionSummaries = this.pipelineExecutionSummaries;
    final nextToken = this.nextToken;
    return {
      'pipelineExecutionSummaries': pipelineExecutionSummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// Response structure for ListPipelines operation.
///
/// @nodoc
class ListPipelinesResponse {
  /// A list that summarizes each pipeline in the workspace.
  final List<PipelineSummary> pipelineSummaries;

  /// The token to be used for the next set of paginated results.
  final String? nextToken;

  ListPipelinesResponse({
    required this.pipelineSummaries,
    this.nextToken,
  });

  factory ListPipelinesResponse.fromJson(Map<String, dynamic> json) {
    return ListPipelinesResponse(
      pipelineSummaries: ((json['pipelineSummaries'] as List?) ?? const [])
          .nonNulls
          .map((e) => PipelineSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final pipelineSummaries = this.pipelineSummaries;
    final nextToken = this.nextToken;
    return {
      'pipelineSummaries': pipelineSummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListPortalsResponse {
  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  /// A list that summarizes each portal.
  final List<PortalSummary>? portalSummaries;

  ListPortalsResponse({
    this.nextToken,
    this.portalSummaries,
  });

  factory ListPortalsResponse.fromJson(Map<String, dynamic> json) {
    return ListPortalsResponse(
      nextToken: json['nextToken'] as String?,
      portalSummaries: (json['portalSummaries'] as List?)
          ?.nonNulls
          .map((e) => PortalSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final nextToken = this.nextToken;
    final portalSummaries = this.portalSummaries;
    return {
      if (nextToken != null) 'nextToken': nextToken,
      if (portalSummaries != null) 'portalSummaries': portalSummaries,
    };
  }
}

/// @nodoc
class ListProjectAssetsResponse {
  /// A list that contains the IDs of each asset associated with the project.
  final List<String> assetIds;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  ListProjectAssetsResponse({
    required this.assetIds,
    this.nextToken,
  });

  factory ListProjectAssetsResponse.fromJson(Map<String, dynamic> json) {
    return ListProjectAssetsResponse(
      assetIds: ((json['assetIds'] as List?) ?? const [])
          .nonNulls
          .map((e) => e as String)
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final assetIds = this.assetIds;
    final nextToken = this.nextToken;
    return {
      'assetIds': assetIds,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListProjectsResponse {
  /// A list that summarizes each project in the portal.
  final List<ProjectSummary> projectSummaries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  ListProjectsResponse({
    required this.projectSummaries,
    this.nextToken,
  });

  factory ListProjectsResponse.fromJson(Map<String, dynamic> json) {
    return ListProjectsResponse(
      projectSummaries: ((json['projectSummaries'] as List?) ?? const [])
          .nonNulls
          .map((e) => ProjectSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final projectSummaries = this.projectSummaries;
    final nextToken = this.nextToken;
    return {
      'projectSummaries': projectSummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// Contains the response for the ListQueries operation.
///
/// @nodoc
class ListQueriesResponse {
  /// A list of query summaries for the workspace.
  final List<QuerySummary> queries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  ListQueriesResponse({
    required this.queries,
    this.nextToken,
  });

  factory ListQueriesResponse.fromJson(Map<String, dynamic> json) {
    return ListQueriesResponse(
      queries: ((json['queries'] as List?) ?? const [])
          .nonNulls
          .map((e) => QuerySummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final queries = this.queries;
    final nextToken = this.nextToken;
    return {
      'queries': queries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// Output of the ListSearches operation.
///
/// @nodoc
class ListSearchesResponse {
  /// A page of search summaries, most recently started first.
  final List<SearchSummary> searchSummaries;

  /// The pagination token to use in a subsequent ListSearches call to retrieve
  /// the next page. Absent when there are no more searches.
  final String? nextToken;

  ListSearchesResponse({
    required this.searchSummaries,
    this.nextToken,
  });

  factory ListSearchesResponse.fromJson(Map<String, dynamic> json) {
    return ListSearchesResponse(
      searchSummaries: ((json['searchSummaries'] as List?) ?? const [])
          .nonNulls
          .map((e) => SearchSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final searchSummaries = this.searchSummaries;
    final nextToken = this.nextToken;
    return {
      'searchSummaries': searchSummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListTagsForResourceResponse {
  /// The list of key-value pairs that contain metadata for the resource. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html">Tagging
  /// your IoT SiteWise resources</a> in the <i>IoT SiteWise User Guide</i>.
  final Map<String, String>? tags;

  ListTagsForResourceResponse({
    this.tags,
  });

  factory ListTagsForResourceResponse.fromJson(Map<String, dynamic> json) {
    return ListTagsForResourceResponse(
      tags: (json['tags'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final tags = this.tags;
    return {
      if (tags != null) 'tags': tags,
    };
  }
}

/// Response structure for ListTasks operation.
///
/// @nodoc
class ListTasksResponse {
  /// A list that summarizes each task in the workspace.
  final List<TaskSummary> taskSummaries;

  /// The token to be used for the next set of paginated results.
  final String? nextToken;

  ListTasksResponse({
    required this.taskSummaries,
    this.nextToken,
  });

  factory ListTasksResponse.fromJson(Map<String, dynamic> json) {
    return ListTasksResponse(
      taskSummaries: ((json['taskSummaries'] as List?) ?? const [])
          .nonNulls
          .map((e) => TaskSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final taskSummaries = this.taskSummaries;
    final nextToken = this.nextToken;
    return {
      'taskSummaries': taskSummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class ListTimeSeriesResponse {
  /// One or more time series summaries to list.
  final List<TimeSeriesSummary> timeSeriesSummaries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  /// The name of the workspace.
  final String? workspaceName;

  ListTimeSeriesResponse({
    required this.timeSeriesSummaries,
    this.nextToken,
    this.workspaceName,
  });

  factory ListTimeSeriesResponse.fromJson(Map<String, dynamic> json) {
    return ListTimeSeriesResponse(
      timeSeriesSummaries: ((json['TimeSeriesSummaries'] as List?) ?? const [])
          .nonNulls
          .map((e) => TimeSeriesSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
      workspaceName: json['workspaceName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final timeSeriesSummaries = this.timeSeriesSummaries;
    final nextToken = this.nextToken;
    final workspaceName = this.workspaceName;
    return {
      'TimeSeriesSummaries': timeSeriesSummaries,
      if (nextToken != null) 'nextToken': nextToken,
      if (workspaceName != null) 'workspaceName': workspaceName,
    };
  }
}

/// @nodoc
class ListWorkspacesResponse {
  /// A list that summarizes each workspace.
  final List<WorkspaceSummary> workspaceSummaries;

  /// The token for the next set of results, or null if there are no additional
  /// results.
  final String? nextToken;

  ListWorkspacesResponse({
    required this.workspaceSummaries,
    this.nextToken,
  });

  factory ListWorkspacesResponse.fromJson(Map<String, dynamic> json) {
    return ListWorkspacesResponse(
      workspaceSummaries: ((json['workspaceSummaries'] as List?) ?? const [])
          .nonNulls
          .map((e) => WorkspaceSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextToken: json['nextToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final workspaceSummaries = this.workspaceSummaries;
    final nextToken = this.nextToken;
    return {
      'workspaceSummaries': workspaceSummaries,
      if (nextToken != null) 'nextToken': nextToken,
    };
  }
}

/// @nodoc
class PutAssetModelInterfaceRelationshipResponse {
  /// The ARN of the asset model, which has the following format.
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:asset-model/${AssetModelId}</code>
  final String assetModelArn;

  /// The ID of the asset model.
  final String assetModelId;
  final AssetModelStatus assetModelStatus;

  /// The ID of the interface asset model.
  final String interfaceAssetModelId;

  PutAssetModelInterfaceRelationshipResponse({
    required this.assetModelArn,
    required this.assetModelId,
    required this.assetModelStatus,
    required this.interfaceAssetModelId,
  });

  factory PutAssetModelInterfaceRelationshipResponse.fromJson(
      Map<String, dynamic> json) {
    return PutAssetModelInterfaceRelationshipResponse(
      assetModelArn: (json['assetModelArn'] as String?) ?? '',
      assetModelId: (json['assetModelId'] as String?) ?? '',
      assetModelStatus: AssetModelStatus.fromJson(
          (json['assetModelStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      interfaceAssetModelId: (json['interfaceAssetModelId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final assetModelArn = this.assetModelArn;
    final assetModelId = this.assetModelId;
    final assetModelStatus = this.assetModelStatus;
    final interfaceAssetModelId = this.interfaceAssetModelId;
    return {
      'assetModelArn': assetModelArn,
      'assetModelId': assetModelId,
      'assetModelStatus': assetModelStatus,
      'interfaceAssetModelId': interfaceAssetModelId,
    };
  }
}

/// @nodoc
class PutDefaultEncryptionConfigurationResponse {
  /// The status of the account configuration. This contains the
  /// <code>ConfigurationState</code>. If there is an error, it also contains the
  /// <code>ErrorDetails</code>.
  final ConfigurationStatus configurationStatus;

  /// The type of encryption used for the encryption configuration.
  final EncryptionType encryptionType;

  /// The Key ARN of the KMS key used for KMS encryption if you use
  /// <code>KMS_BASED_ENCRYPTION</code>.
  final String? kmsKeyArn;

  PutDefaultEncryptionConfigurationResponse({
    required this.configurationStatus,
    required this.encryptionType,
    this.kmsKeyArn,
  });

  factory PutDefaultEncryptionConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return PutDefaultEncryptionConfigurationResponse(
      configurationStatus: ConfigurationStatus.fromJson(
          (json['configurationStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      encryptionType:
          EncryptionType.fromString((json['encryptionType'] as String?) ?? ''),
      kmsKeyArn: json['kmsKeyArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final configurationStatus = this.configurationStatus;
    final encryptionType = this.encryptionType;
    final kmsKeyArn = this.kmsKeyArn;
    return {
      'configurationStatus': configurationStatus,
      'encryptionType': encryptionType.value,
      if (kmsKeyArn != null) 'kmsKeyArn': kmsKeyArn,
    };
  }
}

/// @nodoc
class PutLoggingOptionsResponse {
  PutLoggingOptionsResponse();

  factory PutLoggingOptionsResponse.fromJson(Map<String, dynamic> _) {
    return PutLoggingOptionsResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class PutStorageConfigurationResponse {
  final ConfigurationStatus configurationStatus;

  /// The storage tier that you specified for your data. The
  /// <code>storageType</code> parameter can be one of the following values:
  ///
  /// <ul>
  /// <li>
  /// <code>SITEWISE_DEFAULT_STORAGE</code> – IoT SiteWise saves your data into
  /// the hot tier. The hot tier is a service-managed database.
  /// </li>
  /// <li>
  /// <code>MULTI_LAYER_STORAGE</code> – IoT SiteWise saves your data in both the
  /// cold tier and the hot tier. The cold tier is a customer-managed Amazon S3
  /// bucket.
  /// </li>
  /// </ul>
  final StorageType storageType;

  /// Describes the configuration for ingesting NULL and NaN data. By default the
  /// feature is allowed. The feature is disallowed if the value is
  /// <code>true</code>.
  final bool? disallowIngestNullNaN;

  /// Contains the storage configuration for time series (data streams) that
  /// aren't associated with asset properties. The
  /// <code>disassociatedDataStorage</code> can be one of the following values:
  ///
  /// <ul>
  /// <li>
  /// <code>ENABLED</code> – IoT SiteWise accepts time series that aren't
  /// associated with asset properties.
  /// <important>
  /// After the <code>disassociatedDataStorage</code> is enabled, you can't
  /// disable it.
  /// </important> </li>
  /// <li>
  /// <code>DISABLED</code> – IoT SiteWise doesn't accept time series (data
  /// streams) that aren't associated with asset properties.
  /// </li>
  /// </ul>
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/data-streams.html">Data
  /// streams</a> in the <i>IoT SiteWise User Guide</i>.
  final DisassociatedDataStorageState? disassociatedDataStorage;

  /// Contains information about the storage destination.
  final MultiLayerStorage? multiLayerStorage;
  final RetentionPeriod? retentionPeriod;

  /// A service managed storage tier optimized for analytical queries. It stores
  /// periodically uploaded, buffered and historical data ingested with the
  /// CreaeBulkImportJob API.
  final WarmTierState? warmTier;

  /// Set this period to specify how long your data is stored in the warm tier
  /// before it is deleted. You can set this only if cold tier is enabled.
  final WarmTierRetentionPeriod? warmTierRetentionPeriod;

  PutStorageConfigurationResponse({
    required this.configurationStatus,
    required this.storageType,
    this.disallowIngestNullNaN,
    this.disassociatedDataStorage,
    this.multiLayerStorage,
    this.retentionPeriod,
    this.warmTier,
    this.warmTierRetentionPeriod,
  });

  factory PutStorageConfigurationResponse.fromJson(Map<String, dynamic> json) {
    return PutStorageConfigurationResponse(
      configurationStatus: ConfigurationStatus.fromJson(
          (json['configurationStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      storageType:
          StorageType.fromString((json['storageType'] as String?) ?? ''),
      disallowIngestNullNaN: json['disallowIngestNullNaN'] as bool?,
      disassociatedDataStorage: (json['disassociatedDataStorage'] as String?)
          ?.let(DisassociatedDataStorageState.fromString),
      multiLayerStorage: json['multiLayerStorage'] != null
          ? MultiLayerStorage.fromJson(
              json['multiLayerStorage'] as Map<String, dynamic>)
          : null,
      retentionPeriod: json['retentionPeriod'] != null
          ? RetentionPeriod.fromJson(
              json['retentionPeriod'] as Map<String, dynamic>)
          : null,
      warmTier: (json['warmTier'] as String?)?.let(WarmTierState.fromString),
      warmTierRetentionPeriod: json['warmTierRetentionPeriod'] != null
          ? WarmTierRetentionPeriod.fromJson(
              json['warmTierRetentionPeriod'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final configurationStatus = this.configurationStatus;
    final storageType = this.storageType;
    final disallowIngestNullNaN = this.disallowIngestNullNaN;
    final disassociatedDataStorage = this.disassociatedDataStorage;
    final multiLayerStorage = this.multiLayerStorage;
    final retentionPeriod = this.retentionPeriod;
    final warmTier = this.warmTier;
    final warmTierRetentionPeriod = this.warmTierRetentionPeriod;
    return {
      'configurationStatus': configurationStatus,
      'storageType': storageType.value,
      if (disallowIngestNullNaN != null)
        'disallowIngestNullNaN': disallowIngestNullNaN,
      if (disassociatedDataStorage != null)
        'disassociatedDataStorage': disassociatedDataStorage.value,
      if (multiLayerStorage != null) 'multiLayerStorage': multiLayerStorage,
      if (retentionPeriod != null) 'retentionPeriod': retentionPeriod,
      if (warmTier != null) 'warmTier': warmTier.value,
      if (warmTierRetentionPeriod != null)
        'warmTierRetentionPeriod': warmTierRetentionPeriod,
    };
  }
}

/// Response structure for StartPipelineExecution operation.
///
/// @nodoc
class StartPipelineExecutionResponse {
  /// The unique identifier of the created pipeline execution.
  final String pipelineExecutionId;

  StartPipelineExecutionResponse({
    required this.pipelineExecutionId,
  });

  factory StartPipelineExecutionResponse.fromJson(Map<String, dynamic> json) {
    return StartPipelineExecutionResponse(
      pipelineExecutionId: (json['pipelineExecutionId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final pipelineExecutionId = this.pipelineExecutionId;
    return {
      'pipelineExecutionId': pipelineExecutionId,
    };
  }
}

/// Contains the response for the StartQuery operation.
///
/// @nodoc
class StartQueryResponse {
  /// The unique identifier for the query execution.
  final String queryId;

  /// The initial query status. The value is always SUBMITTED upon creation.
  final QueryStatus status;

  StartQueryResponse({
    required this.queryId,
    required this.status,
  });

  factory StartQueryResponse.fromJson(Map<String, dynamic> json) {
    return StartQueryResponse(
      queryId: (json['queryId'] as String?) ?? '',
      status: QueryStatus.fromString((json['status'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final queryId = this.queryId;
    final status = this.status;
    return {
      'queryId': queryId,
      'status': status.value,
    };
  }
}

/// Output of the StartSearch operation.
///
/// @nodoc
class StartSearchResponse {
  /// The unique identifier assigned to the newly started search.
  final String searchId;

  /// The initial status of the search. A newly started search is
  /// <code>QUEUED</code>.
  final SearchStatus status;

  /// The name of the workspace the search runs against.
  final String workspaceName;

  /// The group identifier associated with the search, if one was supplied on the
  /// request.
  final String? groupId;

  StartSearchResponse({
    required this.searchId,
    required this.status,
    required this.workspaceName,
    this.groupId,
  });

  factory StartSearchResponse.fromJson(Map<String, dynamic> json) {
    return StartSearchResponse(
      searchId: (json['searchId'] as String?) ?? '',
      status: SearchStatus.fromString((json['status'] as String?) ?? ''),
      workspaceName: (json['workspaceName'] as String?) ?? '',
      groupId: json['groupId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final searchId = this.searchId;
    final status = this.status;
    final workspaceName = this.workspaceName;
    final groupId = this.groupId;
    return {
      'searchId': searchId,
      'status': status.value,
      'workspaceName': workspaceName,
      if (groupId != null) 'groupId': groupId,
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
class UpdateAccessPolicyResponse {
  UpdateAccessPolicyResponse();

  factory UpdateAccessPolicyResponse.fromJson(Map<String, dynamic> _) {
    return UpdateAccessPolicyResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UpdateAssetResponse {
  /// The status of the asset, which contains a state (<code>UPDATING</code> after
  /// successfully calling this operation) and any error message.
  final AssetStatus assetStatus;

  /// The ID of the asset.
  final String? assetId;

  UpdateAssetResponse({
    required this.assetStatus,
    this.assetId,
  });

  factory UpdateAssetResponse.fromJson(Map<String, dynamic> json) {
    return UpdateAssetResponse(
      assetStatus: AssetStatus.fromJson(
          (json['assetStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      assetId: json['assetId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final assetStatus = this.assetStatus;
    final assetId = this.assetId;
    return {
      'assetStatus': assetStatus,
      if (assetId != null) 'assetId': assetId,
    };
  }
}

/// @nodoc
class UpdateAssetModelResponse {
  /// The status of the asset model, which contains a state (<code>UPDATING</code>
  /// after successfully calling this operation) and any error message.
  final AssetModelStatus assetModelStatus;

  /// The ID of the asset model.
  final String? assetModelId;

  UpdateAssetModelResponse({
    required this.assetModelStatus,
    this.assetModelId,
  });

  factory UpdateAssetModelResponse.fromJson(Map<String, dynamic> json) {
    return UpdateAssetModelResponse(
      assetModelStatus: AssetModelStatus.fromJson(
          (json['assetModelStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      assetModelId: json['assetModelId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final assetModelStatus = this.assetModelStatus;
    final assetModelId = this.assetModelId;
    return {
      'assetModelStatus': assetModelStatus,
      if (assetModelId != null) 'assetModelId': assetModelId,
    };
  }
}

/// @nodoc
class UpdateAssetModelCompositeModelResponse {
  /// The path to the composite model listing the parent composite models.
  final List<AssetModelCompositeModelPathSegment> assetModelCompositeModelPath;
  final AssetModelStatus assetModelStatus;

  /// The ID of the asset model.
  final String? assetModelId;

  UpdateAssetModelCompositeModelResponse({
    required this.assetModelCompositeModelPath,
    required this.assetModelStatus,
    this.assetModelId,
  });

  factory UpdateAssetModelCompositeModelResponse.fromJson(
      Map<String, dynamic> json) {
    return UpdateAssetModelCompositeModelResponse(
      assetModelCompositeModelPath:
          ((json['assetModelCompositeModelPath'] as List?) ?? const [])
              .nonNulls
              .map((e) => AssetModelCompositeModelPathSegment.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
      assetModelStatus: AssetModelStatus.fromJson(
          (json['assetModelStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      assetModelId: json['assetModelId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final assetModelCompositeModelPath = this.assetModelCompositeModelPath;
    final assetModelStatus = this.assetModelStatus;
    final assetModelId = this.assetModelId;
    return {
      'assetModelCompositeModelPath': assetModelCompositeModelPath,
      'assetModelStatus': assetModelStatus,
      if (assetModelId != null) 'assetModelId': assetModelId,
    };
  }
}

/// @nodoc
class UpdateComputationModelResponse {
  /// The status of the computation model. It contains a state (UPDATING after
  /// successfully calling this operation) and an error message if any.
  final ComputationModelStatus computationModelStatus;

  UpdateComputationModelResponse({
    required this.computationModelStatus,
  });

  factory UpdateComputationModelResponse.fromJson(Map<String, dynamic> json) {
    return UpdateComputationModelResponse(
      computationModelStatus: ComputationModelStatus.fromJson(
          (json['computationModelStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final computationModelStatus = this.computationModelStatus;
    return {
      'computationModelStatus': computationModelStatus,
    };
  }
}

/// @nodoc
class UpdateDashboardResponse {
  UpdateDashboardResponse();

  factory UpdateDashboardResponse.fromJson(Map<String, dynamic> _) {
    return UpdateDashboardResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class UpdateDatasetResponse {
  /// The <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html">ARN</a>
  /// of the dataset. The format is
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:dataset/${DatasetId}</code>.
  final String? datasetArn;

  /// The ID of the dataset.
  final String? datasetId;

  /// The status of the dataset. This contains the state and any error messages.
  /// State is <code>UPDATING</code> after a successfull call to this API, and any
  /// associated error message. The state is <code>ACTIVE</code> when ready to
  /// use.
  final DatasetStatus? datasetStatus;

  UpdateDatasetResponse({
    this.datasetArn,
    this.datasetId,
    this.datasetStatus,
  });

  factory UpdateDatasetResponse.fromJson(Map<String, dynamic> json) {
    return UpdateDatasetResponse(
      datasetArn: json['datasetArn'] as String?,
      datasetId: json['datasetId'] as String?,
      datasetStatus: json['datasetStatus'] != null
          ? DatasetStatus.fromJson(
              json['datasetStatus'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final datasetArn = this.datasetArn;
    final datasetId = this.datasetId;
    final datasetStatus = this.datasetStatus;
    return {
      if (datasetArn != null) 'datasetArn': datasetArn,
      if (datasetId != null) 'datasetId': datasetId,
      if (datasetStatus != null) 'datasetStatus': datasetStatus,
    };
  }
}

/// @nodoc
class UpdateGatewayCapabilityConfigurationResponse {
  /// The namespace of the gateway capability.
  final String capabilityNamespace;

  /// The synchronization status of the gateway capability configuration. The sync
  /// status can be one of the following:
  ///
  /// <ul>
  /// <li>
  /// <code>IN_SYNC</code> - The gateway is running with the latest configuration.
  /// </li>
  /// <li>
  /// <code>OUT_OF_SYNC</code> - The gateway hasn't received the latest
  /// configuration.
  /// </li>
  /// <li>
  /// <code>SYNC_FAILED</code> - The gateway rejected the latest configuration.
  /// </li>
  /// <li>
  /// <code>UNKNOWN</code> - The gateway hasn't reported its sync status.
  /// </li>
  /// <li>
  /// <code>NOT_APPLICABLE</code> - The gateway doesn't support this capability.
  /// This is most common when integrating partner data sources, because the data
  /// integration is handled externally by the partner.
  /// </li>
  /// </ul>
  /// After you update a capability configuration, its sync status is
  /// <code>OUT_OF_SYNC</code> until the gateway receives and applies or rejects
  /// the updated configuration.
  final CapabilitySyncStatus capabilitySyncStatus;

  UpdateGatewayCapabilityConfigurationResponse({
    required this.capabilityNamespace,
    required this.capabilitySyncStatus,
  });

  factory UpdateGatewayCapabilityConfigurationResponse.fromJson(
      Map<String, dynamic> json) {
    return UpdateGatewayCapabilityConfigurationResponse(
      capabilityNamespace: (json['capabilityNamespace'] as String?) ?? '',
      capabilitySyncStatus: CapabilitySyncStatus.fromString(
          (json['capabilitySyncStatus'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final capabilityNamespace = this.capabilityNamespace;
    final capabilitySyncStatus = this.capabilitySyncStatus;
    return {
      'capabilityNamespace': capabilityNamespace,
      'capabilitySyncStatus': capabilitySyncStatus.value,
    };
  }
}

/// Response structure for UpdatePipeline operation.
///
/// @nodoc
class UpdatePipelineResponse {
  /// The current lifecycle status of the pipeline.
  final ResourceStatus status;

  /// The new version of the pipeline created by this update.
  final String version;

  UpdatePipelineResponse({
    required this.status,
    required this.version,
  });

  factory UpdatePipelineResponse.fromJson(Map<String, dynamic> json) {
    return UpdatePipelineResponse(
      status: ResourceStatus.fromJson(
          (json['status'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      version: (json['version'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    final version = this.version;
    return {
      'status': status,
      'version': version,
    };
  }
}

/// @nodoc
class UpdatePortalResponse {
  /// The status of the portal, which contains a state (<code>UPDATING</code>
  /// after successfully calling this operation) and any error message.
  final PortalStatus portalStatus;

  UpdatePortalResponse({
    required this.portalStatus,
  });

  factory UpdatePortalResponse.fromJson(Map<String, dynamic> json) {
    return UpdatePortalResponse(
      portalStatus: PortalStatus.fromJson(
          (json['portalStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final portalStatus = this.portalStatus;
    return {
      'portalStatus': portalStatus,
    };
  }
}

/// @nodoc
class UpdateProjectResponse {
  UpdateProjectResponse();

  factory UpdateProjectResponse.fromJson(Map<String, dynamic> _) {
    return UpdateProjectResponse();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// Response structure for UpdateTask operation.
///
/// @nodoc
class UpdateTaskResponse {
  /// The current lifecycle status of the task.
  final ResourceStatus status;

  /// The new version of the task created by this update.
  final String version;

  UpdateTaskResponse({
    required this.status,
    required this.version,
  });

  factory UpdateTaskResponse.fromJson(Map<String, dynamic> json) {
    return UpdateTaskResponse(
      status: ResourceStatus.fromJson(
          (json['status'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      version: (json['version'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    final version = this.version;
    return {
      'status': status,
      'version': version,
    };
  }
}

/// @nodoc
class UpdateWorkspaceResponse {
  /// The status of the workspace after the update, which is <code>UPDATING</code>
  /// when the operation returns.
  final WorkspaceStatus workspaceStatus;

  UpdateWorkspaceResponse({
    required this.workspaceStatus,
  });

  factory UpdateWorkspaceResponse.fromJson(Map<String, dynamic> json) {
    return UpdateWorkspaceResponse(
      workspaceStatus: WorkspaceStatus.fromJson(
          (json['workspaceStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final workspaceStatus = this.workspaceStatus;
    return {
      'workspaceStatus': workspaceStatus,
    };
  }
}

/// Contains information about the current status of a workspace.
///
/// @nodoc
class WorkspaceStatus {
  /// The current state of the workspace.
  final WorkspaceState state;

  /// Contains associated error information, if any.
  final WorkspaceErrorDetails? error;

  WorkspaceStatus({
    required this.state,
    this.error,
  });

  factory WorkspaceStatus.fromJson(Map<String, dynamic> json) {
    return WorkspaceStatus(
      state: WorkspaceState.fromString((json['state'] as String?) ?? ''),
      error: json['error'] != null
          ? WorkspaceErrorDetails.fromJson(
              json['error'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final state = this.state;
    final error = this.error;
    return {
      'state': state.value,
      if (error != null) 'error': error,
    };
  }
}

/// The current state of a workspace. The state changes as the workspace is
/// created, updated, or deleted.
///
/// @nodoc
class WorkspaceState {
  static const creating = WorkspaceState._('CREATING');
  static const active = WorkspaceState._('ACTIVE');
  static const updating = WorkspaceState._('UPDATING');
  static const deleting = WorkspaceState._('DELETING');
  static const failed = WorkspaceState._('FAILED');

  final String value;

  const WorkspaceState._(this.value);

  static const values = [creating, active, updating, deleting, failed];

  static WorkspaceState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => WorkspaceState._(value));

  @override
  bool operator ==(other) => other is WorkspaceState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains the details of an error associated with a workspace.
///
/// @nodoc
class WorkspaceErrorDetails {
  /// The error code.
  final ErrorCode code;

  /// The error message.
  final String message;

  WorkspaceErrorDetails({
    required this.code,
    required this.message,
  });

  factory WorkspaceErrorDetails.fromJson(Map<String, dynamic> json) {
    return WorkspaceErrorDetails(
      code: ErrorCode.fromString((json['code'] as String?) ?? ''),
      message: (json['message'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final code = this.code;
    final message = this.message;
    return {
      'code': code.value,
      'message': message,
    };
  }
}

/// @nodoc
class ErrorCode {
  static const validationError = ErrorCode._('VALIDATION_ERROR');
  static const internalFailure = ErrorCode._('INTERNAL_FAILURE');

  final String value;

  const ErrorCode._(this.value);

  static const values = [validationError, internalFailure];

  static ErrorCode fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ErrorCode._(value));

  @override
  bool operator ==(other) => other is ErrorCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains the encryption configuration for a workspace.
///
/// @nodoc
class WorkspaceEncryptionConfiguration {
  /// The encryption scheme for the workspace.
  /// <code>SITEWISE_DEFAULT_ENCRYPTION</code> encrypts data with the IoT SiteWise
  /// default key. <code>KMS_BASED_ENCRYPTION</code> encrypts data with the
  /// customer managed KMS key identified by <code>kmsKeyId</code>.
  final EncryptionType encryptionType;

  /// The customer managed KMS key used when <code>encryptionType</code> is
  /// <code>KMS_BASED_ENCRYPTION</code>. Accepts a key ID, key ARN, or key alias.
  /// Required for <code>KMS_BASED_ENCRYPTION</code>; must be omitted for
  /// <code>SITEWISE_DEFAULT_ENCRYPTION</code>. After a workspace's customer
  /// managed key configuration becomes active, the key can't be changed.
  final String? kmsKeyId;

  WorkspaceEncryptionConfiguration({
    required this.encryptionType,
    this.kmsKeyId,
  });

  Map<String, dynamic> toJson() {
    final encryptionType = this.encryptionType;
    final kmsKeyId = this.kmsKeyId;
    return {
      'encryptionType': encryptionType.value,
      if (kmsKeyId != null) 'kmsKeyId': kmsKeyId,
    };
  }
}

/// @nodoc
class EncryptionType {
  static const sitewiseDefaultEncryption =
      EncryptionType._('SITEWISE_DEFAULT_ENCRYPTION');
  static const kmsBasedEncryption = EncryptionType._('KMS_BASED_ENCRYPTION');

  final String value;

  const EncryptionType._(this.value);

  static const values = [sitewiseDefaultEncryption, kmsBasedEncryption];

  static EncryptionType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => EncryptionType._(value));

  @override
  bool operator ==(other) => other is EncryptionType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the current status of a resource.
///
/// @nodoc
class ResourceStatus {
  /// Contains associated error information, if any.
  final ResourceError? error;

  /// The current status of the resource.
  final ResourceState? state;

  ResourceStatus({
    this.error,
    this.state,
  });

  factory ResourceStatus.fromJson(Map<String, dynamic> json) {
    return ResourceStatus(
      error: json['error'] != null
          ? ResourceError.fromJson(json['error'] as Map<String, dynamic>)
          : null,
      state: (json['state'] as String?)?.let(ResourceState.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final error = this.error;
    final state = this.state;
    return {
      if (error != null) 'error': error,
      if (state != null) 'state': state.value,
    };
  }
}

/// Contains the details of a resource error.
///
/// @nodoc
class ResourceError {
  /// The error code.
  final ResourceErrorCode? code;

  /// The error message.
  final String? message;

  ResourceError({
    this.code,
    this.message,
  });

  factory ResourceError.fromJson(Map<String, dynamic> json) {
    return ResourceError(
      code: (json['code'] as String?)?.let(ResourceErrorCode.fromString),
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final code = this.code;
    final message = this.message;
    return {
      if (code != null) 'code': code.value,
      if (message != null) 'message': message,
    };
  }
}

/// The lifecycle state of a resource.
///
/// @nodoc
class ResourceState {
  static const creating = ResourceState._('CREATING');
  static const active = ResourceState._('ACTIVE');
  static const updating = ResourceState._('UPDATING');
  static const deleting = ResourceState._('DELETING');
  static const failed = ResourceState._('FAILED');

  final String value;

  const ResourceState._(this.value);

  static const values = [creating, active, updating, deleting, failed];

  static ResourceState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ResourceState._(value));

  @override
  bool operator ==(other) => other is ResourceState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The error code.
///
/// @nodoc
class ResourceErrorCode {
  static const validationError = ResourceErrorCode._('VALIDATION_ERROR');
  static const internalFailure = ResourceErrorCode._('INTERNAL_FAILURE');

  final String value;

  const ResourceErrorCode._(this.value);

  static const values = [validationError, internalFailure];

  static ResourceErrorCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ResourceErrorCode._(value));

  @override
  bool operator ==(other) => other is ResourceErrorCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The task execution configuration. Specify a <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_ContainerTaskConfiguration.html">containerTaskConfiguration</a>
/// for a custom container workload.
///
/// @nodoc
class TaskConfiguration {
  /// Configuration for running a custom container image on managed compute.
  final ContainerTaskConfiguration? containerTaskConfiguration;

  TaskConfiguration({
    this.containerTaskConfiguration,
  });

  factory TaskConfiguration.fromJson(Map<String, dynamic> json) {
    return TaskConfiguration(
      containerTaskConfiguration: json['containerTaskConfiguration'] != null
          ? ContainerTaskConfiguration.fromJson(
              json['containerTaskConfiguration'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final containerTaskConfiguration = this.containerTaskConfiguration;
    return {
      if (containerTaskConfiguration != null)
        'containerTaskConfiguration': containerTaskConfiguration,
    };
  }
}

/// Configuration for a container task, including the container image, IAM role,
/// and compute settings.
///
/// @nodoc
class ContainerTaskConfiguration {
  /// The Amazon ECR image URI for the task container.
  final String ecrUri;

  /// The processing type for compute resources.
  final ProcessingType processingType;

  /// The processing unit allocation that determines the vCPU, memory, and GPU
  /// resources.
  final ProcessingUnit processingUnit;

  /// The ARN of the IAM role that grants the containerized workload permissions
  /// to access AWS resources.
  final String taskExecutionRole;

  /// The command to execute in the container.
  final List<String>? command;

  /// Environment variables passed to the container at runtime.
  final Map<String, String>? environmentVariables;

  /// The timeout in seconds for task execution. Default: 3600 (1 hour).
  final int? timeoutSeconds;

  ContainerTaskConfiguration({
    required this.ecrUri,
    required this.processingType,
    required this.processingUnit,
    required this.taskExecutionRole,
    this.command,
    this.environmentVariables,
    this.timeoutSeconds,
  });

  factory ContainerTaskConfiguration.fromJson(Map<String, dynamic> json) {
    return ContainerTaskConfiguration(
      ecrUri: (json['ecrUri'] as String?) ?? '',
      processingType:
          ProcessingType.fromString((json['processingType'] as String?) ?? ''),
      processingUnit:
          ProcessingUnit.fromString((json['processingUnit'] as String?) ?? ''),
      taskExecutionRole: (json['taskExecutionRole'] as String?) ?? '',
      command:
          (json['command'] as List?)?.nonNulls.map((e) => e as String).toList(),
      environmentVariables:
          (json['environmentVariables'] as Map<String, dynamic>?)
              ?.map((k, e) => MapEntry(k, e as String)),
      timeoutSeconds: json['timeoutSeconds'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final ecrUri = this.ecrUri;
    final processingType = this.processingType;
    final processingUnit = this.processingUnit;
    final taskExecutionRole = this.taskExecutionRole;
    final command = this.command;
    final environmentVariables = this.environmentVariables;
    final timeoutSeconds = this.timeoutSeconds;
    return {
      'ecrUri': ecrUri,
      'processingType': processingType.value,
      'processingUnit': processingUnit.value,
      'taskExecutionRole': taskExecutionRole,
      if (command != null) 'command': command,
      if (environmentVariables != null)
        'environmentVariables': environmentVariables,
      if (timeoutSeconds != null) 'timeoutSeconds': timeoutSeconds,
    };
  }
}

/// The processing type for compute resources. Determines whether the task runs
/// on standard CPU or GPU-accelerated hardware.
///
/// @nodoc
class ProcessingType {
  static const genericComputeProcessing =
      ProcessingType._('GENERIC_COMPUTE_PROCESSING');
  static const hardwareAcceleratedProcessing =
      ProcessingType._('HARDWARE_ACCELERATED_PROCESSING');

  final String value;

  const ProcessingType._(this.value);

  static const values = [
    genericComputeProcessing,
    hardwareAcceleratedProcessing
  ];

  static ProcessingType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ProcessingType._(value));

  @override
  bool operator ==(other) => other is ProcessingType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The processing unit allocation that determines the vCPU, memory, and GPU
/// resources assigned to a task. Available units depend on the processing type.
///
/// @nodoc
class ProcessingUnit {
  static const units_2 = ProcessingUnit._('UNITS_2');
  static const units_4 = ProcessingUnit._('UNITS_4');
  static const units_8 = ProcessingUnit._('UNITS_8');
  static const units_12 = ProcessingUnit._('UNITS_12');
  static const units_16 = ProcessingUnit._('UNITS_16');
  static const units_24 = ProcessingUnit._('UNITS_24');
  static const units_32 = ProcessingUnit._('UNITS_32');
  static const units_36 = ProcessingUnit._('UNITS_36');
  static const units_48 = ProcessingUnit._('UNITS_48');
  static const units_60 = ProcessingUnit._('UNITS_60');
  static const units_64 = ProcessingUnit._('UNITS_64');
  static const units_72 = ProcessingUnit._('UNITS_72');
  static const units_84 = ProcessingUnit._('UNITS_84');
  static const units_96 = ProcessingUnit._('UNITS_96');

  final String value;

  const ProcessingUnit._(this.value);

  static const values = [
    units_2,
    units_4,
    units_8,
    units_12,
    units_16,
    units_24,
    units_32,
    units_36,
    units_48,
    units_60,
    units_64,
    units_72,
    units_84,
    units_96
  ];

  static ProcessingUnit fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ProcessingUnit._(value));

  @override
  bool operator ==(other) => other is ProcessingUnit && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the current status of a portal.
///
/// @nodoc
class PortalStatus {
  /// The current state of the portal.
  final PortalState state;

  /// Contains associated error information, if any.
  final MonitorErrorDetails? error;

  PortalStatus({
    required this.state,
    this.error,
  });

  factory PortalStatus.fromJson(Map<String, dynamic> json) {
    return PortalStatus(
      state: PortalState.fromString((json['state'] as String?) ?? ''),
      error: json['error'] != null
          ? MonitorErrorDetails.fromJson(json['error'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final state = this.state;
    final error = this.error;
    return {
      'state': state.value,
      if (error != null) 'error': error,
    };
  }
}

/// @nodoc
class PortalState {
  static const creating = PortalState._('CREATING');
  static const pending = PortalState._('PENDING');
  static const updating = PortalState._('UPDATING');
  static const deleting = PortalState._('DELETING');
  static const active = PortalState._('ACTIVE');
  static const failed = PortalState._('FAILED');

  final String value;

  const PortalState._(this.value);

  static const values = [creating, pending, updating, deleting, active, failed];

  static PortalState fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => PortalState._(value));

  @override
  bool operator ==(other) => other is PortalState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains IoT SiteWise Monitor error details.
///
/// @nodoc
class MonitorErrorDetails {
  /// The error code.
  final MonitorErrorCode? code;

  /// The error message.
  final String? message;

  MonitorErrorDetails({
    this.code,
    this.message,
  });

  factory MonitorErrorDetails.fromJson(Map<String, dynamic> json) {
    return MonitorErrorDetails(
      code: (json['code'] as String?)?.let(MonitorErrorCode.fromString),
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final code = this.code;
    final message = this.message;
    return {
      if (code != null) 'code': code.value,
      if (message != null) 'message': message,
    };
  }
}

/// @nodoc
class MonitorErrorCode {
  static const internalFailure = MonitorErrorCode._('INTERNAL_FAILURE');
  static const validationError = MonitorErrorCode._('VALIDATION_ERROR');
  static const limitExceeded = MonitorErrorCode._('LIMIT_EXCEEDED');

  final String value;

  const MonitorErrorCode._(this.value);

  static const values = [internalFailure, validationError, limitExceeded];

  static MonitorErrorCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => MonitorErrorCode._(value));

  @override
  bool operator ==(other) => other is MonitorErrorCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains an image that is one of the following:
///
/// <ul>
/// <li>
/// An image file. Choose this option to upload a new image.
/// </li>
/// <li>
/// The ID of an existing image. Choose this option to keep an existing image.
/// </li>
/// </ul>
///
/// @nodoc
class Image {
  final ImageFile? file;

  /// The ID of an existing image. Specify this parameter to keep an existing
  /// image.
  final String? id;

  Image({
    this.file,
    this.id,
  });

  Map<String, dynamic> toJson() {
    final file = this.file;
    final id = this.id;
    return {
      if (file != null) 'file': file,
      if (id != null) 'id': id,
    };
  }
}

/// Contains the configuration information of an alarm created in an IoT
/// SiteWise Monitor portal. You can use the alarm to monitor an asset property
/// and get notified when the asset property value is outside a specified range.
/// For more information, see <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/appguide/monitor-alarms.html">Monitoring
/// with alarms</a> in the <i>IoT SiteWise Application Guide</i>.
///
/// @nodoc
class Alarms {
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the IAM role that allows the alarm to perform actions and access Amazon
  /// Web Services resources and services, such as IoT Events.
  final String alarmRoleArn;

  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the Lambda function that manages alarm notifications. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iotevents/latest/developerguide/lambda-support.html">Managing
  /// alarm notifications</a> in the <i>IoT Events Developer Guide</i>.
  final String? notificationLambdaArn;

  Alarms({
    required this.alarmRoleArn,
    this.notificationLambdaArn,
  });

  factory Alarms.fromJson(Map<String, dynamic> json) {
    return Alarms(
      alarmRoleArn: (json['alarmRoleArn'] as String?) ?? '',
      notificationLambdaArn: json['notificationLambdaArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final alarmRoleArn = this.alarmRoleArn;
    final notificationLambdaArn = this.notificationLambdaArn;
    return {
      'alarmRoleArn': alarmRoleArn,
      if (notificationLambdaArn != null)
        'notificationLambdaArn': notificationLambdaArn,
    };
  }
}

/// @nodoc
class PortalType {
  static const sitewisePortalV1 = PortalType._('SITEWISE_PORTAL_V1');
  static const sitewisePortalV2 = PortalType._('SITEWISE_PORTAL_V2');

  final String value;

  const PortalType._(this.value);

  static const values = [sitewisePortalV1, sitewisePortalV2];

  static PortalType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => PortalType._(value));

  @override
  bool operator ==(other) => other is PortalType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The configuration entry associated with the specific portal type. The
/// <code>portalTypeConfiguration</code> is a map of the
/// <code>portalTypeKey</code> to the <code>PortalTypeEntry</code>.
///
/// @nodoc
class PortalTypeEntry {
  /// The array of tools associated with the specified portal type. The possible
  /// values are <code>ASSISTANT</code> and <code>DASHBOARD</code>.
  final List<String>? portalTools;

  PortalTypeEntry({
    this.portalTools,
  });

  factory PortalTypeEntry.fromJson(Map<String, dynamic> json) {
    return PortalTypeEntry(
      portalTools: (json['portalTools'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final portalTools = this.portalTools;
    return {
      if (portalTools != null) 'portalTools': portalTools,
    };
  }
}

/// Contains an image file.
///
/// @nodoc
class ImageFile {
  /// The image file contents, represented as a base64-encoded string. The file
  /// size must be less than 1 MB.
  final Uint8List data;

  /// The file type of the image.
  final ImageFileType type;

  ImageFile({
    required this.data,
    required this.type,
  });

  Map<String, dynamic> toJson() {
    final data = this.data;
    final type = this.type;
    return {
      'data': base64Encode(data),
      'type': type.value,
    };
  }
}

/// @nodoc
class ImageFileType {
  static const png = ImageFileType._('PNG');

  final String value;

  const ImageFileType._(this.value);

  static const values = [png];

  static ImageFileType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ImageFileType._(value));

  @override
  bool operator ==(other) => other is ImageFileType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A single compute node in a pipeline DAG. Each compute node references a task
/// and can declare dependencies on other nodes.
///
/// @nodoc
class ComputeNode {
  /// The unique name for this compute node within the pipeline.
  final String computeNodeName;

  /// The name of the task to execute for this compute node.
  final String taskName;

  /// A list of compute node names that must complete successfully before this
  /// node can start.
  final List<String>? dependsOn;

  /// Environment variables specific to this compute node. These override
  /// pipeline-level environment variables with the same key.
  final Map<String, String>? environmentVariables;

  ComputeNode({
    required this.computeNodeName,
    required this.taskName,
    this.dependsOn,
    this.environmentVariables,
  });

  factory ComputeNode.fromJson(Map<String, dynamic> json) {
    return ComputeNode(
      computeNodeName: (json['computeNodeName'] as String?) ?? '',
      taskName: (json['taskName'] as String?) ?? '',
      dependsOn: (json['dependsOn'] as List?)
          ?.nonNulls
          .map((e) => e as String)
          .toList(),
      environmentVariables:
          (json['environmentVariables'] as Map<String, dynamic>?)
              ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final computeNodeName = this.computeNodeName;
    final taskName = this.taskName;
    final dependsOn = this.dependsOn;
    final environmentVariables = this.environmentVariables;
    return {
      'computeNodeName': computeNodeName,
      'taskName': taskName,
      if (dependsOn != null) 'dependsOn': dependsOn,
      if (environmentVariables != null)
        'environmentVariables': environmentVariables,
    };
  }
}

/// @nodoc
class CapabilitySyncStatus {
  static const inSync = CapabilitySyncStatus._('IN_SYNC');
  static const outOfSync = CapabilitySyncStatus._('OUT_OF_SYNC');
  static const syncFailed = CapabilitySyncStatus._('SYNC_FAILED');
  static const unknown = CapabilitySyncStatus._('UNKNOWN');
  static const notApplicable = CapabilitySyncStatus._('NOT_APPLICABLE');

  final String value;

  const CapabilitySyncStatus._(this.value);

  static const values = [inSync, outOfSync, syncFailed, unknown, notApplicable];

  static CapabilitySyncStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => CapabilitySyncStatus._(value));

  @override
  bool operator ==(other) =>
      other is CapabilitySyncStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The status of the dataset. This contains the state and any error messages.
/// The state is <code>ACTIVE</code> when ready to use.
///
/// @nodoc
class DatasetStatus {
  /// The current status of the dataset.
  final DatasetState state;
  final ErrorDetails? error;

  DatasetStatus({
    required this.state,
    this.error,
  });

  factory DatasetStatus.fromJson(Map<String, dynamic> json) {
    return DatasetStatus(
      state: DatasetState.fromString((json['state'] as String?) ?? ''),
      error: json['error'] != null
          ? ErrorDetails.fromJson(json['error'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final state = this.state;
    final error = this.error;
    return {
      'state': state.value,
      if (error != null) 'error': error,
    };
  }
}

/// @nodoc
class DatasetState {
  static const creating = DatasetState._('CREATING');
  static const active = DatasetState._('ACTIVE');
  static const updating = DatasetState._('UPDATING');
  static const deleting = DatasetState._('DELETING');
  static const failed = DatasetState._('FAILED');

  final String value;

  const DatasetState._(this.value);

  static const values = [creating, active, updating, deleting, failed];

  static DatasetState fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => DatasetState._(value));

  @override
  bool operator ==(other) => other is DatasetState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains the details of an IoT SiteWise error.
///
/// @nodoc
class ErrorDetails {
  /// The error code.
  final ErrorCode code;

  /// The error message.
  final String message;

  /// A list of detailed errors.
  final List<DetailedError>? details;

  ErrorDetails({
    required this.code,
    required this.message,
    this.details,
  });

  factory ErrorDetails.fromJson(Map<String, dynamic> json) {
    return ErrorDetails(
      code: ErrorCode.fromString((json['code'] as String?) ?? ''),
      message: (json['message'] as String?) ?? '',
      details: (json['details'] as List?)
          ?.nonNulls
          .map((e) => DetailedError.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final code = this.code;
    final message = this.message;
    final details = this.details;
    return {
      'code': code.value,
      'message': message,
      if (details != null) 'details': details,
    };
  }
}

/// Contains detailed error information.
///
/// @nodoc
class DetailedError {
  /// The error code.
  final DetailedErrorCode code;

  /// The error message.
  final String message;

  DetailedError({
    required this.code,
    required this.message,
  });

  factory DetailedError.fromJson(Map<String, dynamic> json) {
    return DetailedError(
      code: DetailedErrorCode.fromString((json['code'] as String?) ?? ''),
      message: (json['message'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final code = this.code;
    final message = this.message;
    return {
      'code': code.value,
      'message': message,
    };
  }
}

/// @nodoc
class DetailedErrorCode {
  static const incompatibleComputeLocation =
      DetailedErrorCode._('INCOMPATIBLE_COMPUTE_LOCATION');
  static const incompatibleForwardingConfiguration =
      DetailedErrorCode._('INCOMPATIBLE_FORWARDING_CONFIGURATION');

  final String value;

  const DetailedErrorCode._(this.value);

  static const values = [
    incompatibleComputeLocation,
    incompatibleForwardingConfiguration
  ];

  static DetailedErrorCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DetailedErrorCode._(value));

  @override
  bool operator ==(other) => other is DetailedErrorCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains the configuration for a dataset.
///
/// @nodoc
class DatasetConfig {
  /// The session configuration for a session-type dataset.
  final SessionConfig? session;

  DatasetConfig({
    this.session,
  });

  factory DatasetConfig.fromJson(Map<String, dynamic> json) {
    return DatasetConfig(
      session: json['session'] != null
          ? SessionConfig.fromJson(json['session'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final session = this.session;
    return {
      if (session != null) 'session': session,
    };
  }
}

/// The data source for the dataset.
///
/// @nodoc
class DatasetSource {
  /// The format of the dataset source associated with the dataset.
  final DatasetSourceFormat sourceFormat;

  /// The type of data source for the dataset.
  final DatasetSourceType sourceType;

  /// The details of the dataset source associated with the dataset.
  final SourceDetail? sourceDetail;

  DatasetSource({
    required this.sourceFormat,
    required this.sourceType,
    this.sourceDetail,
  });

  factory DatasetSource.fromJson(Map<String, dynamic> json) {
    return DatasetSource(
      sourceFormat: DatasetSourceFormat.fromString(
          (json['sourceFormat'] as String?) ?? ''),
      sourceType:
          DatasetSourceType.fromString((json['sourceType'] as String?) ?? ''),
      sourceDetail: json['sourceDetail'] != null
          ? SourceDetail.fromJson(json['sourceDetail'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final sourceFormat = this.sourceFormat;
    final sourceType = this.sourceType;
    final sourceDetail = this.sourceDetail;
    return {
      'sourceFormat': sourceFormat.value,
      'sourceType': sourceType.value,
      if (sourceDetail != null) 'sourceDetail': sourceDetail,
    };
  }
}

/// @nodoc
class DatasetSourceType {
  static const kendra = DatasetSourceType._('KENDRA');
  static const sitewise = DatasetSourceType._('SITEWISE');

  final String value;

  const DatasetSourceType._(this.value);

  static const values = [kendra, sitewise];

  static DatasetSourceType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DatasetSourceType._(value));

  @override
  bool operator ==(other) => other is DatasetSourceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class DatasetSourceFormat {
  static const knowledgeBase = DatasetSourceFormat._('KNOWLEDGE_BASE');
  static const timeseries = DatasetSourceFormat._('TIMESERIES');

  final String value;

  const DatasetSourceFormat._(this.value);

  static const values = [knowledgeBase, timeseries];

  static DatasetSourceFormat fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DatasetSourceFormat._(value));

  @override
  bool operator ==(other) =>
      other is DatasetSourceFormat && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The details of the dataset source associated with the dataset.
///
/// @nodoc
class SourceDetail {
  /// Contains details about the Kendra dataset source.
  final KendraSourceDetail? kendra;

  SourceDetail({
    this.kendra,
  });

  factory SourceDetail.fromJson(Map<String, dynamic> json) {
    return SourceDetail(
      kendra: json['kendra'] != null
          ? KendraSourceDetail.fromJson(json['kendra'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final kendra = this.kendra;
    return {
      if (kendra != null) 'kendra': kendra,
    };
  }
}

/// The source details for the Kendra dataset source.
///
/// @nodoc
class KendraSourceDetail {
  /// The <code>knowledgeBaseArn</code> details for the Kendra dataset source.
  final String knowledgeBaseArn;

  /// The <code>roleARN</code> details for the Kendra dataset source.
  final String roleArn;

  KendraSourceDetail({
    required this.knowledgeBaseArn,
    required this.roleArn,
  });

  factory KendraSourceDetail.fromJson(Map<String, dynamic> json) {
    return KendraSourceDetail(
      knowledgeBaseArn: (json['knowledgeBaseArn'] as String?) ?? '',
      roleArn: (json['roleArn'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final knowledgeBaseArn = this.knowledgeBaseArn;
    final roleArn = this.roleArn;
    return {
      'knowledgeBaseArn': knowledgeBaseArn,
      'roleArn': roleArn,
    };
  }
}

/// Contains the session configuration for a session-type dataset.
///
/// @nodoc
class SessionConfig {
  /// The nanosecond-precision end time of the session.
  final TimeInNanos sessionEndTimestamp;

  /// The nanosecond-precision start time of the session.
  final TimeInNanos sessionStartTimestamp;

  SessionConfig({
    required this.sessionEndTimestamp,
    required this.sessionStartTimestamp,
  });

  factory SessionConfig.fromJson(Map<String, dynamic> json) {
    return SessionConfig(
      sessionEndTimestamp: TimeInNanos.fromJson(
          (json['sessionEndTimestamp'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      sessionStartTimestamp: TimeInNanos.fromJson(
          (json['sessionStartTimestamp'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final sessionEndTimestamp = this.sessionEndTimestamp;
    final sessionStartTimestamp = this.sessionStartTimestamp;
    return {
      'sessionEndTimestamp': sessionEndTimestamp,
      'sessionStartTimestamp': sessionStartTimestamp,
    };
  }
}

/// Contains a timestamp with optional nanosecond granularity.
///
/// @nodoc
class TimeInNanos {
  /// The timestamp date, in seconds, in the Unix epoch format. Fractional
  /// nanosecond data is provided by <code>offsetInNanos</code>.
  final int timeInSeconds;

  /// The nanosecond offset from <code>timeInSeconds</code>.
  final int? offsetInNanos;

  TimeInNanos({
    required this.timeInSeconds,
    this.offsetInNanos,
  });

  factory TimeInNanos.fromJson(Map<String, dynamic> json) {
    return TimeInNanos(
      timeInSeconds: (json['timeInSeconds'] as int?) ?? 0,
      offsetInNanos: json['offsetInNanos'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final timeInSeconds = this.timeInSeconds;
    final offsetInNanos = this.offsetInNanos;
    return {
      'timeInSeconds': timeInSeconds,
      if (offsetInNanos != null) 'offsetInNanos': offsetInNanos,
    };
  }
}

/// Contains current status information for a computation model.
///
/// @nodoc
class ComputationModelStatus {
  /// The current state of the computation model.
  final ComputationModelState state;
  final ErrorDetails? error;

  ComputationModelStatus({
    required this.state,
    this.error,
  });

  factory ComputationModelStatus.fromJson(Map<String, dynamic> json) {
    return ComputationModelStatus(
      state: ComputationModelState.fromString((json['state'] as String?) ?? ''),
      error: json['error'] != null
          ? ErrorDetails.fromJson(json['error'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final state = this.state;
    final error = this.error;
    return {
      'state': state.value,
      if (error != null) 'error': error,
    };
  }
}

/// @nodoc
class ComputationModelState {
  static const creating = ComputationModelState._('CREATING');
  static const active = ComputationModelState._('ACTIVE');
  static const updating = ComputationModelState._('UPDATING');
  static const deleting = ComputationModelState._('DELETING');
  static const failed = ComputationModelState._('FAILED');

  final String value;

  const ComputationModelState._(this.value);

  static const values = [creating, active, updating, deleting, failed];

  static ComputationModelState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ComputationModelState._(value));

  @override
  bool operator ==(other) =>
      other is ComputationModelState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The configuration for the computation model.
///
/// @nodoc
class ComputationModelConfiguration {
  /// The configuration for the anomaly detection type of computation model.
  final ComputationModelAnomalyDetectionConfiguration? anomalyDetection;

  ComputationModelConfiguration({
    this.anomalyDetection,
  });

  factory ComputationModelConfiguration.fromJson(Map<String, dynamic> json) {
    return ComputationModelConfiguration(
      anomalyDetection: json['anomalyDetection'] != null
          ? ComputationModelAnomalyDetectionConfiguration.fromJson(
              json['anomalyDetection'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final anomalyDetection = this.anomalyDetection;
    return {
      if (anomalyDetection != null) 'anomalyDetection': anomalyDetection,
    };
  }
}

/// Contains computation model data binding value information, which can be one
/// of <code>assetModelProperty</code>, <code>list</code>.
///
/// @nodoc
class ComputationModelDataBindingValue {
  /// Specifies an asset model property data binding value.
  final AssetModelPropertyBindingValue? assetModelProperty;

  /// The asset property value used for computation model data binding.
  final AssetPropertyBindingValue? assetProperty;

  /// Specifies a list of data binding value.
  final List<ComputationModelDataBindingValue>? list;

  ComputationModelDataBindingValue({
    this.assetModelProperty,
    this.assetProperty,
    this.list,
  });

  factory ComputationModelDataBindingValue.fromJson(Map<String, dynamic> json) {
    return ComputationModelDataBindingValue(
      assetModelProperty: json['assetModelProperty'] != null
          ? AssetModelPropertyBindingValue.fromJson(
              json['assetModelProperty'] as Map<String, dynamic>)
          : null,
      assetProperty: json['assetProperty'] != null
          ? AssetPropertyBindingValue.fromJson(
              json['assetProperty'] as Map<String, dynamic>)
          : null,
      list: (json['list'] as List?)
          ?.nonNulls
          .map((e) => ComputationModelDataBindingValue.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final assetModelProperty = this.assetModelProperty;
    final assetProperty = this.assetProperty;
    final list = this.list;
    return {
      if (assetModelProperty != null) 'assetModelProperty': assetModelProperty,
      if (assetProperty != null) 'assetProperty': assetProperty,
      if (list != null) 'list': list,
    };
  }
}

/// Contains information about an <code>assetModelProperty</code> binding value.
///
/// @nodoc
class AssetModelPropertyBindingValue {
  /// The ID of the asset model, in UUID format.
  final String assetModelId;

  /// The ID of the asset model property used in data binding value.
  final String propertyId;

  AssetModelPropertyBindingValue({
    required this.assetModelId,
    required this.propertyId,
  });

  factory AssetModelPropertyBindingValue.fromJson(Map<String, dynamic> json) {
    return AssetModelPropertyBindingValue(
      assetModelId: (json['assetModelId'] as String?) ?? '',
      propertyId: (json['propertyId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final assetModelId = this.assetModelId;
    final propertyId = this.propertyId;
    return {
      'assetModelId': assetModelId,
      'propertyId': propertyId,
    };
  }
}

/// Represents a data binding value referencing a specific asset property. It's
/// used to bind computation model variables to actual asset property values for
/// processing.
///
/// @nodoc
class AssetPropertyBindingValue {
  /// The ID of the asset containing the property. This identifies the specific
  /// asset instance's property value used in the computation model.
  final String assetId;

  /// The ID of the property within the asset. This identifies the specific
  /// property's value used in the computation model.
  final String propertyId;

  AssetPropertyBindingValue({
    required this.assetId,
    required this.propertyId,
  });

  factory AssetPropertyBindingValue.fromJson(Map<String, dynamic> json) {
    return AssetPropertyBindingValue(
      assetId: (json['assetId'] as String?) ?? '',
      propertyId: (json['propertyId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final assetId = this.assetId;
    final propertyId = this.propertyId;
    return {
      'assetId': assetId,
      'propertyId': propertyId,
    };
  }
}

/// Contains the configuration of the type of anomaly detection computation
/// model.
///
/// @nodoc
class ComputationModelAnomalyDetectionConfiguration {
  /// Define the variable name associated with input properties, with the
  /// following format <code>${VariableName}</code>.
  final String inputProperties;

  /// Define the variable name associated with the result property, and the
  /// following format <code>${VariableName}</code>.
  final String resultProperty;

  ComputationModelAnomalyDetectionConfiguration({
    required this.inputProperties,
    required this.resultProperty,
  });

  factory ComputationModelAnomalyDetectionConfiguration.fromJson(
      Map<String, dynamic> json) {
    return ComputationModelAnomalyDetectionConfiguration(
      inputProperties: (json['inputProperties'] as String?) ?? '',
      resultProperty: (json['resultProperty'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final inputProperties = this.inputProperties;
    final resultProperty = this.resultProperty;
    return {
      'inputProperties': inputProperties,
      'resultProperty': resultProperty,
    };
  }
}

/// @nodoc
class PropertyNotificationState {
  static const enabled = PropertyNotificationState._('ENABLED');
  static const disabled = PropertyNotificationState._('DISABLED');

  final String value;

  const PropertyNotificationState._(this.value);

  static const values = [enabled, disabled];

  static PropertyNotificationState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PropertyNotificationState._(value));

  @override
  bool operator ==(other) =>
      other is PropertyNotificationState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains current status information for an asset model. For more
/// information, see <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-and-model-states.html">Asset
/// and model states</a> in the <i>IoT SiteWise User Guide</i>.
///
/// @nodoc
class AssetModelStatus {
  /// The current state of the asset model.
  final AssetModelState state;

  /// Contains associated error information, if any.
  final ErrorDetails? error;

  AssetModelStatus({
    required this.state,
    this.error,
  });

  factory AssetModelStatus.fromJson(Map<String, dynamic> json) {
    return AssetModelStatus(
      state: AssetModelState.fromString((json['state'] as String?) ?? ''),
      error: json['error'] != null
          ? ErrorDetails.fromJson(json['error'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final state = this.state;
    final error = this.error;
    return {
      'state': state.value,
      if (error != null) 'error': error,
    };
  }
}

/// @nodoc
class AssetModelState {
  static const creating = AssetModelState._('CREATING');
  static const active = AssetModelState._('ACTIVE');
  static const updating = AssetModelState._('UPDATING');
  static const propagating = AssetModelState._('PROPAGATING');
  static const deleting = AssetModelState._('DELETING');
  static const failed = AssetModelState._('FAILED');

  final String value;

  const AssetModelState._(this.value);

  static const values = [
    creating,
    active,
    updating,
    propagating,
    deleting,
    failed
  ];

  static AssetModelState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AssetModelState._(value));

  @override
  bool operator ==(other) => other is AssetModelState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Represents one level between a composite model and the root of the asset
/// model.
///
/// @nodoc
class AssetModelCompositeModelPathSegment {
  /// The ID of the path segment.
  final String? id;

  /// The name of the path segment.
  final String? name;

  AssetModelCompositeModelPathSegment({
    this.id,
    this.name,
  });

  factory AssetModelCompositeModelPathSegment.fromJson(
      Map<String, dynamic> json) {
    return AssetModelCompositeModelPathSegment(
      id: json['id'] as String?,
      name: json['name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    final name = this.name;
    return {
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    };
  }
}

/// @nodoc
class AssetModelVersionType {
  static const latest = AssetModelVersionType._('LATEST');
  static const active = AssetModelVersionType._('ACTIVE');

  final String value;

  const AssetModelVersionType._(this.value);

  static const values = [latest, active];

  static AssetModelVersionType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AssetModelVersionType._(value));

  @override
  bool operator ==(other) =>
      other is AssetModelVersionType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about an asset model property.
///
/// @nodoc
class AssetModelProperty {
  /// The data type of the asset model property.
  ///
  /// The <code>VIDEO</code>, <code>ANNOTATION</code>, and <code>JSON</code> data
  /// types aren't supported for asset model properties. These types are used only
  /// by time series that store data for datasets in a workspace.
  ///
  /// If you specify <code>STRUCT</code>, you must also specify
  /// <code>dataTypeSpec</code> to identify the type of the structure for this
  /// property.
  final PropertyDataType dataType;

  /// The name of the asset model property.
  final String name;

  /// The property type (see <code>PropertyType</code>).
  final PropertyType type;

  /// The data type of the structure for this property. This parameter exists on
  /// properties that have the <code>STRUCT</code> data type.
  final String? dataTypeSpec;

  /// The external ID (if any) provided in the <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_CreateAssetModel.html">CreateAssetModel</a>
  /// or <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetModel.html">UpdateAssetModel</a>
  /// operation. You can assign an external ID by specifying this value as part of
  /// a call to <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetModel.html">UpdateAssetModel</a>.
  /// However, you can't change the external ID if one is already assigned. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  final String? externalId;

  /// The ID of the asset model property.
  ///
  /// <ul>
  /// <li>
  /// If you are callling <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetModel.html">UpdateAssetModel</a>
  /// to create a <i>new</i> property: You can specify its ID here, if desired.
  /// IoT SiteWise automatically generates a unique ID for you, so this parameter
  /// is never required. However, if you prefer to supply your own ID instead, you
  /// can specify it here in UUID format. If you specify your own ID, it must be
  /// globally unique.
  /// </li>
  /// <li>
  /// If you are calling UpdateAssetModel to modify an <i>existing</i> property:
  /// This can be either the actual ID in UUID format, or else
  /// <code>externalId:</code> followed by the external ID, if it has one. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  /// </li>
  /// </ul>
  final String? id;

  /// The structured path to the property from the root of the asset model.
  final List<AssetModelPropertyPathSegment>? path;

  /// The unit of the asset model property, such as <code>Newtons</code> or
  /// <code>RPM</code>.
  final String? unit;

  AssetModelProperty({
    required this.dataType,
    required this.name,
    required this.type,
    this.dataTypeSpec,
    this.externalId,
    this.id,
    this.path,
    this.unit,
  });

  factory AssetModelProperty.fromJson(Map<String, dynamic> json) {
    return AssetModelProperty(
      dataType:
          PropertyDataType.fromString((json['dataType'] as String?) ?? ''),
      name: (json['name'] as String?) ?? '',
      type: PropertyType.fromJson(
          (json['type'] as Map<String, dynamic>?) ?? const <String, dynamic>{}),
      dataTypeSpec: json['dataTypeSpec'] as String?,
      externalId: json['externalId'] as String?,
      id: json['id'] as String?,
      path: (json['path'] as List?)
          ?.nonNulls
          .map((e) =>
              AssetModelPropertyPathSegment.fromJson(e as Map<String, dynamic>))
          .toList(),
      unit: json['unit'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dataType = this.dataType;
    final name = this.name;
    final type = this.type;
    final dataTypeSpec = this.dataTypeSpec;
    final externalId = this.externalId;
    final id = this.id;
    final path = this.path;
    final unit = this.unit;
    return {
      'dataType': dataType.value,
      'name': name,
      'type': type,
      if (dataTypeSpec != null) 'dataTypeSpec': dataTypeSpec,
      if (externalId != null) 'externalId': externalId,
      if (id != null) 'id': id,
      if (path != null) 'path': path,
      if (unit != null) 'unit': unit,
    };
  }
}

/// @nodoc
class PropertyDataType {
  static const string = PropertyDataType._('STRING');
  static const integer = PropertyDataType._('INTEGER');
  static const $double = PropertyDataType._('DOUBLE');
  static const boolean = PropertyDataType._('BOOLEAN');
  static const struct = PropertyDataType._('STRUCT');
  static const video = PropertyDataType._('VIDEO');
  static const annotation = PropertyDataType._('ANNOTATION');
  static const json = PropertyDataType._('JSON');

  final String value;

  const PropertyDataType._(this.value);

  static const values = [
    string,
    integer,
    $double,
    boolean,
    struct,
    video,
    annotation,
    json
  ];

  static PropertyDataType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PropertyDataType._(value));

  @override
  bool operator ==(other) => other is PropertyDataType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains a property type, which can be one of <code>attribute</code>,
/// <code>measurement</code>, <code>metric</code>, or <code>transform</code>.
///
/// @nodoc
class PropertyType {
  /// Specifies an asset attribute property. An attribute generally contains
  /// static information, such as the serial number of an <a
  /// href="https://en.wikipedia.org/wiki/Internet_of_things#Industrial_applications">IIoT</a>
  /// wind turbine.
  final Attribute? attribute;

  /// Specifies an asset measurement property. A measurement represents a device's
  /// raw sensor data stream, such as timestamped temperature values or
  /// timestamped power values.
  final Measurement? measurement;

  /// Specifies an asset metric property. A metric contains a mathematical
  /// expression that uses aggregate functions to process all input data points
  /// over a time interval and output a single data point, such as to calculate
  /// the average hourly temperature.
  final Metric? metric;

  /// Specifies an asset transform property. A transform contains a mathematical
  /// expression that maps a property's data points from one form to another, such
  /// as a unit conversion from Celsius to Fahrenheit.
  final Transform? transform;

  PropertyType({
    this.attribute,
    this.measurement,
    this.metric,
    this.transform,
  });

  factory PropertyType.fromJson(Map<String, dynamic> json) {
    return PropertyType(
      attribute: json['attribute'] != null
          ? Attribute.fromJson(json['attribute'] as Map<String, dynamic>)
          : null,
      measurement: json['measurement'] != null
          ? Measurement.fromJson(json['measurement'] as Map<String, dynamic>)
          : null,
      metric: json['metric'] != null
          ? Metric.fromJson(json['metric'] as Map<String, dynamic>)
          : null,
      transform: json['transform'] != null
          ? Transform.fromJson(json['transform'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final attribute = this.attribute;
    final measurement = this.measurement;
    final metric = this.metric;
    final transform = this.transform;
    return {
      if (attribute != null) 'attribute': attribute,
      if (measurement != null) 'measurement': measurement,
      if (metric != null) 'metric': metric,
      if (transform != null) 'transform': transform,
    };
  }
}

/// Represents one level between a property and the root of the asset model.
///
/// @nodoc
class AssetModelPropertyPathSegment {
  /// The ID of the path segment.
  final String? id;

  /// The name of the path segment.
  final String? name;

  AssetModelPropertyPathSegment({
    this.id,
    this.name,
  });

  factory AssetModelPropertyPathSegment.fromJson(Map<String, dynamic> json) {
    return AssetModelPropertyPathSegment(
      id: json['id'] as String?,
      name: json['name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    final name = this.name;
    return {
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    };
  }
}

/// Contains an asset attribute property. For more information, see <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-properties.html#attributes">Attributes</a>
/// in the <i>IoT SiteWise User Guide</i>.
///
/// @nodoc
class Attribute {
  /// The default value of the asset model property attribute. All assets that you
  /// create from the asset model contain this attribute value. You can update an
  /// attribute's value after you create an asset. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/update-attribute-values.html">Updating
  /// attribute values</a> in the <i>IoT SiteWise User Guide</i>.
  final String? defaultValue;

  Attribute({
    this.defaultValue,
  });

  factory Attribute.fromJson(Map<String, dynamic> json) {
    return Attribute(
      defaultValue: json['defaultValue'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final defaultValue = this.defaultValue;
    return {
      if (defaultValue != null) 'defaultValue': defaultValue,
    };
  }
}

/// Contains an asset measurement property. For more information, see <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-properties.html#measurements">Measurements</a>
/// in the <i>IoT SiteWise User Guide</i>.
///
/// @nodoc
class Measurement {
  /// The processing configuration for the given measurement property. You can
  /// configure measurements to be kept at the edge or forwarded to the Amazon Web
  /// Services Cloud. By default, measurements are forwarded to the cloud.
  final MeasurementProcessingConfig? processingConfig;

  Measurement({
    this.processingConfig,
  });

  factory Measurement.fromJson(Map<String, dynamic> json) {
    return Measurement(
      processingConfig: json['processingConfig'] != null
          ? MeasurementProcessingConfig.fromJson(
              json['processingConfig'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final processingConfig = this.processingConfig;
    return {
      if (processingConfig != null) 'processingConfig': processingConfig,
    };
  }
}

/// Contains an asset transform property. A transform is a one-to-one mapping of
/// a property's data points from one form to another. For example, you can use
/// a transform to convert a Celsius data stream to Fahrenheit by applying the
/// transformation expression to each data point of the Celsius stream. A
/// transform can only have a data type of <code>DOUBLE</code> and consume
/// properties with data types of <code>INTEGER</code> or <code>DOUBLE</code>.
///
/// For more information, see <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-properties.html#transforms">Transforms</a>
/// in the <i>IoT SiteWise User Guide</i>.
///
/// @nodoc
class Transform {
  /// The mathematical expression that defines the transformation function. You
  /// can specify up to 10 variables per expression. You can specify up to 10
  /// functions per expression.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/quotas.html">Quotas</a>
  /// in the <i>IoT SiteWise User Guide</i>.
  final String expression;

  /// The list of variables used in the expression.
  final List<ExpressionVariable> variables;

  /// The processing configuration for the given transform property. You can
  /// configure transforms to be kept at the edge or forwarded to the Amazon Web
  /// Services Cloud. You can also configure transforms to be computed at the edge
  /// or in the cloud.
  final TransformProcessingConfig? processingConfig;

  Transform({
    required this.expression,
    required this.variables,
    this.processingConfig,
  });

  factory Transform.fromJson(Map<String, dynamic> json) {
    return Transform(
      expression: (json['expression'] as String?) ?? '',
      variables: ((json['variables'] as List?) ?? const [])
          .nonNulls
          .map((e) => ExpressionVariable.fromJson(e as Map<String, dynamic>))
          .toList(),
      processingConfig: json['processingConfig'] != null
          ? TransformProcessingConfig.fromJson(
              json['processingConfig'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final expression = this.expression;
    final variables = this.variables;
    final processingConfig = this.processingConfig;
    return {
      'expression': expression,
      'variables': variables,
      if (processingConfig != null) 'processingConfig': processingConfig,
    };
  }
}

/// Contains an asset metric property. With metrics, you can calculate aggregate
/// functions, such as an average, maximum, or minimum, as specified through an
/// expression. A metric maps several values to a single value (such as a sum).
///
/// The maximum number of dependent/cascading variables used in any one metric
/// calculation is 10. Therefore, a <i>root</i> metric can have up to 10
/// cascading metrics in its computational dependency tree. Additionally, a
/// metric can only have a data type of <code>DOUBLE</code> and consume
/// properties with data types of <code>INTEGER</code> or <code>DOUBLE</code>.
///
/// For more information, see <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-properties.html#metrics">Metrics</a>
/// in the <i>IoT SiteWise User Guide</i>.
///
/// @nodoc
class Metric {
  /// The window (time interval) over which IoT SiteWise computes the metric's
  /// aggregation expression. IoT SiteWise computes one data point per
  /// <code>window</code>.
  final MetricWindow window;

  /// The mathematical expression that defines the metric aggregation function.
  /// You can specify up to 10 variables per expression. You can specify up to 10
  /// functions per expression.
  ///
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/quotas.html">Quotas</a>
  /// in the <i>IoT SiteWise User Guide</i>.
  final String? expression;

  /// The processing configuration for the given metric property. You can
  /// configure metrics to be computed at the edge or in the Amazon Web Services
  /// Cloud. By default, metrics are forwarded to the cloud.
  final MetricProcessingConfig? processingConfig;

  /// The list of variables used in the expression.
  final List<ExpressionVariable>? variables;

  Metric({
    required this.window,
    this.expression,
    this.processingConfig,
    this.variables,
  });

  factory Metric.fromJson(Map<String, dynamic> json) {
    return Metric(
      window: MetricWindow.fromJson((json['window'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
      expression: json['expression'] as String?,
      processingConfig: json['processingConfig'] != null
          ? MetricProcessingConfig.fromJson(
              json['processingConfig'] as Map<String, dynamic>)
          : null,
      variables: (json['variables'] as List?)
          ?.nonNulls
          .map((e) => ExpressionVariable.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final window = this.window;
    final expression = this.expression;
    final processingConfig = this.processingConfig;
    final variables = this.variables;
    return {
      'window': window,
      if (expression != null) 'expression': expression,
      if (processingConfig != null) 'processingConfig': processingConfig,
      if (variables != null) 'variables': variables,
    };
  }
}

/// Contains a time interval window used for data aggregate computations (for
/// example, average, sum, count, and so on).
///
/// @nodoc
class MetricWindow {
  /// The tumbling time interval window.
  final TumblingWindow? tumbling;

  MetricWindow({
    this.tumbling,
  });

  factory MetricWindow.fromJson(Map<String, dynamic> json) {
    return MetricWindow(
      tumbling: json['tumbling'] != null
          ? TumblingWindow.fromJson(json['tumbling'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final tumbling = this.tumbling;
    return {
      if (tumbling != null) 'tumbling': tumbling,
    };
  }
}

/// The processing configuration for the given metric property. You can
/// configure metrics to be computed at the edge or in the Amazon Web Services
/// Cloud. By default, metrics are forwarded to the cloud.
///
/// @nodoc
class MetricProcessingConfig {
  /// The compute location for the given metric property.
  final ComputeLocation computeLocation;

  MetricProcessingConfig({
    required this.computeLocation,
  });

  factory MetricProcessingConfig.fromJson(Map<String, dynamic> json) {
    return MetricProcessingConfig(
      computeLocation: ComputeLocation.fromString(
          (json['computeLocation'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final computeLocation = this.computeLocation;
    return {
      'computeLocation': computeLocation.value,
    };
  }
}

/// @nodoc
class ComputeLocation {
  static const edge = ComputeLocation._('EDGE');
  static const cloud = ComputeLocation._('CLOUD');

  final String value;

  const ComputeLocation._(this.value);

  static const values = [edge, cloud];

  static ComputeLocation fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ComputeLocation._(value));

  @override
  bool operator ==(other) => other is ComputeLocation && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains a tumbling window, which is a repeating fixed-sized,
/// non-overlapping, and contiguous time window. You can use this window in
/// metrics to aggregate data from properties and other assets.
///
/// You can use <code>m</code>, <code>h</code>, <code>d</code>, and
/// <code>w</code> when you specify an interval or offset. Note that
/// <code>m</code> represents minutes, <code>h</code> represents hours,
/// <code>d</code> represents days, and <code>w</code> represents weeks. You can
/// also use <code>s</code> to represent seconds in <code>offset</code>.
///
/// The <code>interval</code> and <code>offset</code> parameters support the <a
/// href="https://en.wikipedia.org/wiki/ISO_8601">ISO 8601 format</a>. For
/// example, <code>PT5S</code> represents 5 seconds, <code>PT5M</code>
/// represents 5 minutes, and <code>PT5H</code> represents 5 hours.
///
/// @nodoc
class TumblingWindow {
  /// The time interval for the tumbling window. The interval time must be between
  /// 1 minute and 1 week.
  ///
  /// IoT SiteWise computes the <code>1w</code> interval the end of Sunday at
  /// midnight each week (UTC), the <code>1d</code> interval at the end of each
  /// day at midnight (UTC), the <code>1h</code> interval at the end of each hour,
  /// and so on.
  ///
  /// When IoT SiteWise aggregates data points for metric computations, the start
  /// of each interval is exclusive and the end of each interval is inclusive. IoT
  /// SiteWise places the computed data point at the end of the interval.
  final String interval;

  /// The offset for the tumbling window. The <code>offset</code> parameter
  /// accepts the following:
  ///
  /// <ul>
  /// <li>
  /// The offset time.
  ///
  /// For example, if you specify <code>18h</code> for <code>offset</code> and
  /// <code>1d</code> for <code>interval</code>, IoT SiteWise aggregates data in
  /// one of the following ways:
  ///
  /// <ul>
  /// <li>
  /// If you create the metric before or at 6 PM (UTC), you get the first
  /// aggregation result at 6 PM (UTC) on the day when you create the metric.
  /// </li>
  /// <li>
  /// If you create the metric after 6 PM (UTC), you get the first aggregation
  /// result at 6 PM (UTC) the next day.
  /// </li>
  /// </ul> </li>
  /// <li>
  /// The ISO 8601 format.
  ///
  /// For example, if you specify <code>PT18H</code> for <code>offset</code> and
  /// <code>1d</code> for <code>interval</code>, IoT SiteWise aggregates data in
  /// one of the following ways:
  ///
  /// <ul>
  /// <li>
  /// If you create the metric before or at 6 PM (UTC), you get the first
  /// aggregation result at 6 PM (UTC) on the day when you create the metric.
  /// </li>
  /// <li>
  /// If you create the metric after 6 PM (UTC), you get the first aggregation
  /// result at 6 PM (UTC) the next day.
  /// </li>
  /// </ul> </li>
  /// <li>
  /// The 24-hour clock.
  ///
  /// For example, if you specify <code>00:03:00</code> for <code>offset</code>,
  /// <code>5m</code> for <code>interval</code>, and you create the metric at 2 PM
  /// (UTC), you get the first aggregation result at 2:03 PM (UTC). You get the
  /// second aggregation result at 2:08 PM (UTC).
  /// </li>
  /// <li>
  /// The offset time zone.
  ///
  /// For example, if you specify <code>2021-07-23T18:00-08</code> for
  /// <code>offset</code> and <code>1d</code> for <code>interval</code>, IoT
  /// SiteWise aggregates data in one of the following ways:
  ///
  /// <ul>
  /// <li>
  /// If you create the metric before or at 6 PM (PST), you get the first
  /// aggregation result at 6 PM (PST) on the day when you create the metric.
  /// </li>
  /// <li>
  /// If you create the metric after 6 PM (PST), you get the first aggregation
  /// result at 6 PM (PST) the next day.
  /// </li>
  /// </ul> </li>
  /// </ul>
  final String? offset;

  TumblingWindow({
    required this.interval,
    this.offset,
  });

  factory TumblingWindow.fromJson(Map<String, dynamic> json) {
    return TumblingWindow(
      interval: (json['interval'] as String?) ?? '',
      offset: json['offset'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final interval = this.interval;
    final offset = this.offset;
    return {
      'interval': interval,
      if (offset != null) 'offset': offset,
    };
  }
}

/// Contains expression variable information.
///
/// @nodoc
class ExpressionVariable {
  /// The friendly name of the variable to be used in the expression.
  final String name;

  /// The variable that identifies an asset property from which to use values.
  final VariableValue value;

  ExpressionVariable({
    required this.name,
    required this.value,
  });

  factory ExpressionVariable.fromJson(Map<String, dynamic> json) {
    return ExpressionVariable(
      name: (json['name'] as String?) ?? '',
      value: VariableValue.fromJson((json['value'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final value = this.value;
    return {
      'name': name,
      'value': value,
    };
  }
}

/// Identifies a property value used in an expression.
///
/// @nodoc
class VariableValue {
  /// The ID of the hierarchy to query for the property ID. You can use the
  /// hierarchy's name instead of the hierarchy's ID. If the hierarchy has an
  /// external ID, you can specify <code>externalId:</code> followed by the
  /// external ID. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  ///
  /// You use a hierarchy ID instead of a model ID because you can have several
  /// hierarchies using the same model and therefore the same
  /// <code>propertyId</code>. For example, you might have separately grouped
  /// assets that come from the same asset model. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-hierarchies.html">Asset
  /// hierarchies</a> in the <i>IoT SiteWise User Guide</i>.
  final String? hierarchyId;

  /// The ID of the property to use as the variable. You can use the property
  /// <code>name</code> if it's from the same asset model. If the property has an
  /// external ID, you can specify <code>externalId:</code> followed by the
  /// external ID. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  final String? propertyId;

  /// The path of the property.
  final List<AssetModelPropertyPathSegment>? propertyPath;

  VariableValue({
    this.hierarchyId,
    this.propertyId,
    this.propertyPath,
  });

  factory VariableValue.fromJson(Map<String, dynamic> json) {
    return VariableValue(
      hierarchyId: json['hierarchyId'] as String?,
      propertyId: json['propertyId'] as String?,
      propertyPath: (json['propertyPath'] as List?)
          ?.nonNulls
          .map((e) =>
              AssetModelPropertyPathSegment.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final hierarchyId = this.hierarchyId;
    final propertyId = this.propertyId;
    final propertyPath = this.propertyPath;
    return {
      if (hierarchyId != null) 'hierarchyId': hierarchyId,
      if (propertyId != null) 'propertyId': propertyId,
      if (propertyPath != null) 'propertyPath': propertyPath,
    };
  }
}

/// The processing configuration for the given transform property. You can
/// configure transforms to be kept at the edge or forwarded to the Amazon Web
/// Services Cloud. You can also configure transforms to be computed at the edge
/// or in the cloud.
///
/// @nodoc
class TransformProcessingConfig {
  /// The compute location for the given transform property.
  final ComputeLocation computeLocation;
  final ForwardingConfig? forwardingConfig;

  TransformProcessingConfig({
    required this.computeLocation,
    this.forwardingConfig,
  });

  factory TransformProcessingConfig.fromJson(Map<String, dynamic> json) {
    return TransformProcessingConfig(
      computeLocation: ComputeLocation.fromString(
          (json['computeLocation'] as String?) ?? ''),
      forwardingConfig: json['forwardingConfig'] != null
          ? ForwardingConfig.fromJson(
              json['forwardingConfig'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final computeLocation = this.computeLocation;
    final forwardingConfig = this.forwardingConfig;
    return {
      'computeLocation': computeLocation.value,
      if (forwardingConfig != null) 'forwardingConfig': forwardingConfig,
    };
  }
}

/// The forwarding configuration for a given property.
///
/// @nodoc
class ForwardingConfig {
  /// The forwarding state for the given property.
  final ForwardingConfigState state;

  ForwardingConfig({
    required this.state,
  });

  factory ForwardingConfig.fromJson(Map<String, dynamic> json) {
    return ForwardingConfig(
      state: ForwardingConfigState.fromString((json['state'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final state = this.state;
    return {
      'state': state.value,
    };
  }
}

/// @nodoc
class ForwardingConfigState {
  static const disabled = ForwardingConfigState._('DISABLED');
  static const enabled = ForwardingConfigState._('ENABLED');

  final String value;

  const ForwardingConfigState._(this.value);

  static const values = [disabled, enabled];

  static ForwardingConfigState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ForwardingConfigState._(value));

  @override
  bool operator ==(other) =>
      other is ForwardingConfigState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The processing configuration for the given measurement property. You can
/// configure measurements to be kept at the edge or forwarded to the Amazon Web
/// Services Cloud. By default, measurements are forwarded to the cloud.
///
/// @nodoc
class MeasurementProcessingConfig {
  /// The forwarding configuration for the given measurement property.
  final ForwardingConfig forwardingConfig;

  MeasurementProcessingConfig({
    required this.forwardingConfig,
  });

  factory MeasurementProcessingConfig.fromJson(Map<String, dynamic> json) {
    return MeasurementProcessingConfig(
      forwardingConfig: ForwardingConfig.fromJson(
          (json['forwardingConfig'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final forwardingConfig = this.forwardingConfig;
    return {
      'forwardingConfig': forwardingConfig,
    };
  }
}

/// Contains information about a composite model in an asset model. This object
/// contains the asset property definitions that you define in the composite
/// model.
///
/// @nodoc
class AssetModelCompositeModel {
  /// The name of the composite model.
  final String name;

  /// The type of the composite model. For alarm composite models, this type is
  /// <code>AWS/ALARM</code>.
  final String type;

  /// The description of the composite model.
  final String? description;

  /// The external ID of the asset model composite model. For more information,
  /// see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  final String? externalId;

  /// The ID of the asset model composite model.
  final String? id;

  /// The asset property definitions for this composite model.
  final List<AssetModelProperty>? properties;

  AssetModelCompositeModel({
    required this.name,
    required this.type,
    this.description,
    this.externalId,
    this.id,
    this.properties,
  });

  factory AssetModelCompositeModel.fromJson(Map<String, dynamic> json) {
    return AssetModelCompositeModel(
      name: (json['name'] as String?) ?? '',
      type: (json['type'] as String?) ?? '',
      description: json['description'] as String?,
      externalId: json['externalId'] as String?,
      id: json['id'] as String?,
      properties: (json['properties'] as List?)
          ?.nonNulls
          .map((e) => AssetModelProperty.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final type = this.type;
    final description = this.description;
    final externalId = this.externalId;
    final id = this.id;
    final properties = this.properties;
    return {
      'name': name,
      'type': type,
      if (description != null) 'description': description,
      if (externalId != null) 'externalId': externalId,
      if (id != null) 'id': id,
      if (properties != null) 'properties': properties,
    };
  }
}

/// Describes an asset hierarchy that contains a hierarchy's name, ID, and child
/// asset model ID that specifies the type of asset that can be in this
/// hierarchy.
///
/// @nodoc
class AssetModelHierarchy {
  /// The ID of the asset model, in UUID format. All assets in this hierarchy must
  /// be instances of the <code>childAssetModelId</code> asset model. IoT SiteWise
  /// will always return the actual asset model ID for this value. However, when
  /// you are specifying this value as part of a call to <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetModel.html">UpdateAssetModel</a>,
  /// you may provide either the asset model ID or else <code>externalId:</code>
  /// followed by the asset model's external ID. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  final String childAssetModelId;

  /// The name of the asset model hierarchy that you specify by using the <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_CreateAssetModel.html">CreateAssetModel</a>
  /// or <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetModel.html">UpdateAssetModel</a>
  /// API operation.
  final String name;

  /// The external ID (if any) provided in the <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_CreateAssetModel.html">CreateAssetModel</a>
  /// or <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetModel.html">UpdateAssetModel</a>
  /// operation. You can assign an external ID by specifying this value as part of
  /// a call to <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetModel.html">UpdateAssetModel</a>.
  /// However, you can't change the external ID if one is already assigned. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  final String? externalId;

  /// The ID of the asset model hierarchy. This ID is a <code>hierarchyId</code>.
  ///
  /// <ul>
  /// <li>
  /// If you are callling <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetModel.html">UpdateAssetModel</a>
  /// to create a <i>new</i> hierarchy: You can specify its ID here, if desired.
  /// IoT SiteWise automatically generates a unique ID for you, so this parameter
  /// is never required. However, if you prefer to supply your own ID instead, you
  /// can specify it here in UUID format. If you specify your own ID, it must be
  /// globally unique.
  /// </li>
  /// <li>
  /// If you are calling UpdateAssetModel to modify an <i>existing</i> hierarchy:
  /// This can be either the actual ID in UUID format, or else
  /// <code>externalId:</code> followed by the external ID, if it has one. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  /// </li>
  /// </ul>
  final String? id;

  AssetModelHierarchy({
    required this.childAssetModelId,
    required this.name,
    this.externalId,
    this.id,
  });

  factory AssetModelHierarchy.fromJson(Map<String, dynamic> json) {
    return AssetModelHierarchy(
      childAssetModelId: (json['childAssetModelId'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      externalId: json['externalId'] as String?,
      id: json['id'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final childAssetModelId = this.childAssetModelId;
    final name = this.name;
    final externalId = this.externalId;
    final id = this.id;
    return {
      'childAssetModelId': childAssetModelId,
      'name': name,
      if (externalId != null) 'externalId': externalId,
      if (id != null) 'id': id,
    };
  }
}

/// Contains information about the current status of an asset. For more
/// information, see <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-and-model-states.html">Asset
/// and model states</a> in the <i>IoT SiteWise User Guide</i>.
///
/// @nodoc
class AssetStatus {
  /// The current status of the asset.
  final AssetState state;

  /// Contains associated error information, if any.
  final ErrorDetails? error;

  AssetStatus({
    required this.state,
    this.error,
  });

  factory AssetStatus.fromJson(Map<String, dynamic> json) {
    return AssetStatus(
      state: AssetState.fromString((json['state'] as String?) ?? ''),
      error: json['error'] != null
          ? ErrorDetails.fromJson(json['error'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final state = this.state;
    final error = this.error;
    return {
      'state': state.value,
      if (error != null) 'error': error,
    };
  }
}

/// @nodoc
class AssetState {
  static const creating = AssetState._('CREATING');
  static const active = AssetState._('ACTIVE');
  static const updating = AssetState._('UPDATING');
  static const deleting = AssetState._('DELETING');
  static const failed = AssetState._('FAILED');

  final String value;

  const AssetState._(this.value);

  static const values = [creating, active, updating, deleting, failed];

  static AssetState fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => AssetState._(value));

  @override
  bool operator ==(other) => other is AssetState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains an identity that can access an IoT SiteWise Monitor resource.
/// <note>
/// Currently, you can't use Amazon Web Services API operations to retrieve IAM
/// Identity Center identity IDs. You can find the IAM Identity Center identity
/// IDs in the URL of user and group pages in the <a
/// href="https://console.aws.amazon.com/singlesignon">IAM Identity Center
/// console</a>.
/// </note>
///
/// @nodoc
class Identity {
  /// An IAM Identity Center group identity.
  final GroupIdentity? group;

  /// An IAM role identity.
  final IAMRoleIdentity? iamRole;

  /// An IAM user identity.
  final IAMUserIdentity? iamUser;

  /// An IAM Identity Center user identity.
  final UserIdentity? user;

  Identity({
    this.group,
    this.iamRole,
    this.iamUser,
    this.user,
  });

  factory Identity.fromJson(Map<String, dynamic> json) {
    return Identity(
      group: json['group'] != null
          ? GroupIdentity.fromJson(json['group'] as Map<String, dynamic>)
          : null,
      iamRole: json['iamRole'] != null
          ? IAMRoleIdentity.fromJson(json['iamRole'] as Map<String, dynamic>)
          : null,
      iamUser: json['iamUser'] != null
          ? IAMUserIdentity.fromJson(json['iamUser'] as Map<String, dynamic>)
          : null,
      user: json['user'] != null
          ? UserIdentity.fromJson(json['user'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final group = this.group;
    final iamRole = this.iamRole;
    final iamUser = this.iamUser;
    final user = this.user;
    return {
      if (group != null) 'group': group,
      if (iamRole != null) 'iamRole': iamRole,
      if (iamUser != null) 'iamUser': iamUser,
      if (user != null) 'user': user,
    };
  }
}

/// Contains an IoT SiteWise Monitor resource ID for a portal or project.
///
/// @nodoc
class Resource {
  /// A portal resource.
  final PortalResource? portal;

  /// A project resource.
  final ProjectResource? project;

  Resource({
    this.portal,
    this.project,
  });

  factory Resource.fromJson(Map<String, dynamic> json) {
    return Resource(
      portal: json['portal'] != null
          ? PortalResource.fromJson(json['portal'] as Map<String, dynamic>)
          : null,
      project: json['project'] != null
          ? ProjectResource.fromJson(json['project'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final portal = this.portal;
    final project = this.project;
    return {
      if (portal != null) 'portal': portal,
      if (project != null) 'project': project,
    };
  }
}

/// @nodoc
class Permission {
  static const administrator = Permission._('ADMINISTRATOR');
  static const viewer = Permission._('VIEWER');

  final String value;

  const Permission._(this.value);

  static const values = [administrator, viewer];

  static Permission fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => Permission._(value));

  @override
  bool operator ==(other) => other is Permission && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Identifies an IoT SiteWise Monitor portal.
///
/// @nodoc
class PortalResource {
  /// The ID of the portal.
  final String id;

  PortalResource({
    required this.id,
  });

  factory PortalResource.fromJson(Map<String, dynamic> json) {
    return PortalResource(
      id: (json['id'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    return {
      'id': id,
    };
  }
}

/// Identifies a specific IoT SiteWise Monitor project.
///
/// @nodoc
class ProjectResource {
  /// The ID of the project.
  final String id;

  ProjectResource({
    required this.id,
  });

  factory ProjectResource.fromJson(Map<String, dynamic> json) {
    return ProjectResource(
      id: (json['id'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    return {
      'id': id,
    };
  }
}

/// Contains information for a user identity in an access policy.
///
/// @nodoc
class UserIdentity {
  /// The IAM Identity Center ID of the user.
  final String id;

  UserIdentity({
    required this.id,
  });

  factory UserIdentity.fromJson(Map<String, dynamic> json) {
    return UserIdentity(
      id: (json['id'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    return {
      'id': id,
    };
  }
}

/// Contains information for a group identity in an access policy.
///
/// @nodoc
class GroupIdentity {
  /// The IAM Identity Center ID of the group.
  final String id;

  GroupIdentity({
    required this.id,
  });

  factory GroupIdentity.fromJson(Map<String, dynamic> json) {
    return GroupIdentity(
      id: (json['id'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    return {
      'id': id,
    };
  }
}

/// Contains information about an Identity and Access Management user.
///
/// @nodoc
class IAMUserIdentity {
  /// The ARN of the IAM user. For more information, see <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html">IAM
  /// ARNs</a> in the <i>IAM User Guide</i>.
  /// <note>
  /// If you delete the IAM user, access policies that contain this identity
  /// include an empty <code>arn</code>. You can delete the access policy for the
  /// IAM user that no longer exists.
  /// </note>
  final String arn;

  IAMUserIdentity({
    required this.arn,
  });

  factory IAMUserIdentity.fromJson(Map<String, dynamic> json) {
    return IAMUserIdentity(
      arn: (json['arn'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    return {
      'arn': arn,
    };
  }
}

/// Contains information about an Identity and Access Management role. For more
/// information, see <a
/// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html">IAM
/// roles</a> in the <i>IAM User Guide</i>.
///
/// @nodoc
class IAMRoleIdentity {
  /// The ARN of the IAM role. For more information, see <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html">IAM
  /// ARNs</a> in the <i>IAM User Guide</i>.
  final String arn;

  IAMRoleIdentity({
    required this.arn,
  });

  factory IAMRoleIdentity.fromJson(Map<String, dynamic> json) {
    return IAMRoleIdentity(
      arn: (json['arn'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    return {
      'arn': arn,
    };
  }
}

/// The lifecycle status of a search.
///
/// @nodoc
class SearchStatus {
  static const queued = SearchStatus._('QUEUED');
  static const running = SearchStatus._('RUNNING');
  static const succeeded = SearchStatus._('SUCCEEDED');
  static const failed = SearchStatus._('FAILED');

  final String value;

  const SearchStatus._(this.value);

  static const values = [queued, running, succeeded, failed];

  static SearchStatus fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => SearchStatus._(value));

  @override
  bool operator ==(other) => other is SearchStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The search strategy, which trades off latency against recall.
/// <code>DEEP</code> runs the full semantic and structured search for the
/// highest-quality matches; <code>QUICK</code> returns faster, lower-recall
/// results. When <code>searchType</code> is omitted on a request, the search
/// defaults to <code>QUICK</code>.
///
/// @nodoc
class SearchType {
  static const deep = SearchType._('DEEP');
  static const quick = SearchType._('QUICK');

  final String value;

  const SearchType._(this.value);

  static const values = [deep, quick];

  static SearchType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => SearchType._(value));

  @override
  bool operator ==(other) => other is SearchType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Optional filters that restrict a search to a subset of the workspace's data.
///
/// @nodoc
class SearchFilters {
  /// Restricts the search to these datasets.
  final List<String>? datasetIds;

  /// Restricts the search to these time intervals.
  final List<TimeInterval>? timeIntervals;

  /// Restricts the search to these time series.
  final List<String>? timeSeriesIds;

  SearchFilters({
    this.datasetIds,
    this.timeIntervals,
    this.timeSeriesIds,
  });

  Map<String, dynamic> toJson() {
    final datasetIds = this.datasetIds;
    final timeIntervals = this.timeIntervals;
    final timeSeriesIds = this.timeSeriesIds;
    return {
      if (datasetIds != null) 'datasetIds': datasetIds,
      if (timeIntervals != null) 'timeIntervals': timeIntervals,
      if (timeSeriesIds != null) 'timeSeriesIds': timeSeriesIds,
    };
  }
}

/// Contains a time interval with a start time and an end time. Use a time
/// interval to restrict an operation, such as a search, to a specific time
/// range.
///
/// @nodoc
class TimeInterval {
  /// The end of the time interval.
  final TimeInNanos endTime;

  /// The start of the time interval.
  final TimeInNanos startTime;

  TimeInterval({
    required this.endTime,
    required this.startTime,
  });

  Map<String, dynamic> toJson() {
    final endTime = this.endTime;
    final startTime = this.startTime;
    return {
      'endTime': endTime,
      'startTime': startTime,
    };
  }
}

/// The status of a query execution.
///
/// @nodoc
class QueryStatus {
  static const submitted = QueryStatus._('SUBMITTED');
  static const running = QueryStatus._('RUNNING');
  static const completed = QueryStatus._('COMPLETED');
  static const failed = QueryStatus._('FAILED');
  static const canceled = QueryStatus._('CANCELED');
  static const canceling = QueryStatus._('CANCELING');

  final String value;

  const QueryStatus._(this.value);

  static const values = [
    submitted,
    running,
    completed,
    failed,
    canceled,
    canceling
  ];

  static QueryStatus fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => QueryStatus._(value));

  @override
  bool operator ==(other) => other is QueryStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Environment variables provided as input for a pipeline execution.
///
/// @nodoc
class ExecutionEnvironmentVariables {
  /// Per-compute-node environment variable overrides. Each entry maps a compute
  /// node name to its environment variable overrides.
  final Map<String, Map<String, String>>? computeNodes;

  /// Global environment variables that apply to all compute nodes in the pipeline
  /// execution.
  final Map<String, String>? global;

  ExecutionEnvironmentVariables({
    this.computeNodes,
    this.global,
  });

  factory ExecutionEnvironmentVariables.fromJson(Map<String, dynamic> json) {
    return ExecutionEnvironmentVariables(
      computeNodes: (json['computeNodes'] as Map<String, dynamic>?)?.map(
          (k, e) => MapEntry(
              k,
              (e as Map<String, dynamic>)
                  .map((k, e) => MapEntry(k, e as String)))),
      global: (json['global'] as Map<String, dynamic>?)
          ?.map((k, e) => MapEntry(k, e as String)),
    );
  }

  Map<String, dynamic> toJson() {
    final computeNodes = this.computeNodes;
    final global = this.global;
    return {
      if (computeNodes != null) 'computeNodes': computeNodes,
      if (global != null) 'global': global,
    };
  }
}

/// @nodoc
class StorageType {
  static const sitewiseDefaultStorage =
      StorageType._('SITEWISE_DEFAULT_STORAGE');
  static const multiLayerStorage = StorageType._('MULTI_LAYER_STORAGE');

  final String value;

  const StorageType._(this.value);

  static const values = [sitewiseDefaultStorage, multiLayerStorage];

  static StorageType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => StorageType._(value));

  @override
  bool operator ==(other) => other is StorageType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about the storage destination.
///
/// @nodoc
class MultiLayerStorage {
  /// Contains information about a customer managed Amazon S3 bucket.
  final CustomerManagedS3Storage customerManagedS3Storage;

  MultiLayerStorage({
    required this.customerManagedS3Storage,
  });

  factory MultiLayerStorage.fromJson(Map<String, dynamic> json) {
    return MultiLayerStorage(
      customerManagedS3Storage: CustomerManagedS3Storage.fromJson(
          (json['customerManagedS3Storage'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final customerManagedS3Storage = this.customerManagedS3Storage;
    return {
      'customerManagedS3Storage': customerManagedS3Storage,
    };
  }
}

/// @nodoc
class DisassociatedDataStorageState {
  static const enabled = DisassociatedDataStorageState._('ENABLED');
  static const disabled = DisassociatedDataStorageState._('DISABLED');

  final String value;

  const DisassociatedDataStorageState._(this.value);

  static const values = [enabled, disabled];

  static DisassociatedDataStorageState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DisassociatedDataStorageState._(value));

  @override
  bool operator ==(other) =>
      other is DisassociatedDataStorageState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The number of days your data is kept in the hot tier. By default, your data
/// is kept indefinitely in the hot tier.
///
/// @nodoc
class RetentionPeriod {
  /// The number of days that your data is kept.
  /// <note>
  /// If you specified a value for this parameter, the <code>unlimited</code>
  /// parameter must be <code>false</code>.
  /// </note>
  final int? numberOfDays;

  /// If true, your data is kept indefinitely.
  /// <note>
  /// If configured to <code>true</code>, you must not specify a value for the
  /// <code>numberOfDays</code> parameter.
  /// </note>
  final bool? unlimited;

  RetentionPeriod({
    this.numberOfDays,
    this.unlimited,
  });

  factory RetentionPeriod.fromJson(Map<String, dynamic> json) {
    return RetentionPeriod(
      numberOfDays: json['numberOfDays'] as int?,
      unlimited: json['unlimited'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final numberOfDays = this.numberOfDays;
    final unlimited = this.unlimited;
    return {
      if (numberOfDays != null) 'numberOfDays': numberOfDays,
      if (unlimited != null) 'unlimited': unlimited,
    };
  }
}

/// Contains current status information for the configuration.
///
/// @nodoc
class ConfigurationStatus {
  /// The current state of the configuration.
  final ConfigurationState state;

  /// Contains associated error information, if any.
  final ConfigurationErrorDetails? error;

  ConfigurationStatus({
    required this.state,
    this.error,
  });

  factory ConfigurationStatus.fromJson(Map<String, dynamic> json) {
    return ConfigurationStatus(
      state: ConfigurationState.fromString((json['state'] as String?) ?? ''),
      error: json['error'] != null
          ? ConfigurationErrorDetails.fromJson(
              json['error'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final state = this.state;
    final error = this.error;
    return {
      'state': state.value,
      if (error != null) 'error': error,
    };
  }
}

/// @nodoc
class WarmTierState {
  static const enabled = WarmTierState._('ENABLED');
  static const disabled = WarmTierState._('DISABLED');

  final String value;

  const WarmTierState._(this.value);

  static const values = [enabled, disabled];

  static WarmTierState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => WarmTierState._(value));

  @override
  bool operator ==(other) => other is WarmTierState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Set this period to specify how long your data is stored in the warm tier
/// before it is deleted. You can set this only if cold tier is enabled.
///
/// @nodoc
class WarmTierRetentionPeriod {
  /// The number of days the data is stored in the warm tier.
  final int? numberOfDays;

  /// If set to true, the data is stored indefinitely in the warm tier.
  final bool? unlimited;

  WarmTierRetentionPeriod({
    this.numberOfDays,
    this.unlimited,
  });

  factory WarmTierRetentionPeriod.fromJson(Map<String, dynamic> json) {
    return WarmTierRetentionPeriod(
      numberOfDays: json['numberOfDays'] as int?,
      unlimited: json['unlimited'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final numberOfDays = this.numberOfDays;
    final unlimited = this.unlimited;
    return {
      if (numberOfDays != null) 'numberOfDays': numberOfDays,
      if (unlimited != null) 'unlimited': unlimited,
    };
  }
}

/// @nodoc
class ConfigurationState {
  static const active = ConfigurationState._('ACTIVE');
  static const updateInProgress = ConfigurationState._('UPDATE_IN_PROGRESS');
  static const updateFailed = ConfigurationState._('UPDATE_FAILED');

  final String value;

  const ConfigurationState._(this.value);

  static const values = [active, updateInProgress, updateFailed];

  static ConfigurationState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ConfigurationState._(value));

  @override
  bool operator ==(other) =>
      other is ConfigurationState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains the details of an IoT SiteWise configuration error.
///
/// @nodoc
class ConfigurationErrorDetails {
  /// The error code.
  final ErrorCode code;

  /// The error message.
  final String message;

  ConfigurationErrorDetails({
    required this.code,
    required this.message,
  });

  factory ConfigurationErrorDetails.fromJson(Map<String, dynamic> json) {
    return ConfigurationErrorDetails(
      code: ErrorCode.fromString((json['code'] as String?) ?? ''),
      message: (json['message'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final code = this.code;
    final message = this.message;
    return {
      'code': code.value,
      'message': message,
    };
  }
}

/// Contains information about a customer managed Amazon S3 bucket.
///
/// @nodoc
class CustomerManagedS3Storage {
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the Identity and Access Management role that allows IoT SiteWise to send
  /// data to Amazon S3.
  final String roleArn;

  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the Amazon S3 object. For more information about how to find the ARN for
  /// an Amazon S3 object, see <a
  /// href="https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-arn-format.html">Amazon
  /// S3 resources</a> in the <i>Amazon Simple Storage Service User Guide</i>.
  final String s3ResourceArn;

  CustomerManagedS3Storage({
    required this.roleArn,
    required this.s3ResourceArn,
  });

  factory CustomerManagedS3Storage.fromJson(Map<String, dynamic> json) {
    return CustomerManagedS3Storage(
      roleArn: (json['roleArn'] as String?) ?? '',
      s3ResourceArn: (json['s3ResourceArn'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final roleArn = this.roleArn;
    final s3ResourceArn = this.s3ResourceArn;
    return {
      'roleArn': roleArn,
      's3ResourceArn': s3ResourceArn,
    };
  }
}

/// Contains logging options.
///
/// @nodoc
class LoggingOptions {
  /// The IoT SiteWise logging verbosity level.
  final LoggingLevel level;

  LoggingOptions({
    required this.level,
  });

  factory LoggingOptions.fromJson(Map<String, dynamic> json) {
    return LoggingOptions(
      level: LoggingLevel.fromString((json['level'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final level = this.level;
    return {
      'level': level.value,
    };
  }
}

/// @nodoc
class LoggingLevel {
  static const error = LoggingLevel._('ERROR');
  static const info = LoggingLevel._('INFO');
  static const off = LoggingLevel._('OFF');

  final String value;

  const LoggingLevel._(this.value);

  static const values = [error, info, off];

  static LoggingLevel fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => LoggingLevel._(value));

  @override
  bool operator ==(other) => other is LoggingLevel && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains configuration options for mapping properties from an interface
/// asset model to an asset model where the interface is applied.
///
/// @nodoc
class PropertyMappingConfiguration {
  /// If true, missing properties from the interface asset model are automatically
  /// created in the asset model where the interface is applied.
  final bool? createMissingProperty;

  /// If true, properties are matched by name between the interface asset model
  /// and the asset model where the interface is applied.
  final bool? matchByPropertyName;

  /// A list of specific property mappings that override the automatic mapping by
  /// name when an interface is applied to an asset model.
  final List<PropertyMapping>? overrides;

  PropertyMappingConfiguration({
    this.createMissingProperty,
    this.matchByPropertyName,
    this.overrides,
  });

  Map<String, dynamic> toJson() {
    final createMissingProperty = this.createMissingProperty;
    final matchByPropertyName = this.matchByPropertyName;
    final overrides = this.overrides;
    return {
      if (createMissingProperty != null)
        'createMissingProperty': createMissingProperty,
      if (matchByPropertyName != null)
        'matchByPropertyName': matchByPropertyName,
      if (overrides != null) 'overrides': overrides,
    };
  }
}

/// Maps a property from an interface asset model to a property in the asset
/// model where the interface is applied.
///
/// @nodoc
class PropertyMapping {
  /// The ID of the property in the asset model where the interface is applied.
  final String assetModelPropertyId;

  /// The ID of the property in the interface asset model.
  final String interfaceAssetModelPropertyId;

  PropertyMapping({
    required this.assetModelPropertyId,
    required this.interfaceAssetModelPropertyId,
  });

  factory PropertyMapping.fromJson(Map<String, dynamic> json) {
    return PropertyMapping(
      assetModelPropertyId: (json['assetModelPropertyId'] as String?) ?? '',
      interfaceAssetModelPropertyId:
          (json['interfaceAssetModelPropertyId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final assetModelPropertyId = this.assetModelPropertyId;
    final interfaceAssetModelPropertyId = this.interfaceAssetModelPropertyId;
    return {
      'assetModelPropertyId': assetModelPropertyId,
      'interfaceAssetModelPropertyId': interfaceAssetModelPropertyId,
    };
  }
}

/// Contains summary information about a workspace, including its name, ARN,
/// status, and creation and update timestamps.
///
/// @nodoc
class WorkspaceSummary {
  /// The ARN of the workspace.
  final String arn;

  /// The date the workspace was created, in Unix epoch time.
  final DateTime createdAt;

  /// The name of the workspace.
  final String name;

  /// The status of the workspace.
  final WorkspaceStatus status;

  /// The date the workspace was last updated, in Unix epoch time.
  final DateTime updatedAt;

  WorkspaceSummary({
    required this.arn,
    required this.createdAt,
    required this.name,
    required this.status,
    required this.updatedAt,
  });

  factory WorkspaceSummary.fromJson(Map<String, dynamic> json) {
    return WorkspaceSummary(
      arn: (json['arn'] as String?) ?? '',
      createdAt: nonNullableTimeStampFromJson(json['createdAt'] ?? 0),
      name: (json['name'] as String?) ?? '',
      status: WorkspaceStatus.fromJson(
          (json['status'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      updatedAt: nonNullableTimeStampFromJson(json['updatedAt'] ?? 0),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final createdAt = this.createdAt;
    final name = this.name;
    final status = this.status;
    final updatedAt = this.updatedAt;
    return {
      'arn': arn,
      'createdAt': unixTimestampToJson(createdAt),
      'name': name,
      'status': status,
      'updatedAt': unixTimestampToJson(updatedAt),
    };
  }
}

/// Contains a summary of a time series (data stream).
///
/// @nodoc
class TimeSeriesSummary {
  /// The data type of the time series.
  ///
  /// If you specify <code>STRUCT</code>, you must also specify
  /// <code>dataTypeSpec</code> to identify the type of the structure for this
  /// time series.
  final PropertyDataType dataType;

  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the time series, which has the following format.
  ///
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:time-series/${TimeSeriesId}</code>
  final String timeSeriesArn;

  /// The date that the time series was created, in Unix epoch time.
  final DateTime timeSeriesCreationDate;

  /// The ID of the time series.
  final String timeSeriesId;

  /// The date that the time series was last updated, in Unix epoch time.
  final DateTime timeSeriesLastUpdateDate;

  /// The alias that identifies the time series.
  final String? alias;

  /// The ID of the asset in which the asset property was created.
  final String? assetId;

  /// The data type of the structure for this time series. This parameter is
  /// required for time series that have the <code>STRUCT</code> data type.
  ///
  /// The options for this parameter depend on the type of the composite model in
  /// which you created the asset property that is associated with your time
  /// series. Use <code>AWS/ALARM_STATE</code> for alarm state in alarm composite
  /// models.
  final String? dataTypeSpec;

  /// The ID of the asset property, in UUID format.
  final String? propertyId;

  TimeSeriesSummary({
    required this.dataType,
    required this.timeSeriesArn,
    required this.timeSeriesCreationDate,
    required this.timeSeriesId,
    required this.timeSeriesLastUpdateDate,
    this.alias,
    this.assetId,
    this.dataTypeSpec,
    this.propertyId,
  });

  factory TimeSeriesSummary.fromJson(Map<String, dynamic> json) {
    return TimeSeriesSummary(
      dataType:
          PropertyDataType.fromString((json['dataType'] as String?) ?? ''),
      timeSeriesArn: (json['timeSeriesArn'] as String?) ?? '',
      timeSeriesCreationDate:
          nonNullableTimeStampFromJson(json['timeSeriesCreationDate'] ?? 0),
      timeSeriesId: (json['timeSeriesId'] as String?) ?? '',
      timeSeriesLastUpdateDate:
          nonNullableTimeStampFromJson(json['timeSeriesLastUpdateDate'] ?? 0),
      alias: json['alias'] as String?,
      assetId: json['assetId'] as String?,
      dataTypeSpec: json['dataTypeSpec'] as String?,
      propertyId: json['propertyId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dataType = this.dataType;
    final timeSeriesArn = this.timeSeriesArn;
    final timeSeriesCreationDate = this.timeSeriesCreationDate;
    final timeSeriesId = this.timeSeriesId;
    final timeSeriesLastUpdateDate = this.timeSeriesLastUpdateDate;
    final alias = this.alias;
    final assetId = this.assetId;
    final dataTypeSpec = this.dataTypeSpec;
    final propertyId = this.propertyId;
    return {
      'dataType': dataType.value,
      'timeSeriesArn': timeSeriesArn,
      'timeSeriesCreationDate': unixTimestampToJson(timeSeriesCreationDate),
      'timeSeriesId': timeSeriesId,
      'timeSeriesLastUpdateDate': unixTimestampToJson(timeSeriesLastUpdateDate),
      if (alias != null) 'alias': alias,
      if (assetId != null) 'assetId': assetId,
      if (dataTypeSpec != null) 'dataTypeSpec': dataTypeSpec,
      if (propertyId != null) 'propertyId': propertyId,
    };
  }
}

/// @nodoc
class ListTimeSeriesType {
  static const associated = ListTimeSeriesType._('ASSOCIATED');
  static const disassociated = ListTimeSeriesType._('DISASSOCIATED');

  final String value;

  const ListTimeSeriesType._(this.value);

  static const values = [associated, disassociated];

  static ListTimeSeriesType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ListTimeSeriesType._(value));

  @override
  bool operator ==(other) =>
      other is ListTimeSeriesType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains summary information about a task.
///
/// @nodoc
class TaskSummary {
  /// The time the task was created, in Unix epoch time.
  final DateTime createdAt;

  /// The current lifecycle status of the task.
  final ResourceStatus status;

  /// The ARN of the task.
  final String taskArn;

  /// The name of the task.
  final String taskName;

  /// The time the task was last updated, in Unix epoch time.
  final DateTime updatedAt;

  /// The version of the task.
  final String version;

  /// The description of the task.
  final String? description;

  TaskSummary({
    required this.createdAt,
    required this.status,
    required this.taskArn,
    required this.taskName,
    required this.updatedAt,
    required this.version,
    this.description,
  });

  factory TaskSummary.fromJson(Map<String, dynamic> json) {
    return TaskSummary(
      createdAt: nonNullableTimeStampFromJson(json['createdAt'] ?? 0),
      status: ResourceStatus.fromJson(
          (json['status'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      taskArn: (json['taskArn'] as String?) ?? '',
      taskName: (json['taskName'] as String?) ?? '',
      updatedAt: nonNullableTimeStampFromJson(json['updatedAt'] ?? 0),
      version: (json['version'] as String?) ?? '',
      description: json['description'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final createdAt = this.createdAt;
    final status = this.status;
    final taskArn = this.taskArn;
    final taskName = this.taskName;
    final updatedAt = this.updatedAt;
    final version = this.version;
    final description = this.description;
    return {
      'createdAt': unixTimestampToJson(createdAt),
      'status': status,
      'taskArn': taskArn,
      'taskName': taskName,
      'updatedAt': unixTimestampToJson(updatedAt),
      'version': version,
      if (description != null) 'description': description,
    };
  }
}

/// A summary of a single search as returned by ListSearches.
///
/// @nodoc
class SearchSummary {
  /// The natural-language query that was submitted for the search.
  final String queryStatement;

  /// The unique identifier of the search.
  final String searchId;

  /// The search strategy used for the search.
  final SearchType searchType;

  /// The current status of the search.
  final SearchStatus status;

  /// The name of the workspace the search runs against.
  final String workspaceName;

  /// The group identifier associated with the search, if one was supplied on the
  /// request.
  final String? groupId;

  /// The time at which the search was started.
  final DateTime? startedAt;

  /// A human-readable explanation of the current status. Populated when the
  /// search has <code>FAILED</code>.
  final String? statusReason;

  SearchSummary({
    required this.queryStatement,
    required this.searchId,
    required this.searchType,
    required this.status,
    required this.workspaceName,
    this.groupId,
    this.startedAt,
    this.statusReason,
  });

  factory SearchSummary.fromJson(Map<String, dynamic> json) {
    return SearchSummary(
      queryStatement: (json['queryStatement'] as String?) ?? '',
      searchId: (json['searchId'] as String?) ?? '',
      searchType: SearchType.fromString((json['searchType'] as String?) ?? ''),
      status: SearchStatus.fromString((json['status'] as String?) ?? ''),
      workspaceName: (json['workspaceName'] as String?) ?? '',
      groupId: json['groupId'] as String?,
      startedAt: timeStampFromJson(json['startedAt']),
      statusReason: json['statusReason'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final queryStatement = this.queryStatement;
    final searchId = this.searchId;
    final searchType = this.searchType;
    final status = this.status;
    final workspaceName = this.workspaceName;
    final groupId = this.groupId;
    final startedAt = this.startedAt;
    final statusReason = this.statusReason;
    return {
      'queryStatement': queryStatement,
      'searchId': searchId,
      'searchType': searchType.value,
      'status': status.value,
      'workspaceName': workspaceName,
      if (groupId != null) 'groupId': groupId,
      if (startedAt != null) 'startedAt': unixTimestampToJson(startedAt),
      if (statusReason != null) 'statusReason': statusReason,
    };
  }
}

/// Optional filters for ListSearches. When multiple filters are set, a search
/// must match all of them.
///
/// @nodoc
class ListSearchesFilters {
  /// Returns only searches whose <code>groupId</code> is one of the listed
  /// values.
  final List<String>? groupIdFilter;

  /// Returns only searches whose <code>searchType</code> is one of the listed
  /// values.
  final List<SearchType>? searchTypeFilter;

  /// Returns only searches started at or after this time.
  final DateTime? startedAfter;

  /// Returns only searches started at or before this time.
  final DateTime? startedBefore;

  /// Returns only searches whose status is one of the listed values.
  final List<SearchStatus>? statusFilter;

  ListSearchesFilters({
    this.groupIdFilter,
    this.searchTypeFilter,
    this.startedAfter,
    this.startedBefore,
    this.statusFilter,
  });

  Map<String, dynamic> toJson() {
    final groupIdFilter = this.groupIdFilter;
    final searchTypeFilter = this.searchTypeFilter;
    final startedAfter = this.startedAfter;
    final startedBefore = this.startedBefore;
    final statusFilter = this.statusFilter;
    return {
      if (groupIdFilter != null) 'groupIdFilter': groupIdFilter,
      if (searchTypeFilter != null)
        'searchTypeFilter': searchTypeFilter.map((e) => e.value).toList(),
      if (startedAfter != null)
        'startedAfter': unixTimestampToJson(startedAfter),
      if (startedBefore != null)
        'startedBefore': unixTimestampToJson(startedBefore),
      if (statusFilter != null)
        'statusFilter': statusFilter.map((e) => e.value).toList(),
    };
  }
}

/// Contains summary information about a query.
///
/// @nodoc
class QuerySummary {
  /// The unique identifier for the query execution.
  final String queryId;

  /// The current query status.
  final QueryStatus status;

  /// The date and time when the query was submitted, in Unix epoch time.
  final DateTime submittedAt;

  /// The date and time when the query reached a terminal state, in Unix epoch
  /// time.
  final DateTime? completedAt;

  QuerySummary({
    required this.queryId,
    required this.status,
    required this.submittedAt,
    this.completedAt,
  });

  factory QuerySummary.fromJson(Map<String, dynamic> json) {
    return QuerySummary(
      queryId: (json['queryId'] as String?) ?? '',
      status: QueryStatus.fromString((json['status'] as String?) ?? ''),
      submittedAt: nonNullableTimeStampFromJson(json['submittedAt'] ?? 0),
      completedAt: timeStampFromJson(json['completedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final queryId = this.queryId;
    final status = this.status;
    final submittedAt = this.submittedAt;
    final completedAt = this.completedAt;
    return {
      'queryId': queryId,
      'status': status.value,
      'submittedAt': unixTimestampToJson(submittedAt),
      if (completedAt != null) 'completedAt': unixTimestampToJson(completedAt),
    };
  }
}

/// Contains project summary information.
///
/// @nodoc
class ProjectSummary {
  /// The ID of the project.
  final String id;

  /// The name of the project.
  final String name;

  /// The date the project was created, in Unix epoch time.
  final DateTime? creationDate;

  /// The project's description.
  final String? description;

  /// The date the project was last updated, in Unix epoch time.
  final DateTime? lastUpdateDate;

  ProjectSummary({
    required this.id,
    required this.name,
    this.creationDate,
    this.description,
    this.lastUpdateDate,
  });

  factory ProjectSummary.fromJson(Map<String, dynamic> json) {
    return ProjectSummary(
      id: (json['id'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      creationDate: timeStampFromJson(json['creationDate']),
      description: json['description'] as String?,
      lastUpdateDate: timeStampFromJson(json['lastUpdateDate']),
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    final name = this.name;
    final creationDate = this.creationDate;
    final description = this.description;
    final lastUpdateDate = this.lastUpdateDate;
    return {
      'id': id,
      'name': name,
      if (creationDate != null)
        'creationDate': unixTimestampToJson(creationDate),
      if (description != null) 'description': description,
      if (lastUpdateDate != null)
        'lastUpdateDate': unixTimestampToJson(lastUpdateDate),
    };
  }
}

/// Contains a portal summary.
///
/// @nodoc
class PortalSummary {
  /// The ID of the portal.
  final String id;

  /// The name of the portal.
  final String name;

  /// The URL for the IoT SiteWise Monitor portal. You can use this URL to access
  /// portals that use IAM Identity Center for authentication. For portals that
  /// use IAM for authentication, you must use the IoT SiteWise console to get a
  /// URL that you can use to access the portal.
  final String startUrl;
  final PortalStatus status;

  /// The date the portal was created, in Unix epoch time.
  final DateTime? creationDate;

  /// The portal's description.
  final String? description;

  /// The date the portal was last updated, in Unix epoch time.
  final DateTime? lastUpdateDate;

  /// Define the type of portal. The value for IoT SiteWise Monitor (Classic) is
  /// <code>SITEWISE_PORTAL_V1</code>. The value for IoT SiteWise Monitor
  /// (AI-aware) is <code>SITEWISE_PORTAL_V2</code>.
  final PortalType? portalType;

  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the service role that allows the portal's users to access your IoT
  /// SiteWise resources on your behalf. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/monitor-service-role.html">Using
  /// service roles for IoT SiteWise Monitor</a> in the <i>IoT SiteWise User
  /// Guide</i>.
  final String? roleArn;

  PortalSummary({
    required this.id,
    required this.name,
    required this.startUrl,
    required this.status,
    this.creationDate,
    this.description,
    this.lastUpdateDate,
    this.portalType,
    this.roleArn,
  });

  factory PortalSummary.fromJson(Map<String, dynamic> json) {
    return PortalSummary(
      id: (json['id'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      startUrl: (json['startUrl'] as String?) ?? '',
      status: PortalStatus.fromJson((json['status'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
      creationDate: timeStampFromJson(json['creationDate']),
      description: json['description'] as String?,
      lastUpdateDate: timeStampFromJson(json['lastUpdateDate']),
      portalType: (json['portalType'] as String?)?.let(PortalType.fromString),
      roleArn: json['roleArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    final name = this.name;
    final startUrl = this.startUrl;
    final status = this.status;
    final creationDate = this.creationDate;
    final description = this.description;
    final lastUpdateDate = this.lastUpdateDate;
    final portalType = this.portalType;
    final roleArn = this.roleArn;
    return {
      'id': id,
      'name': name,
      'startUrl': startUrl,
      'status': status,
      if (creationDate != null)
        'creationDate': unixTimestampToJson(creationDate),
      if (description != null) 'description': description,
      if (lastUpdateDate != null)
        'lastUpdateDate': unixTimestampToJson(lastUpdateDate),
      if (portalType != null) 'portalType': portalType.value,
      if (roleArn != null) 'roleArn': roleArn,
    };
  }
}

/// Contains summary information about a pipeline.
///
/// @nodoc
class PipelineSummary {
  /// The time the pipeline was created, in Unix epoch time.
  final DateTime createdAt;

  /// The ARN of the pipeline.
  final String pipelineArn;

  /// The name of the pipeline.
  final String pipelineName;

  /// The current lifecycle status of the pipeline.
  final ResourceStatus status;

  /// The time the pipeline was last updated, in Unix epoch time.
  final DateTime updatedAt;

  /// The version of the pipeline.
  final String version;

  /// The description of the pipeline.
  final String? description;

  PipelineSummary({
    required this.createdAt,
    required this.pipelineArn,
    required this.pipelineName,
    required this.status,
    required this.updatedAt,
    required this.version,
    this.description,
  });

  factory PipelineSummary.fromJson(Map<String, dynamic> json) {
    return PipelineSummary(
      createdAt: nonNullableTimeStampFromJson(json['createdAt'] ?? 0),
      pipelineArn: (json['pipelineArn'] as String?) ?? '',
      pipelineName: (json['pipelineName'] as String?) ?? '',
      status: ResourceStatus.fromJson(
          (json['status'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      updatedAt: nonNullableTimeStampFromJson(json['updatedAt'] ?? 0),
      version: (json['version'] as String?) ?? '',
      description: json['description'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final createdAt = this.createdAt;
    final pipelineArn = this.pipelineArn;
    final pipelineName = this.pipelineName;
    final status = this.status;
    final updatedAt = this.updatedAt;
    final version = this.version;
    final description = this.description;
    return {
      'createdAt': unixTimestampToJson(createdAt),
      'pipelineArn': pipelineArn,
      'pipelineName': pipelineName,
      'status': status,
      'updatedAt': unixTimestampToJson(updatedAt),
      'version': version,
      if (description != null) 'description': description,
    };
  }
}

/// Contains summary information about a pipeline execution.
///
/// @nodoc
class PipelineExecutionSummary {
  /// The unique identifier of the pipeline execution.
  final String pipelineExecutionId;

  /// The pipeline version this execution ran against.
  final String pipelineVersion;

  /// The current execution status of the pipeline.
  final PipelineExecutionStatus status;

  /// The time the pipeline execution completed, in Unix epoch time.
  final DateTime? endTime;

  /// Scheduling priority for the execution. When not specified, defaults to
  /// lowest priority.
  final int? executionPriority;

  /// The time the pipeline execution started, in Unix epoch time.
  final DateTime? startTime;

  PipelineExecutionSummary({
    required this.pipelineExecutionId,
    required this.pipelineVersion,
    required this.status,
    this.endTime,
    this.executionPriority,
    this.startTime,
  });

  factory PipelineExecutionSummary.fromJson(Map<String, dynamic> json) {
    return PipelineExecutionSummary(
      pipelineExecutionId: (json['pipelineExecutionId'] as String?) ?? '',
      pipelineVersion: (json['pipelineVersion'] as String?) ?? '',
      status: PipelineExecutionStatus.fromJson(
          (json['status'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      endTime: timeStampFromJson(json['endTime']),
      executionPriority: json['executionPriority'] as int?,
      startTime: timeStampFromJson(json['startTime']),
    );
  }

  Map<String, dynamic> toJson() {
    final pipelineExecutionId = this.pipelineExecutionId;
    final pipelineVersion = this.pipelineVersion;
    final status = this.status;
    final endTime = this.endTime;
    final executionPriority = this.executionPriority;
    final startTime = this.startTime;
    return {
      'pipelineExecutionId': pipelineExecutionId,
      'pipelineVersion': pipelineVersion,
      'status': status,
      if (endTime != null) 'endTime': unixTimestampToJson(endTime),
      if (executionPriority != null) 'executionPriority': executionPriority,
      if (startTime != null) 'startTime': unixTimestampToJson(startTime),
    };
  }
}

/// Current execution status of a pipeline.
///
/// @nodoc
class PipelineExecutionStatus {
  /// Current state of the pipeline execution.
  final PipelineExecutionState state;

  /// Additional information about the execution outcome. Populated when the
  /// execution has terminated (failed or cancelled).
  final PipelineExecutionStateDetails? stateDetails;

  PipelineExecutionStatus({
    required this.state,
    this.stateDetails,
  });

  factory PipelineExecutionStatus.fromJson(Map<String, dynamic> json) {
    return PipelineExecutionStatus(
      state:
          PipelineExecutionState.fromString((json['state'] as String?) ?? ''),
      stateDetails: json['stateDetails'] != null
          ? PipelineExecutionStateDetails.fromJson(
              json['stateDetails'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final state = this.state;
    final stateDetails = this.stateDetails;
    return {
      'state': state.value,
      if (stateDetails != null) 'stateDetails': stateDetails,
    };
  }
}

/// The state of a pipeline execution.
///
/// @nodoc
class PipelineExecutionState {
  static const notStarted = PipelineExecutionState._('NOT_STARTED');
  static const running = PipelineExecutionState._('RUNNING');
  static const succeeded = PipelineExecutionState._('SUCCEEDED');
  static const failed = PipelineExecutionState._('FAILED');
  static const cancelling = PipelineExecutionState._('CANCELLING');
  static const cancelled = PipelineExecutionState._('CANCELLED');

  final String value;

  const PipelineExecutionState._(this.value);

  static const values = [
    notStarted,
    running,
    succeeded,
    failed,
    cancelling,
    cancelled
  ];

  static PipelineExecutionState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PipelineExecutionState._(value));

  @override
  bool operator ==(other) =>
      other is PipelineExecutionState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Additional information about the current execution status. Populated when
/// the execution has terminated.
///
/// @nodoc
class PipelineExecutionStateDetails {
  /// Human-readable description of the outcome. For a failed execution, this
  /// describes why it failed; for a cancelled execution, this is the reason you
  /// supplied when calling CancelPipelineExecution.
  final String message;

  /// Classification of the failure. Present when the execution failed.
  final PipelineErrorCode? code;

  /// Per-step error entries to help diagnose a failed execution. Present when the
  /// execution failed.
  final List<DetailedPipelineError>? details;

  PipelineExecutionStateDetails({
    required this.message,
    this.code,
    this.details,
  });

  factory PipelineExecutionStateDetails.fromJson(Map<String, dynamic> json) {
    return PipelineExecutionStateDetails(
      message: (json['message'] as String?) ?? '',
      code: (json['code'] as String?)?.let(PipelineErrorCode.fromString),
      details: (json['details'] as List?)
          ?.nonNulls
          .map((e) => DetailedPipelineError.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final message = this.message;
    final code = this.code;
    final details = this.details;
    return {
      'message': message,
      if (code != null) 'code': code.value,
      if (details != null) 'details': details,
    };
  }
}

/// Classification of a pipeline execution failure.
///
/// @nodoc
class PipelineErrorCode {
  static const validationError = PipelineErrorCode._('VALIDATION_ERROR');
  static const internalFailure = PipelineErrorCode._('INTERNAL_FAILURE');
  static const executionError = PipelineErrorCode._('EXECUTION_ERROR');
  static const timedOut = PipelineErrorCode._('TIMED_OUT');

  final String value;

  const PipelineErrorCode._(this.value);

  static const values = [
    validationError,
    internalFailure,
    executionError,
    timedOut
  ];

  static PipelineErrorCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => PipelineErrorCode._(value));

  @override
  bool operator ==(other) => other is PipelineErrorCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains a detailed error entry for granular troubleshooting of pipeline
/// failures.
///
/// @nodoc
class DetailedPipelineError {
  /// The error code.
  final DetailedPipelineErrorCode code;

  /// The associated error message.
  final String message;

  DetailedPipelineError({
    required this.code,
    required this.message,
  });

  factory DetailedPipelineError.fromJson(Map<String, dynamic> json) {
    return DetailedPipelineError(
      code:
          DetailedPipelineErrorCode.fromString((json['code'] as String?) ?? ''),
      message: (json['message'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final code = this.code;
    final message = this.message;
    return {
      'code': code.value,
      'message': message,
    };
  }
}

/// The error code for a detailed pipeline error entry.
///
/// @nodoc
class DetailedPipelineErrorCode {
  static const validationError =
      DetailedPipelineErrorCode._('VALIDATION_ERROR');
  static const internalFailure =
      DetailedPipelineErrorCode._('INTERNAL_FAILURE');
  static const executionError = DetailedPipelineErrorCode._('EXECUTION_ERROR');
  static const timedOut = DetailedPipelineErrorCode._('TIMED_OUT');

  final String value;

  const DetailedPipelineErrorCode._(this.value);

  static const values = [
    validationError,
    internalFailure,
    executionError,
    timedOut
  ];

  static DetailedPipelineErrorCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DetailedPipelineErrorCode._(value));

  @override
  bool operator ==(other) =>
      other is DetailedPipelineErrorCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains summary information about an interface relationship, which defines
/// how an interface is applied to an asset model. This summary provides the
/// essential identifiers needed to retrieve detailed information about the
/// relationship.
///
/// @nodoc
class InterfaceRelationshipSummary {
  /// The ID of the asset model that has the interface applied to it.
  final String id;

  InterfaceRelationshipSummary({
    required this.id,
  });

  factory InterfaceRelationshipSummary.fromJson(Map<String, dynamic> json) {
    return InterfaceRelationshipSummary(
      id: (json['id'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    return {
      'id': id,
    };
  }
}

/// Contains a summary of a gateway.
///
/// @nodoc
class GatewaySummary {
  /// The date the gateway was created, in Unix epoch time.
  final DateTime creationDate;

  /// The ID of the gateway device.
  final String gatewayId;

  /// The name of the gateway.
  final String gatewayName;

  /// The date the gateway was last updated, in Unix epoch time.
  final DateTime lastUpdateDate;

  /// A list of gateway capability summaries that each contain a namespace and
  /// status. Each gateway capability defines data sources for the gateway. To
  /// retrieve a capability configuration's definition, use <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_DescribeGatewayCapabilityConfiguration.html">DescribeGatewayCapabilityConfiguration</a>.
  final List<GatewayCapabilitySummary>? gatewayCapabilitySummaries;
  final GatewayPlatform? gatewayPlatform;

  /// The version of the gateway. A value of <code>3</code> indicates an
  /// MQTT-enabled, V3 gateway, while <code>2</code> indicates a Classic streams,
  /// V2 gateway.
  final String? gatewayVersion;

  GatewaySummary({
    required this.creationDate,
    required this.gatewayId,
    required this.gatewayName,
    required this.lastUpdateDate,
    this.gatewayCapabilitySummaries,
    this.gatewayPlatform,
    this.gatewayVersion,
  });

  factory GatewaySummary.fromJson(Map<String, dynamic> json) {
    return GatewaySummary(
      creationDate: nonNullableTimeStampFromJson(json['creationDate'] ?? 0),
      gatewayId: (json['gatewayId'] as String?) ?? '',
      gatewayName: (json['gatewayName'] as String?) ?? '',
      lastUpdateDate: nonNullableTimeStampFromJson(json['lastUpdateDate'] ?? 0),
      gatewayCapabilitySummaries: (json['gatewayCapabilitySummaries'] as List?)
          ?.nonNulls
          .map((e) =>
              GatewayCapabilitySummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      gatewayPlatform: json['gatewayPlatform'] != null
          ? GatewayPlatform.fromJson(
              json['gatewayPlatform'] as Map<String, dynamic>)
          : null,
      gatewayVersion: json['gatewayVersion'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final creationDate = this.creationDate;
    final gatewayId = this.gatewayId;
    final gatewayName = this.gatewayName;
    final lastUpdateDate = this.lastUpdateDate;
    final gatewayCapabilitySummaries = this.gatewayCapabilitySummaries;
    final gatewayPlatform = this.gatewayPlatform;
    final gatewayVersion = this.gatewayVersion;
    return {
      'creationDate': unixTimestampToJson(creationDate),
      'gatewayId': gatewayId,
      'gatewayName': gatewayName,
      'lastUpdateDate': unixTimestampToJson(lastUpdateDate),
      if (gatewayCapabilitySummaries != null)
        'gatewayCapabilitySummaries': gatewayCapabilitySummaries,
      if (gatewayPlatform != null) 'gatewayPlatform': gatewayPlatform,
      if (gatewayVersion != null) 'gatewayVersion': gatewayVersion,
    };
  }
}

/// The gateway's platform configuration. You can only specify one platform type
/// in a gateway.
///
/// (Legacy only) For Greengrass V1 gateways, specify the
/// <code>greengrass</code> parameter with a valid Greengrass group ARN.
///
/// For Greengrass V2 gateways, specify the <code>greengrassV2</code> parameter
/// with a valid core device thing name. If creating a V3 gateway
/// (<code>gatewayVersion=3</code>), you must also specify the
/// <code>coreDeviceOperatingSystem</code>.
///
/// For Siemens Industrial Edge gateways, specify the <code>siemensIE</code>
/// parameter with a valid IoT Core thing name.
///
/// @nodoc
class GatewayPlatform {
  /// A gateway that runs on IoT Greengrass.
  final Greengrass? greengrass;

  /// A gateway that runs on IoT Greengrass V2.
  final GreengrassV2? greengrassV2;

  /// A SiteWise Edge gateway that runs on a Siemens Industrial Edge Device.
  final SiemensIE? siemensIE;

  GatewayPlatform({
    this.greengrass,
    this.greengrassV2,
    this.siemensIE,
  });

  factory GatewayPlatform.fromJson(Map<String, dynamic> json) {
    return GatewayPlatform(
      greengrass: json['greengrass'] != null
          ? Greengrass.fromJson(json['greengrass'] as Map<String, dynamic>)
          : null,
      greengrassV2: json['greengrassV2'] != null
          ? GreengrassV2.fromJson(json['greengrassV2'] as Map<String, dynamic>)
          : null,
      siemensIE: json['siemensIE'] != null
          ? SiemensIE.fromJson(json['siemensIE'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final greengrass = this.greengrass;
    final greengrassV2 = this.greengrassV2;
    final siemensIE = this.siemensIE;
    return {
      if (greengrass != null) 'greengrass': greengrass,
      if (greengrassV2 != null) 'greengrassV2': greengrassV2,
      if (siemensIE != null) 'siemensIE': siemensIE,
    };
  }
}

/// Contains a summary of a gateway capability configuration.
///
/// @nodoc
class GatewayCapabilitySummary {
  /// The namespace of the capability configuration. For example, if you configure
  /// OPC UA sources for an MQTT-enabled gateway, your OPC-UA capability
  /// configuration has the namespace <code>iotsitewise:opcuacollector:3</code>.
  final String capabilityNamespace;

  /// The synchronization status of the gateway capability configuration. The sync
  /// status can be one of the following:
  ///
  /// <ul>
  /// <li>
  /// <code>IN_SYNC</code> - The gateway is running with the latest configuration.
  /// </li>
  /// <li>
  /// <code>OUT_OF_SYNC</code> - The gateway hasn't received the latest
  /// configuration.
  /// </li>
  /// <li>
  /// <code>SYNC_FAILED</code> - The gateway rejected the latest configuration.
  /// </li>
  /// <li>
  /// <code>UNKNOWN</code> - The gateway hasn't reported its sync status.
  /// </li>
  /// <li>
  /// <code>NOT_APPLICABLE</code> - The gateway doesn't support this capability.
  /// This is most common when integrating partner data sources, because the data
  /// integration is handled externally by the partner.
  /// </li>
  /// </ul>
  final CapabilitySyncStatus capabilitySyncStatus;

  GatewayCapabilitySummary({
    required this.capabilityNamespace,
    required this.capabilitySyncStatus,
  });

  factory GatewayCapabilitySummary.fromJson(Map<String, dynamic> json) {
    return GatewayCapabilitySummary(
      capabilityNamespace: (json['capabilityNamespace'] as String?) ?? '',
      capabilitySyncStatus: CapabilitySyncStatus.fromString(
          (json['capabilitySyncStatus'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final capabilityNamespace = this.capabilityNamespace;
    final capabilitySyncStatus = this.capabilitySyncStatus;
    return {
      'capabilityNamespace': capabilityNamespace,
      'capabilitySyncStatus': capabilitySyncStatus.value,
    };
  }
}

/// Contains details for a gateway that runs on IoT Greengrass. To create a
/// gateway that runs on IoT Greengrass, you must add the IoT SiteWise connector
/// to a Greengrass group and deploy it. Your Greengrass group must also have
/// permissions to upload data to IoT SiteWise. For more information, see <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/gateway-connector.html">Ingesting
/// data using a gateway</a> in the <i>IoT SiteWise User Guide</i>.
///
/// @nodoc
class Greengrass {
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the Greengrass group. For more information about how to find a group's
  /// ARN, see <a
  /// href="https://docs.aws.amazon.com/greengrass/v1/apireference/listgroups-get.html">ListGroups</a>
  /// and <a
  /// href="https://docs.aws.amazon.com/greengrass/v1/apireference/getgroup-get.html">GetGroup</a>
  /// in the <i>IoT Greengrass V1 API Reference</i>.
  final String groupArn;

  Greengrass({
    required this.groupArn,
  });

  factory Greengrass.fromJson(Map<String, dynamic> json) {
    return Greengrass(
      groupArn: (json['groupArn'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final groupArn = this.groupArn;
    return {
      'groupArn': groupArn,
    };
  }
}

/// Contains details for a gateway that runs on IoT Greengrass V2. To create a
/// gateway that runs on IoT Greengrass V2, you must deploy the IoT SiteWise
/// Edge component to your gateway device. Your <a
/// href="https://docs.aws.amazon.com/greengrass/v2/developerguide/device-service-role.html">Greengrass
/// device role</a> must use the <code>AWSIoTSiteWiseEdgeAccess</code> policy.
/// For more information, see <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/sw-gateways.html">Using
/// IoT SiteWise at the edge</a> in the <i>IoT SiteWise User Guide</i>.
///
/// @nodoc
class GreengrassV2 {
  /// The name of the IoT thing for your IoT Greengrass V2 core device.
  final String coreDeviceThingName;

  /// The operating system of the core device in IoT Greengrass V2. Specifying the
  /// operating system is required for MQTT-enabled, V3 gateways
  /// (<code>gatewayVersion</code> <code>3</code>) and not applicable for Classic
  /// stream, V2 gateways (<code>gatewayVersion</code> <code>2</code>).
  final CoreDeviceOperatingSystem? coreDeviceOperatingSystem;

  GreengrassV2({
    required this.coreDeviceThingName,
    this.coreDeviceOperatingSystem,
  });

  factory GreengrassV2.fromJson(Map<String, dynamic> json) {
    return GreengrassV2(
      coreDeviceThingName: (json['coreDeviceThingName'] as String?) ?? '',
      coreDeviceOperatingSystem: (json['coreDeviceOperatingSystem'] as String?)
          ?.let(CoreDeviceOperatingSystem.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final coreDeviceThingName = this.coreDeviceThingName;
    final coreDeviceOperatingSystem = this.coreDeviceOperatingSystem;
    return {
      'coreDeviceThingName': coreDeviceThingName,
      if (coreDeviceOperatingSystem != null)
        'coreDeviceOperatingSystem': coreDeviceOperatingSystem.value,
    };
  }
}

/// Contains details for a SiteWise Edge gateway that runs on a Siemens
/// Industrial Edge Device.
///
/// @nodoc
class SiemensIE {
  /// The name of the IoT Thing for your SiteWise Edge gateway.
  final String iotCoreThingName;

  SiemensIE({
    required this.iotCoreThingName,
  });

  factory SiemensIE.fromJson(Map<String, dynamic> json) {
    return SiemensIE(
      iotCoreThingName: (json['iotCoreThingName'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final iotCoreThingName = this.iotCoreThingName;
    return {
      'iotCoreThingName': iotCoreThingName,
    };
  }
}

/// @nodoc
class CoreDeviceOperatingSystem {
  static const linuxAarch64 = CoreDeviceOperatingSystem._('LINUX_AARCH64');
  static const linuxAmd64 = CoreDeviceOperatingSystem._('LINUX_AMD64');
  static const windowsAmd64 = CoreDeviceOperatingSystem._('WINDOWS_AMD64');

  final String value;

  const CoreDeviceOperatingSystem._(this.value);

  static const values = [linuxAarch64, linuxAmd64, windowsAmd64];

  static CoreDeviceOperatingSystem fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => CoreDeviceOperatingSystem._(value));

  @override
  bool operator ==(other) =>
      other is CoreDeviceOperatingSystem && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains the execution summary of the computation model.
///
/// @nodoc
class ExecutionSummary {
  /// The ID of the execution.
  final String executionId;

  /// The time the process started.
  final DateTime executionStartTime;

  /// The status of the execution process.
  final ExecutionStatus executionStatus;
  final TargetResource targetResource;

  /// The version of the target resource.
  final String targetResourceVersion;

  /// The type of action exectued.
  final String? actionType;

  /// The time the process ended.
  final DateTime? executionEndTime;

  /// The execution entity version associated with the summary.
  final String? executionEntityVersion;

  /// The detailed resource this execution resolves to.
  final ResolveTo? resolveTo;

  ExecutionSummary({
    required this.executionId,
    required this.executionStartTime,
    required this.executionStatus,
    required this.targetResource,
    required this.targetResourceVersion,
    this.actionType,
    this.executionEndTime,
    this.executionEntityVersion,
    this.resolveTo,
  });

  factory ExecutionSummary.fromJson(Map<String, dynamic> json) {
    return ExecutionSummary(
      executionId: (json['executionId'] as String?) ?? '',
      executionStartTime:
          nonNullableTimeStampFromJson(json['executionStartTime'] ?? 0),
      executionStatus: ExecutionStatus.fromJson(
          (json['executionStatus'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      targetResource: TargetResource.fromJson(
          (json['targetResource'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      targetResourceVersion: (json['targetResourceVersion'] as String?) ?? '',
      actionType: json['actionType'] as String?,
      executionEndTime: timeStampFromJson(json['executionEndTime']),
      executionEntityVersion: json['executionEntityVersion'] as String?,
      resolveTo: json['resolveTo'] != null
          ? ResolveTo.fromJson(json['resolveTo'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final executionId = this.executionId;
    final executionStartTime = this.executionStartTime;
    final executionStatus = this.executionStatus;
    final targetResource = this.targetResource;
    final targetResourceVersion = this.targetResourceVersion;
    final actionType = this.actionType;
    final executionEndTime = this.executionEndTime;
    final executionEntityVersion = this.executionEntityVersion;
    final resolveTo = this.resolveTo;
    return {
      'executionId': executionId,
      'executionStartTime': unixTimestampToJson(executionStartTime),
      'executionStatus': executionStatus,
      'targetResource': targetResource,
      'targetResourceVersion': targetResourceVersion,
      if (actionType != null) 'actionType': actionType,
      if (executionEndTime != null)
        'executionEndTime': unixTimestampToJson(executionEndTime),
      if (executionEntityVersion != null)
        'executionEntityVersion': executionEntityVersion,
      if (resolveTo != null) 'resolveTo': resolveTo,
    };
  }
}

/// The resource the action will be taken on. This can include asset-based
/// resources and computation model resources.
///
/// @nodoc
class TargetResource {
  /// The ID of the asset, in UUID format.
  final String? assetId;

  /// The ID of the computation model.
  final String? computationModelId;

  TargetResource({
    this.assetId,
    this.computationModelId,
  });

  factory TargetResource.fromJson(Map<String, dynamic> json) {
    return TargetResource(
      assetId: json['assetId'] as String?,
      computationModelId: json['computationModelId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final assetId = this.assetId;
    final computationModelId = this.computationModelId;
    return {
      if (assetId != null) 'assetId': assetId,
      if (computationModelId != null) 'computationModelId': computationModelId,
    };
  }
}

/// The detailed resource this execution summary resolves to.
///
/// @nodoc
class ResolveTo {
  /// The ID of the asset that the resource resolves to.
  final String assetId;

  ResolveTo({
    required this.assetId,
  });

  factory ResolveTo.fromJson(Map<String, dynamic> json) {
    return ResolveTo(
      assetId: (json['assetId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final assetId = this.assetId;
    return {
      'assetId': assetId,
    };
  }
}

/// The status of the execution.
///
/// @nodoc
class ExecutionStatus {
  /// The current state of the computation model.
  final ExecutionState state;

  ExecutionStatus({
    required this.state,
  });

  factory ExecutionStatus.fromJson(Map<String, dynamic> json) {
    return ExecutionStatus(
      state: ExecutionState.fromString((json['state'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final state = this.state;
    return {
      'state': state.value,
    };
  }
}

/// @nodoc
class ExecutionState {
  static const running = ExecutionState._('RUNNING');
  static const completed = ExecutionState._('COMPLETED');
  static const failed = ExecutionState._('FAILED');

  final String value;

  const ExecutionState._(this.value);

  static const values = [running, completed, failed];

  static ExecutionState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ExecutionState._(value));

  @override
  bool operator ==(other) => other is ExecutionState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class TargetResourceType {
  static const asset = TargetResourceType._('ASSET');
  static const computationModel = TargetResourceType._('COMPUTATION_MODEL');

  final String value;

  const TargetResourceType._(this.value);

  static const values = [asset, computationModel];

  static TargetResourceType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TargetResourceType._(value));

  @override
  bool operator ==(other) =>
      other is TargetResourceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ResolveToResourceType {
  static const asset = ResolveToResourceType._('ASSET');

  final String value;

  const ResolveToResourceType._(this.value);

  static const values = [asset];

  static ResolveToResourceType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ResolveToResourceType._(value));

  @override
  bool operator ==(other) =>
      other is ResolveToResourceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Summary information for an enrichment job returned by ListEnrichmentJobs.
/// This lightweight representation includes identifiers, status, and key
/// metadata without the full job configuration.
///
/// Use DescribeEnrichmentJob to retrieve:
///
/// <ul>
/// <li>Complete job configuration (trim settings, full parameters)</li>
/// <li>Detailed timestamps (completedAt, cancelledAt)</li>
/// <li>Failure messages for failed jobs</li>
/// </ul>
/// The summary is optimized for display in lists and dashboards, providing
/// enough information to identify and filter jobs without the overhead of full
/// configuration details.
///
/// @nodoc
class EnrichmentJobSummary {
  /// Timestamp when the job was created in ISO 8601 format.
  final DateTime createdAt;

  /// The dataset being enriched. Useful for filtering and identifying jobs
  /// without fetching the full configuration. This allows you to quickly find all
  /// jobs related to a specific dataset.
  final String datasetId;

  /// Unique identifier for the enrichment job.
  final String jobId;

  /// The type of enrichment job. Currently EVENT_DETECTION is the only supported
  /// type.
  final JobType jobType;

  /// Current status of the job: PENDING, RUNNING, COMPLETED, FAILED, TIMED_OUT,
  /// or CANCELLED. Use this to quickly identify active jobs or jobs requiring
  /// attention.
  final EnrichmentJobStatus status;

  /// The name of the IoT SiteWise workspace containing this job.
  final String workspaceName;

  /// The property alias (human-readable sensor name) of the time series being
  /// enriched. Present when the job was created using a propertyAlias. Use this
  /// to identify which sensor the job analyzes.
  final String? propertyAlias;

  /// The system identifier of the time series being enriched. Present when the
  /// job was created using a timeSeriesId. Use this to identify which time series
  /// the job analyzes.
  final String? timeSeriesId;

  /// Timestamp of the last job status change in ISO 8601 format. Use this to
  /// track recent activity and identify stale jobs. For active jobs, this shows
  /// the last time the job transitioned to a new status.
  final DateTime? updatedAt;

  EnrichmentJobSummary({
    required this.createdAt,
    required this.datasetId,
    required this.jobId,
    required this.jobType,
    required this.status,
    required this.workspaceName,
    this.propertyAlias,
    this.timeSeriesId,
    this.updatedAt,
  });

  factory EnrichmentJobSummary.fromJson(Map<String, dynamic> json) {
    return EnrichmentJobSummary(
      createdAt: nonNullableTimeStampFromJson(json['createdAt'] ?? 0),
      datasetId: (json['datasetId'] as String?) ?? '',
      jobId: (json['jobId'] as String?) ?? '',
      jobType: JobType.fromString((json['jobType'] as String?) ?? ''),
      status: EnrichmentJobStatus.fromString((json['status'] as String?) ?? ''),
      workspaceName: (json['workspaceName'] as String?) ?? '',
      propertyAlias: json['propertyAlias'] as String?,
      timeSeriesId: json['timeSeriesId'] as String?,
      updatedAt: timeStampFromJson(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final createdAt = this.createdAt;
    final datasetId = this.datasetId;
    final jobId = this.jobId;
    final jobType = this.jobType;
    final status = this.status;
    final workspaceName = this.workspaceName;
    final propertyAlias = this.propertyAlias;
    final timeSeriesId = this.timeSeriesId;
    final updatedAt = this.updatedAt;
    return {
      'createdAt': unixTimestampToJson(createdAt),
      'datasetId': datasetId,
      'jobId': jobId,
      'jobType': jobType.value,
      'status': status.value,
      'workspaceName': workspaceName,
      if (propertyAlias != null) 'propertyAlias': propertyAlias,
      if (timeSeriesId != null) 'timeSeriesId': timeSeriesId,
      if (updatedAt != null) 'updatedAt': unixTimestampToJson(updatedAt),
    };
  }
}

/// Status of an enrichment job throughout its lifecycle.
///
/// Status progression: PENDING → RUNNING → {COMPLETED, FAILED, TIMED_OUT,
/// CANCELLED}
///
/// <ul>
/// <li>PENDING: Job has been accepted and is waiting to start processing</li>
/// <li>RUNNING: Job is actively processing video data to generate
/// embeddings</li>
/// <li>COMPLETED: Job finished successfully; embeddings are available in IoT
/// SiteWise</li>
/// <li>FAILED: Job encountered an error during processing</li>
/// <li>TIMED_OUT: Job exceeded the maximum processing time limit</li>
/// <li>CANCELLED: Job was cancelled via CancelEnrichmentJob</li>
/// </ul>
/// Terminal states (job will not change status): COMPLETED, FAILED, TIMED_OUT,
/// CANCELLED
///
/// @nodoc
class EnrichmentJobStatus {
  static const pending = EnrichmentJobStatus._('PENDING');
  static const running = EnrichmentJobStatus._('RUNNING');
  static const completed = EnrichmentJobStatus._('COMPLETED');
  static const failed = EnrichmentJobStatus._('FAILED');
  static const timedOut = EnrichmentJobStatus._('TIMED_OUT');
  static const cancelled = EnrichmentJobStatus._('CANCELLED');

  final String value;

  const EnrichmentJobStatus._(this.value);

  static const values = [
    pending,
    running,
    completed,
    failed,
    timedOut,
    cancelled
  ];

  static EnrichmentJobStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => EnrichmentJobStatus._(value));

  @override
  bool operator ==(other) =>
      other is EnrichmentJobStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The type of enrichment job, derived from the job configuration union member
///
/// @nodoc
class JobType {
  static const eventDetection = JobType._('EVENT_DETECTION');

  final String value;

  const JobType._(this.value);

  static const values = [eventDetection];

  static JobType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => JobType._(value));

  @override
  bool operator ==(other) => other is JobType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The summary details for the dataset.
///
/// @nodoc
class DatasetSummary {
  /// The <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html">ARN</a>
  /// of the dataset. The format is
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:dataset/${DatasetId}</code>.
  final String arn;

  /// The dataset creation date, in Unix epoch time.
  final DateTime creationDate;

  /// A description about the dataset, and its functionality.
  final String description;

  /// The ID of the dataset.
  final String id;

  /// The date the dataset was last updated, in Unix epoch time.
  final DateTime lastUpdateDate;

  /// The name of the dataset.
  final String name;

  /// The status of the dataset. This contains the state and any error messages.
  /// The state is <code>ACTIVE</code> when ready to use.
  final DatasetStatus status;

  /// The type of dataset: a session dataset, a curated dataset, or a connection
  /// to an external datasource.
  final DatasetTypeEnum? datasetType;

  /// The enrichment status of the dataset.
  final DatasetEnrichment? enrichmentStatus;

  /// The data source type of the dataset.
  final DatasetSourceType? sourceType;

  DatasetSummary({
    required this.arn,
    required this.creationDate,
    required this.description,
    required this.id,
    required this.lastUpdateDate,
    required this.name,
    required this.status,
    this.datasetType,
    this.enrichmentStatus,
    this.sourceType,
  });

  factory DatasetSummary.fromJson(Map<String, dynamic> json) {
    return DatasetSummary(
      arn: (json['arn'] as String?) ?? '',
      creationDate: nonNullableTimeStampFromJson(json['creationDate'] ?? 0),
      description: (json['description'] as String?) ?? '',
      id: (json['id'] as String?) ?? '',
      lastUpdateDate: nonNullableTimeStampFromJson(json['lastUpdateDate'] ?? 0),
      name: (json['name'] as String?) ?? '',
      status: DatasetStatus.fromJson(
          (json['status'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      datasetType:
          (json['datasetType'] as String?)?.let(DatasetTypeEnum.fromString),
      enrichmentStatus: json['enrichmentStatus'] != null
          ? DatasetEnrichment.fromJson(
              json['enrichmentStatus'] as Map<String, dynamic>)
          : null,
      sourceType:
          (json['sourceType'] as String?)?.let(DatasetSourceType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final creationDate = this.creationDate;
    final description = this.description;
    final id = this.id;
    final lastUpdateDate = this.lastUpdateDate;
    final name = this.name;
    final status = this.status;
    final datasetType = this.datasetType;
    final enrichmentStatus = this.enrichmentStatus;
    final sourceType = this.sourceType;
    return {
      'arn': arn,
      'creationDate': unixTimestampToJson(creationDate),
      'description': description,
      'id': id,
      'lastUpdateDate': unixTimestampToJson(lastUpdateDate),
      'name': name,
      'status': status,
      if (datasetType != null) 'datasetType': datasetType.value,
      if (enrichmentStatus != null) 'enrichmentStatus': enrichmentStatus,
      if (sourceType != null) 'sourceType': sourceType.value,
    };
  }
}

/// @nodoc
class DatasetTypeEnum {
  static const session = DatasetTypeEnum._('SESSION');
  static const curated = DatasetTypeEnum._('CURATED');
  static const external = DatasetTypeEnum._('EXTERNAL');

  final String value;

  const DatasetTypeEnum._(this.value);

  static const values = [session, curated, external];

  static DatasetTypeEnum fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DatasetTypeEnum._(value));

  @override
  bool operator ==(other) => other is DatasetTypeEnum && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains the enrichment status information for a dataset across data types.
///
/// @nodoc
class DatasetEnrichment {
  /// The enrichment status for video data in the dataset.
  final DatasetEnrichmentEntry? video;

  DatasetEnrichment({
    this.video,
  });

  factory DatasetEnrichment.fromJson(Map<String, dynamic> json) {
    return DatasetEnrichment(
      video: json['video'] != null
          ? DatasetEnrichmentEntry.fromJson(
              json['video'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final video = this.video;
    return {
      if (video != null) 'video': video,
    };
  }
}

/// Contains enrichment status information for a specific data type in a
/// dataset.
///
/// @nodoc
class DatasetEnrichmentEntry {
  /// The enrichment status of the data type in the dataset.
  final DatasetEnrichmentStatus status;

  /// The date the data was last enriched, in Unix epoch time.
  final DateTime? lastEnrichedAt;

  DatasetEnrichmentEntry({
    required this.status,
    this.lastEnrichedAt,
  });

  factory DatasetEnrichmentEntry.fromJson(Map<String, dynamic> json) {
    return DatasetEnrichmentEntry(
      status:
          DatasetEnrichmentStatus.fromString((json['status'] as String?) ?? ''),
      lastEnrichedAt: timeStampFromJson(json['lastEnrichedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    final lastEnrichedAt = this.lastEnrichedAt;
    return {
      'status': status.value,
      if (lastEnrichedAt != null)
        'lastEnrichedAt': unixTimestampToJson(lastEnrichedAt),
    };
  }
}

/// @nodoc
class DatasetEnrichmentStatus {
  static const fullyEnriched = DatasetEnrichmentStatus._('FULLY_ENRICHED');
  static const partiallyEnriched =
      DatasetEnrichmentStatus._('PARTIALLY_ENRICHED');
  static const notEnriched = DatasetEnrichmentStatus._('NOT_ENRICHED');

  final String value;

  const DatasetEnrichmentStatus._(this.value);

  static const values = [fullyEnriched, partiallyEnriched, notEnriched];

  static DatasetEnrichmentStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DatasetEnrichmentStatus._(value));

  @override
  bool operator ==(other) =>
      other is DatasetEnrichmentStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains summary information about a dataset export job.
///
/// @nodoc
class ExportJobSummary {
  /// The S3 URI where output clips are written.
  final String destinationS3Uri;

  /// The unique identifier for the dataset export job.
  final String jobId;

  /// The timestamp when the job started processing.
  final DateTime startedAt;

  /// The current status of the dataset export job.
  final DatasetExportJobStatus status;

  /// The timestamp when the job completed, or null if the job is still running.
  final DateTime? completedAt;

  ExportJobSummary({
    required this.destinationS3Uri,
    required this.jobId,
    required this.startedAt,
    required this.status,
    this.completedAt,
  });

  factory ExportJobSummary.fromJson(Map<String, dynamic> json) {
    return ExportJobSummary(
      destinationS3Uri: (json['destinationS3Uri'] as String?) ?? '',
      jobId: (json['jobId'] as String?) ?? '',
      startedAt: nonNullableTimeStampFromJson(json['startedAt'] ?? 0),
      status:
          DatasetExportJobStatus.fromString((json['status'] as String?) ?? ''),
      completedAt: timeStampFromJson(json['completedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final destinationS3Uri = this.destinationS3Uri;
    final jobId = this.jobId;
    final startedAt = this.startedAt;
    final status = this.status;
    final completedAt = this.completedAt;
    return {
      'destinationS3Uri': destinationS3Uri,
      'jobId': jobId,
      'startedAt': unixTimestampToJson(startedAt),
      'status': status.value,
      if (completedAt != null) 'completedAt': unixTimestampToJson(completedAt),
    };
  }
}

/// The status of a dataset export job.
///
/// @nodoc
class DatasetExportJobStatus {
  static const submitted = DatasetExportJobStatus._('SUBMITTED');
  static const running = DatasetExportJobStatus._('RUNNING');
  static const completed = DatasetExportJobStatus._('COMPLETED');
  static const completedWithErrors =
      DatasetExportJobStatus._('COMPLETED_WITH_ERRORS');
  static const failed = DatasetExportJobStatus._('FAILED');

  final String value;

  const DatasetExportJobStatus._(this.value);

  static const values = [
    submitted,
    running,
    completed,
    completedWithErrors,
    failed
  ];

  static DatasetExportJobStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DatasetExportJobStatus._(value));

  @override
  bool operator ==(other) =>
      other is DatasetExportJobStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Filter for ListDatasetExportJobs. ALL returns jobs in any status; otherwise
/// returns jobs in the specified status.
///
/// @nodoc
class DatasetExportJobFilter {
  static const all = DatasetExportJobFilter._('ALL');
  static const submitted = DatasetExportJobFilter._('SUBMITTED');
  static const running = DatasetExportJobFilter._('RUNNING');
  static const completed = DatasetExportJobFilter._('COMPLETED');
  static const completedWithErrors =
      DatasetExportJobFilter._('COMPLETED_WITH_ERRORS');
  static const failed = DatasetExportJobFilter._('FAILED');

  final String value;

  const DatasetExportJobFilter._(this.value);

  static const values = [
    all,
    submitted,
    running,
    completed,
    completedWithErrors,
    failed
  ];

  static DatasetExportJobFilter fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DatasetExportJobFilter._(value));

  @override
  bool operator ==(other) =>
      other is DatasetExportJobFilter && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains summary information about a data segment, including its source
/// dataset, time series, timestamp range, and enrichment status.
///
/// @nodoc
class DataSegmentSummary {
  /// The alias of the time series.
  final String alias;

  /// The data type of the time series.
  final PropertyDataType dataType;

  /// The nanosecond-precision end time of the data segment.
  final TimeInNanos endTimestamp;

  /// The ID of the source dataset that contains the data segment.
  final String sourceDatasetId;

  /// The nanosecond-precision start time of the data segment.
  final TimeInNanos startTimestamp;

  /// The ID of the time series.
  final String timeSeriesId;

  /// The enrichment information for the data segment.
  final DataSegmentEnrichment? enrichment;

  DataSegmentSummary({
    required this.alias,
    required this.dataType,
    required this.endTimestamp,
    required this.sourceDatasetId,
    required this.startTimestamp,
    required this.timeSeriesId,
    this.enrichment,
  });

  factory DataSegmentSummary.fromJson(Map<String, dynamic> json) {
    return DataSegmentSummary(
      alias: (json['alias'] as String?) ?? '',
      dataType:
          PropertyDataType.fromString((json['dataType'] as String?) ?? ''),
      endTimestamp: TimeInNanos.fromJson(
          (json['endTimestamp'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      sourceDatasetId: (json['sourceDatasetId'] as String?) ?? '',
      startTimestamp: TimeInNanos.fromJson(
          (json['startTimestamp'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      timeSeriesId: (json['timeSeriesId'] as String?) ?? '',
      enrichment: json['enrichment'] != null
          ? DataSegmentEnrichment.fromJson(
              json['enrichment'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final alias = this.alias;
    final dataType = this.dataType;
    final endTimestamp = this.endTimestamp;
    final sourceDatasetId = this.sourceDatasetId;
    final startTimestamp = this.startTimestamp;
    final timeSeriesId = this.timeSeriesId;
    final enrichment = this.enrichment;
    return {
      'alias': alias,
      'dataType': dataType.value,
      'endTimestamp': endTimestamp,
      'sourceDatasetId': sourceDatasetId,
      'startTimestamp': startTimestamp,
      'timeSeriesId': timeSeriesId,
      if (enrichment != null) 'enrichment': enrichment,
    };
  }
}

/// Contains enrichment status information for a data segment.
///
/// @nodoc
class DataSegmentEnrichment {
  /// The enrichment status of the data segment.
  final EnrichmentStatus status;

  /// The date the data segment was last enriched, in Unix epoch time.
  final DateTime? lastEnrichedAt;

  DataSegmentEnrichment({
    required this.status,
    this.lastEnrichedAt,
  });

  factory DataSegmentEnrichment.fromJson(Map<String, dynamic> json) {
    return DataSegmentEnrichment(
      status: EnrichmentStatus.fromString((json['status'] as String?) ?? ''),
      lastEnrichedAt: timeStampFromJson(json['lastEnrichedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    final status = this.status;
    final lastEnrichedAt = this.lastEnrichedAt;
    return {
      'status': status.value,
      if (lastEnrichedAt != null)
        'lastEnrichedAt': unixTimestampToJson(lastEnrichedAt),
    };
  }
}

/// @nodoc
class EnrichmentStatus {
  static const enriched = EnrichmentStatus._('ENRICHED');
  static const notEnriched = EnrichmentStatus._('NOT_ENRICHED');

  final String value;

  const EnrichmentStatus._(this.value);

  static const values = [enriched, notEnriched];

  static EnrichmentStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => EnrichmentStatus._(value));

  @override
  bool operator ==(other) => other is EnrichmentStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains summary information about a data segment relationship between a
/// source session dataset that contains the data and a curated dataset that
/// references it, including the time series and timestamp range.
///
/// @nodoc
class DataSegmentRelationshipSummary {
  /// The nanosecond-precision end time of the data segment.
  final TimeInNanos endTimestamp;

  /// The ID of the source session dataset that contains the data segment.
  final String sourceDatasetId;

  /// The nanosecond-precision start time of the data segment.
  final TimeInNanos startTimestamp;

  /// The ID of the curated dataset that references the data segment.
  final String targetDatasetId;

  /// The ID of the time series.
  final String timeSeriesId;

  DataSegmentRelationshipSummary({
    required this.endTimestamp,
    required this.sourceDatasetId,
    required this.startTimestamp,
    required this.targetDatasetId,
    required this.timeSeriesId,
  });

  factory DataSegmentRelationshipSummary.fromJson(Map<String, dynamic> json) {
    return DataSegmentRelationshipSummary(
      endTimestamp: TimeInNanos.fromJson(
          (json['endTimestamp'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      sourceDatasetId: (json['sourceDatasetId'] as String?) ?? '',
      startTimestamp: TimeInNanos.fromJson(
          (json['startTimestamp'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      targetDatasetId: (json['targetDatasetId'] as String?) ?? '',
      timeSeriesId: (json['timeSeriesId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final endTimestamp = this.endTimestamp;
    final sourceDatasetId = this.sourceDatasetId;
    final startTimestamp = this.startTimestamp;
    final targetDatasetId = this.targetDatasetId;
    final timeSeriesId = this.timeSeriesId;
    return {
      'endTimestamp': endTimestamp,
      'sourceDatasetId': sourceDatasetId,
      'startTimestamp': startTimestamp,
      'targetDatasetId': targetDatasetId,
      'timeSeriesId': timeSeriesId,
    };
  }
}

/// Contains a dashboard summary.
///
/// @nodoc
class DashboardSummary {
  /// The ID of the dashboard.
  final String id;

  /// The name of the dashboard
  final String name;

  /// The date the dashboard was created, in Unix epoch time.
  final DateTime? creationDate;

  /// The dashboard's description.
  final String? description;

  /// The date the dashboard was last updated, in Unix epoch time.
  final DateTime? lastUpdateDate;

  DashboardSummary({
    required this.id,
    required this.name,
    this.creationDate,
    this.description,
    this.lastUpdateDate,
  });

  factory DashboardSummary.fromJson(Map<String, dynamic> json) {
    return DashboardSummary(
      id: (json['id'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      creationDate: timeStampFromJson(json['creationDate']),
      description: json['description'] as String?,
      lastUpdateDate: timeStampFromJson(json['lastUpdateDate']),
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    final name = this.name;
    final creationDate = this.creationDate;
    final description = this.description;
    final lastUpdateDate = this.lastUpdateDate;
    return {
      'id': id,
      'name': name,
      if (creationDate != null)
        'creationDate': unixTimestampToJson(creationDate),
      if (description != null) 'description': description,
      if (lastUpdateDate != null)
        'lastUpdateDate': unixTimestampToJson(lastUpdateDate),
    };
  }
}

/// Contains a summary of a computation model.
///
/// @nodoc
class ComputationModelSummary {
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the computation model, which has the following format.
  ///
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:computation-model/${ComputationModelId}</code>
  final String arn;

  /// The model creation date, in Unix epoch time.
  final DateTime creationDate;

  /// The ID of the computation model.
  final String id;

  /// The time the model was last updated, in Unix epoch time.
  final DateTime lastUpdateDate;

  /// The name of the computation model.
  final String name;

  /// The current status of the computation model.
  final ComputationModelStatus status;

  /// The type of the computation model.
  final ComputationModelType type;

  /// The version of the computation model.
  final String version;

  /// The description of the computation model.
  final String? description;

  ComputationModelSummary({
    required this.arn,
    required this.creationDate,
    required this.id,
    required this.lastUpdateDate,
    required this.name,
    required this.status,
    required this.type,
    required this.version,
    this.description,
  });

  factory ComputationModelSummary.fromJson(Map<String, dynamic> json) {
    return ComputationModelSummary(
      arn: (json['arn'] as String?) ?? '',
      creationDate: nonNullableTimeStampFromJson(json['creationDate'] ?? 0),
      id: (json['id'] as String?) ?? '',
      lastUpdateDate: nonNullableTimeStampFromJson(json['lastUpdateDate'] ?? 0),
      name: (json['name'] as String?) ?? '',
      status: ComputationModelStatus.fromJson(
          (json['status'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      type: ComputationModelType.fromString((json['type'] as String?) ?? ''),
      version: (json['version'] as String?) ?? '',
      description: json['description'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final creationDate = this.creationDate;
    final id = this.id;
    final lastUpdateDate = this.lastUpdateDate;
    final name = this.name;
    final status = this.status;
    final type = this.type;
    final version = this.version;
    final description = this.description;
    return {
      'arn': arn,
      'creationDate': unixTimestampToJson(creationDate),
      'id': id,
      'lastUpdateDate': unixTimestampToJson(lastUpdateDate),
      'name': name,
      'status': status,
      'type': type.value,
      'version': version,
      if (description != null) 'description': description,
    };
  }
}

/// @nodoc
class ComputationModelType {
  static const anomalyDetection = ComputationModelType._('ANOMALY_DETECTION');

  final String value;

  const ComputationModelType._(this.value);

  static const values = [anomalyDetection];

  static ComputationModelType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ComputationModelType._(value));

  @override
  bool operator ==(other) =>
      other is ComputationModelType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A summary of the resource that a computation model resolves to.
///
/// @nodoc
class ComputationModelResolveToResourceSummary {
  final ResolveTo? resolveTo;

  ComputationModelResolveToResourceSummary({
    this.resolveTo,
  });

  factory ComputationModelResolveToResourceSummary.fromJson(
      Map<String, dynamic> json) {
    return ComputationModelResolveToResourceSummary(
      resolveTo: json['resolveTo'] != null
          ? ResolveTo.fromJson(json['resolveTo'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final resolveTo = this.resolveTo;
    return {
      if (resolveTo != null) 'resolveTo': resolveTo,
    };
  }
}

/// A summary of how a specific data binding is used across computation models.
/// This tracks dependencies between data sources and computation models,
/// allowing you to understand the impact of changes to data sources.
///
/// @nodoc
class ComputationModelDataBindingUsageSummary {
  /// The list of computation model IDs that use this data binding. This allows
  /// identification of all computation models affected by changes to the
  /// referenced data source.
  final List<String> computationModelIds;

  /// The data binding matched by the filter criteria. Contains details about
  /// specific data binding values used by the computation models.
  final MatchedDataBinding matchedDataBinding;

  ComputationModelDataBindingUsageSummary({
    required this.computationModelIds,
    required this.matchedDataBinding,
  });

  factory ComputationModelDataBindingUsageSummary.fromJson(
      Map<String, dynamic> json) {
    return ComputationModelDataBindingUsageSummary(
      computationModelIds: ((json['computationModelIds'] as List?) ?? const [])
          .nonNulls
          .map((e) => e as String)
          .toList(),
      matchedDataBinding: MatchedDataBinding.fromJson(
          (json['matchedDataBinding'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final computationModelIds = this.computationModelIds;
    final matchedDataBinding = this.matchedDataBinding;
    return {
      'computationModelIds': computationModelIds,
      'matchedDataBinding': matchedDataBinding,
    };
  }
}

/// Represents a data binding that matches the specified filter criteria.
///
/// @nodoc
class MatchedDataBinding {
  /// The value of the matched data binding.
  final DataBindingValue value;

  MatchedDataBinding({
    required this.value,
  });

  factory MatchedDataBinding.fromJson(Map<String, dynamic> json) {
    return MatchedDataBinding(
      value: DataBindingValue.fromJson(
          (json['value'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final value = this.value;
    return {
      'value': value,
    };
  }
}

/// Represents a value used in a data binding. It can be an asset property or an
/// asset model property.
///
/// @nodoc
class DataBindingValue {
  final AssetModelPropertyBindingValue? assetModelProperty;

  /// The asset property value used in the data binding.
  final AssetPropertyBindingValue? assetProperty;

  DataBindingValue({
    this.assetModelProperty,
    this.assetProperty,
  });

  factory DataBindingValue.fromJson(Map<String, dynamic> json) {
    return DataBindingValue(
      assetModelProperty: json['assetModelProperty'] != null
          ? AssetModelPropertyBindingValue.fromJson(
              json['assetModelProperty'] as Map<String, dynamic>)
          : null,
      assetProperty: json['assetProperty'] != null
          ? AssetPropertyBindingValue.fromJson(
              json['assetProperty'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final assetModelProperty = this.assetModelProperty;
    final assetProperty = this.assetProperty;
    return {
      if (assetModelProperty != null) 'assetModelProperty': assetModelProperty,
      if (assetProperty != null) 'assetProperty': assetProperty,
    };
  }
}

/// A filter used to match specific data binding values based on criteria. This
/// filter allows searching for data bindings by asset, asset model, asset
/// property, or asset model property.
///
/// @nodoc
class DataBindingValueFilter {
  /// Filter criteria for matching data bindings based on a specific asset. Used
  /// to list all data bindings referencing a particular asset or its properties.
  final AssetBindingValueFilter? asset;

  /// Filter criteria for matching data bindings based on a specific asset model.
  /// Used to list all data bindings referencing a particular asset model or its
  /// properties.
  final AssetModelBindingValueFilter? assetModel;

  /// Filter criteria for matching data bindings based on a specific asset model
  /// property. Used to list all data bindings referencing a particular property
  /// of an asset model.
  final AssetModelPropertyBindingValueFilter? assetModelProperty;

  /// Filter criteria for matching data bindings based on a specific asset
  /// property. Used to list all data bindings referencing a particular property
  /// of an asset.
  final AssetPropertyBindingValueFilter? assetProperty;

  DataBindingValueFilter({
    this.asset,
    this.assetModel,
    this.assetModelProperty,
    this.assetProperty,
  });

  Map<String, dynamic> toJson() {
    final asset = this.asset;
    final assetModel = this.assetModel;
    final assetModelProperty = this.assetModelProperty;
    final assetProperty = this.assetProperty;
    return {
      if (asset != null) 'asset': asset,
      if (assetModel != null) 'assetModel': assetModel,
      if (assetModelProperty != null) 'assetModelProperty': assetModelProperty,
      if (assetProperty != null) 'assetProperty': assetProperty,
    };
  }
}

/// A filter used to match data bindings based on a specific asset. This filter
/// identifies all computation models referencing a particular asset in their
/// data bindings.
///
/// @nodoc
class AssetBindingValueFilter {
  /// The ID of the asset to filter data bindings by. Only data bindings
  /// referencing this specific asset are matched.
  final String assetId;

  AssetBindingValueFilter({
    required this.assetId,
  });

  Map<String, dynamic> toJson() {
    final assetId = this.assetId;
    return {
      'assetId': assetId,
    };
  }
}

/// A filter used to match data bindings based on a specific asset model. This
/// filter identifies all computation models referencing a particular asset
/// model in their data bindings.
///
/// @nodoc
class AssetModelBindingValueFilter {
  /// The ID of the asset model to filter data bindings by. Only data bindings
  /// referemncing this specific asset model are matched.
  final String assetModelId;

  AssetModelBindingValueFilter({
    required this.assetModelId,
  });

  Map<String, dynamic> toJson() {
    final assetModelId = this.assetModelId;
    return {
      'assetModelId': assetModelId,
    };
  }
}

/// A filter used to match data bindings based on a specific asset property.
/// This filter helps identify all computation models referencing a particular
/// property of an asset in their data bindings.
///
/// @nodoc
class AssetPropertyBindingValueFilter {
  /// The ID of the asset containing the property to filter by. This identifies
  /// the specific asset instance containing the property of interest.
  final String assetId;

  /// The ID of the property within the asset to filter by. Only data bindings
  /// referencing this specific property of the specified asset are matched.
  final String propertyId;

  AssetPropertyBindingValueFilter({
    required this.assetId,
    required this.propertyId,
  });

  Map<String, dynamic> toJson() {
    final assetId = this.assetId;
    final propertyId = this.propertyId;
    return {
      'assetId': assetId,
      'propertyId': propertyId,
    };
  }
}

/// A filter used to match data bindings based on a specific asset model
/// property. This filter identifies all computation models that reference a
/// particular property of an asset model in their data bindings.
///
/// @nodoc
class AssetModelPropertyBindingValueFilter {
  /// The ID of the asset model containing the filter property. This identifies
  /// the specific asset model that contains the property of interest.
  final String assetModelId;

  /// The ID of the property within the asset model to filter by. Only data
  /// bindings referencing this specific property of the specified asset model are
  /// matched.
  final String propertyId;

  AssetModelPropertyBindingValueFilter({
    required this.assetModelId,
    required this.propertyId,
  });

  Map<String, dynamic> toJson() {
    final assetModelId = this.assetModelId;
    final propertyId = this.propertyId;
    return {
      'assetModelId': assetModelId,
      'propertyId': propertyId,
    };
  }
}

/// Contains a summary of the components of the composite model.
///
/// @nodoc
class CompositionRelationshipSummary {
  /// The ID of a composite model on this asset model.
  final String assetModelCompositeModelId;

  /// The composite model type. Valid values are <code>AWS/ALARM</code>,
  /// <code>CUSTOM</code>, or <code> AWS/L4E_ANOMALY</code>.
  final String assetModelCompositeModelType;

  /// The ID of the asset model, in UUID format.
  final String assetModelId;

  CompositionRelationshipSummary({
    required this.assetModelCompositeModelId,
    required this.assetModelCompositeModelType,
    required this.assetModelId,
  });

  factory CompositionRelationshipSummary.fromJson(Map<String, dynamic> json) {
    return CompositionRelationshipSummary(
      assetModelCompositeModelId:
          (json['assetModelCompositeModelId'] as String?) ?? '',
      assetModelCompositeModelType:
          (json['assetModelCompositeModelType'] as String?) ?? '',
      assetModelId: (json['assetModelId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final assetModelCompositeModelId = this.assetModelCompositeModelId;
    final assetModelCompositeModelType = this.assetModelCompositeModelType;
    final assetModelId = this.assetModelId;
    return {
      'assetModelCompositeModelId': assetModelCompositeModelId,
      'assetModelCompositeModelType': assetModelCompositeModelType,
      'assetModelId': assetModelId,
    };
  }
}

/// Contains the job summary information.
///
/// @nodoc
class JobSummary {
  /// The ID of the job.
  final String id;

  /// The unique name that helps identify the job request.
  final String name;

  /// The status of the bulk import job can be one of following values:
  ///
  /// <ul>
  /// <li>
  /// <code>PENDING</code> – IoT SiteWise is waiting for the current bulk import
  /// job to finish.
  /// </li>
  /// <li>
  /// <code>CANCELLED</code> – The bulk import job has been canceled.
  /// </li>
  /// <li>
  /// <code>RUNNING</code> – IoT SiteWise is processing your request to import
  /// your data from Amazon S3.
  /// </li>
  /// <li>
  /// <code>COMPLETED</code> – IoT SiteWise successfully completed your request to
  /// import data from Amazon S3.
  /// </li>
  /// <li>
  /// <code>FAILED</code> – IoT SiteWise couldn't process your request to import
  /// data from Amazon S3. You can use logs saved in the specified error report
  /// location in Amazon S3 to troubleshoot issues.
  /// </li>
  /// <li>
  /// <code>COMPLETED_WITH_FAILURES</code> – IoT SiteWise completed your request
  /// to import data from Amazon S3 with errors. You can use logs saved in the
  /// specified error report location in Amazon S3 to troubleshoot issues.
  /// </li>
  /// </ul>
  final JobStatus status;

  JobSummary({
    required this.id,
    required this.name,
    required this.status,
  });

  factory JobSummary.fromJson(Map<String, dynamic> json) {
    return JobSummary(
      id: (json['id'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      status: JobStatus.fromString((json['status'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    final name = this.name;
    final status = this.status;
    return {
      'id': id,
      'name': name,
      'status': status.value,
    };
  }
}

/// @nodoc
class JobStatus {
  static const pending = JobStatus._('PENDING');
  static const cancelled = JobStatus._('CANCELLED');
  static const running = JobStatus._('RUNNING');
  static const completed = JobStatus._('COMPLETED');
  static const failed = JobStatus._('FAILED');
  static const completedWithFailures = JobStatus._('COMPLETED_WITH_FAILURES');

  final String value;

  const JobStatus._(this.value);

  static const values = [
    pending,
    cancelled,
    running,
    completed,
    failed,
    completedWithFailures
  ];

  static JobStatus fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => JobStatus._(value));

  @override
  bool operator ==(other) => other is JobStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ListBulkImportJobsFilter {
  static const all = ListBulkImportJobsFilter._('ALL');
  static const pending = ListBulkImportJobsFilter._('PENDING');
  static const running = ListBulkImportJobsFilter._('RUNNING');
  static const cancelled = ListBulkImportJobsFilter._('CANCELLED');
  static const failed = ListBulkImportJobsFilter._('FAILED');
  static const completedWithFailures =
      ListBulkImportJobsFilter._('COMPLETED_WITH_FAILURES');
  static const completed = ListBulkImportJobsFilter._('COMPLETED');

  final String value;

  const ListBulkImportJobsFilter._(this.value);

  static const values = [
    all,
    pending,
    running,
    cancelled,
    failed,
    completedWithFailures,
    completed
  ];

  static ListBulkImportJobsFilter fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ListBulkImportJobsFilter._(value));

  @override
  bool operator ==(other) =>
      other is ListBulkImportJobsFilter && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains a summary of an associated asset.
///
/// @nodoc
class AssociatedAssetsSummary {
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the asset, which has the following format.
  ///
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:asset/${AssetId}</code>
  final String arn;

  /// The ID of the asset model used to create the asset.
  final String assetModelId;

  /// The date the asset was created, in Unix epoch time.
  final DateTime creationDate;

  /// A list of asset hierarchies that each contain a <code>hierarchyId</code>. A
  /// hierarchy specifies allowed parent/child asset relationships.
  final List<AssetHierarchy> hierarchies;

  /// The ID of the asset, in UUID format.
  final String id;

  /// The date the asset was last updated, in Unix epoch time.
  final DateTime lastUpdateDate;

  /// The name of the asset.
  final String name;

  /// The current status of the asset.
  final AssetStatus status;

  /// A description for the asset.
  final String? description;

  /// The external ID of the asset. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  final String? externalId;

  AssociatedAssetsSummary({
    required this.arn,
    required this.assetModelId,
    required this.creationDate,
    required this.hierarchies,
    required this.id,
    required this.lastUpdateDate,
    required this.name,
    required this.status,
    this.description,
    this.externalId,
  });

  factory AssociatedAssetsSummary.fromJson(Map<String, dynamic> json) {
    return AssociatedAssetsSummary(
      arn: (json['arn'] as String?) ?? '',
      assetModelId: (json['assetModelId'] as String?) ?? '',
      creationDate: nonNullableTimeStampFromJson(json['creationDate'] ?? 0),
      hierarchies: ((json['hierarchies'] as List?) ?? const [])
          .nonNulls
          .map((e) => AssetHierarchy.fromJson(e as Map<String, dynamic>))
          .toList(),
      id: (json['id'] as String?) ?? '',
      lastUpdateDate: nonNullableTimeStampFromJson(json['lastUpdateDate'] ?? 0),
      name: (json['name'] as String?) ?? '',
      status: AssetStatus.fromJson((json['status'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
      description: json['description'] as String?,
      externalId: json['externalId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final assetModelId = this.assetModelId;
    final creationDate = this.creationDate;
    final hierarchies = this.hierarchies;
    final id = this.id;
    final lastUpdateDate = this.lastUpdateDate;
    final name = this.name;
    final status = this.status;
    final description = this.description;
    final externalId = this.externalId;
    return {
      'arn': arn,
      'assetModelId': assetModelId,
      'creationDate': unixTimestampToJson(creationDate),
      'hierarchies': hierarchies,
      'id': id,
      'lastUpdateDate': unixTimestampToJson(lastUpdateDate),
      'name': name,
      'status': status,
      if (description != null) 'description': description,
      if (externalId != null) 'externalId': externalId,
    };
  }
}

/// Describes an asset hierarchy that contains a hierarchy's name and ID.
///
/// @nodoc
class AssetHierarchy {
  /// The hierarchy name provided in the <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_CreateAssetModel.html">CreateAssetModel</a>
  /// or <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetModel.html">UpdateAssetModel</a>
  /// API operation.
  final String name;

  /// The external ID of the hierarchy, if it has one. When you update an asset
  /// hierarchy, you may assign an external ID if it doesn't already have one. You
  /// can't change the external ID of an asset hierarchy that already has one. For
  /// more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  final String? externalId;

  /// The ID of the hierarchy. This ID is a <code>hierarchyId</code>.
  final String? id;

  AssetHierarchy({
    required this.name,
    this.externalId,
    this.id,
  });

  factory AssetHierarchy.fromJson(Map<String, dynamic> json) {
    return AssetHierarchy(
      name: (json['name'] as String?) ?? '',
      externalId: json['externalId'] as String?,
      id: json['id'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final externalId = this.externalId;
    final id = this.id;
    return {
      'name': name,
      if (externalId != null) 'externalId': externalId,
      if (id != null) 'id': id,
    };
  }
}

/// @nodoc
class TraversalDirection {
  static const parent = TraversalDirection._('PARENT');
  static const child = TraversalDirection._('CHILD');

  final String value;

  const TraversalDirection._(this.value);

  static const values = [parent, child];

  static TraversalDirection fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TraversalDirection._(value));

  @override
  bool operator ==(other) =>
      other is TraversalDirection && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains a summary of an asset.
///
/// @nodoc
class AssetSummary {
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the asset, which has the following format.
  ///
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:asset/${AssetId}</code>
  final String arn;

  /// The ID of the asset model used to create this asset.
  final String assetModelId;

  /// The date the asset was created, in Unix epoch time.
  final DateTime creationDate;

  /// A list of asset hierarchies that each contain a <code>hierarchyId</code>. A
  /// hierarchy specifies allowed parent/child asset relationships.
  final List<AssetHierarchy> hierarchies;

  /// The ID of the asset, in UUID format.
  final String id;

  /// The date the asset was last updated, in Unix epoch time.
  final DateTime lastUpdateDate;

  /// The name of the asset.
  final String name;

  /// The current status of the asset.
  final AssetStatus status;

  /// A description for the asset.
  final String? description;

  /// The external ID of the asset. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  final String? externalId;

  AssetSummary({
    required this.arn,
    required this.assetModelId,
    required this.creationDate,
    required this.hierarchies,
    required this.id,
    required this.lastUpdateDate,
    required this.name,
    required this.status,
    this.description,
    this.externalId,
  });

  factory AssetSummary.fromJson(Map<String, dynamic> json) {
    return AssetSummary(
      arn: (json['arn'] as String?) ?? '',
      assetModelId: (json['assetModelId'] as String?) ?? '',
      creationDate: nonNullableTimeStampFromJson(json['creationDate'] ?? 0),
      hierarchies: ((json['hierarchies'] as List?) ?? const [])
          .nonNulls
          .map((e) => AssetHierarchy.fromJson(e as Map<String, dynamic>))
          .toList(),
      id: (json['id'] as String?) ?? '',
      lastUpdateDate: nonNullableTimeStampFromJson(json['lastUpdateDate'] ?? 0),
      name: (json['name'] as String?) ?? '',
      status: AssetStatus.fromJson((json['status'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
      description: json['description'] as String?,
      externalId: json['externalId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final assetModelId = this.assetModelId;
    final creationDate = this.creationDate;
    final hierarchies = this.hierarchies;
    final id = this.id;
    final lastUpdateDate = this.lastUpdateDate;
    final name = this.name;
    final status = this.status;
    final description = this.description;
    final externalId = this.externalId;
    return {
      'arn': arn,
      'assetModelId': assetModelId,
      'creationDate': unixTimestampToJson(creationDate),
      'hierarchies': hierarchies,
      'id': id,
      'lastUpdateDate': unixTimestampToJson(lastUpdateDate),
      'name': name,
      'status': status,
      if (description != null) 'description': description,
      if (externalId != null) 'externalId': externalId,
    };
  }
}

/// @nodoc
class ListAssetsFilter {
  static const all = ListAssetsFilter._('ALL');
  static const topLevel = ListAssetsFilter._('TOP_LEVEL');

  final String value;

  const ListAssetsFilter._(this.value);

  static const values = [all, topLevel];

  static ListAssetsFilter fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ListAssetsFilter._(value));

  @override
  bool operator ==(other) => other is ListAssetsFilter && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about assets that are related to one another.
///
/// @nodoc
class AssetRelationshipSummary {
  /// The relationship type of the assets in this relationship. This value is one
  /// of the following:
  ///
  /// <ul>
  /// <li>
  /// <code>HIERARCHY</code> – The assets are related through an asset hierarchy.
  /// If you specify this relationship type, this asset relationship includes the
  /// <code>hierarchyInfo</code> object.
  /// </li>
  /// </ul>
  final AssetRelationshipType relationshipType;

  /// The assets that are related through an asset hierarchy.
  ///
  /// This object is present if the <code>relationshipType</code> is
  /// <code>HIERARCHY</code>.
  final AssetHierarchyInfo? hierarchyInfo;

  AssetRelationshipSummary({
    required this.relationshipType,
    this.hierarchyInfo,
  });

  factory AssetRelationshipSummary.fromJson(Map<String, dynamic> json) {
    return AssetRelationshipSummary(
      relationshipType: AssetRelationshipType.fromString(
          (json['relationshipType'] as String?) ?? ''),
      hierarchyInfo: json['hierarchyInfo'] != null
          ? AssetHierarchyInfo.fromJson(
              json['hierarchyInfo'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final relationshipType = this.relationshipType;
    final hierarchyInfo = this.hierarchyInfo;
    return {
      'relationshipType': relationshipType.value,
      if (hierarchyInfo != null) 'hierarchyInfo': hierarchyInfo,
    };
  }
}

/// Contains information about a parent asset and a child asset that are related
/// through an asset hierarchy.
///
/// @nodoc
class AssetHierarchyInfo {
  /// The ID of the child asset in this asset relationship.
  final String? childAssetId;

  /// The ID of the parent asset in this asset relationship.
  final String? parentAssetId;

  AssetHierarchyInfo({
    this.childAssetId,
    this.parentAssetId,
  });

  factory AssetHierarchyInfo.fromJson(Map<String, dynamic> json) {
    return AssetHierarchyInfo(
      childAssetId: json['childAssetId'] as String?,
      parentAssetId: json['parentAssetId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final childAssetId = this.childAssetId;
    final parentAssetId = this.parentAssetId;
    return {
      if (childAssetId != null) 'childAssetId': childAssetId,
      if (parentAssetId != null) 'parentAssetId': parentAssetId,
    };
  }
}

/// @nodoc
class AssetRelationshipType {
  static const hierarchy = AssetRelationshipType._('HIERARCHY');

  final String value;

  const AssetRelationshipType._(this.value);

  static const values = [hierarchy];

  static AssetRelationshipType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AssetRelationshipType._(value));

  @override
  bool operator ==(other) =>
      other is AssetRelationshipType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class TraversalType {
  static const pathToRoot = TraversalType._('PATH_TO_ROOT');

  final String value;

  const TraversalType._(this.value);

  static const values = [pathToRoot];

  static TraversalType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => TraversalType._(value));

  @override
  bool operator ==(other) => other is TraversalType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains a summary of a property associated with an asset.
///
/// @nodoc
class AssetPropertySummary {
  /// The ID of the property.
  final String id;

  /// The alias that identifies the property, such as an OPC-UA server data stream
  /// path (for example, <code>/company/windfarm/3/turbine/7/temperature</code>).
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html">Mapping
  /// industrial data streams to asset properties</a> in the <i>IoT SiteWise User
  /// Guide</i>.
  final String? alias;

  /// The ID of the composite model that contains the asset property.
  final String? assetCompositeModelId;

  /// The external ID of the property. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  final String? externalId;
  final PropertyNotification? notification;

  /// The structured path to the property from the root of the asset.
  final List<AssetPropertyPathSegment>? path;

  /// The unit of measure (such as Newtons or RPM) of the asset property.
  final String? unit;

  AssetPropertySummary({
    required this.id,
    this.alias,
    this.assetCompositeModelId,
    this.externalId,
    this.notification,
    this.path,
    this.unit,
  });

  factory AssetPropertySummary.fromJson(Map<String, dynamic> json) {
    return AssetPropertySummary(
      id: (json['id'] as String?) ?? '',
      alias: json['alias'] as String?,
      assetCompositeModelId: json['assetCompositeModelId'] as String?,
      externalId: json['externalId'] as String?,
      notification: json['notification'] != null
          ? PropertyNotification.fromJson(
              json['notification'] as Map<String, dynamic>)
          : null,
      path: (json['path'] as List?)
          ?.nonNulls
          .map((e) =>
              AssetPropertyPathSegment.fromJson(e as Map<String, dynamic>))
          .toList(),
      unit: json['unit'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    final alias = this.alias;
    final assetCompositeModelId = this.assetCompositeModelId;
    final externalId = this.externalId;
    final notification = this.notification;
    final path = this.path;
    final unit = this.unit;
    return {
      'id': id,
      if (alias != null) 'alias': alias,
      if (assetCompositeModelId != null)
        'assetCompositeModelId': assetCompositeModelId,
      if (externalId != null) 'externalId': externalId,
      if (notification != null) 'notification': notification,
      if (path != null) 'path': path,
      if (unit != null) 'unit': unit,
    };
  }
}

/// Contains asset property value notification information. When the
/// notification state is enabled, IoT SiteWise publishes property value updates
/// to a unique MQTT topic. For more information, see <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/interact-with-other-services.html">Interacting
/// with other services</a> in the <i>IoT SiteWise User Guide</i>.
///
/// @nodoc
class PropertyNotification {
  /// The current notification state.
  final PropertyNotificationState state;

  /// The MQTT topic to which IoT SiteWise publishes property value update
  /// notifications.
  final String topic;

  PropertyNotification({
    required this.state,
    required this.topic,
  });

  factory PropertyNotification.fromJson(Map<String, dynamic> json) {
    return PropertyNotification(
      state: PropertyNotificationState.fromString(
          (json['state'] as String?) ?? ''),
      topic: (json['topic'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final state = this.state;
    final topic = this.topic;
    return {
      'state': state.value,
      'topic': topic,
    };
  }
}

/// Represents one level between a property and the root of the asset.
///
/// @nodoc
class AssetPropertyPathSegment {
  /// The ID of the path segment.
  final String? id;

  /// The name of the path segment.
  final String? name;

  AssetPropertyPathSegment({
    this.id,
    this.name,
  });

  factory AssetPropertyPathSegment.fromJson(Map<String, dynamic> json) {
    return AssetPropertyPathSegment(
      id: json['id'] as String?,
      name: json['name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    final name = this.name;
    return {
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    };
  }
}

/// @nodoc
class ListAssetPropertiesFilter {
  static const all = ListAssetPropertiesFilter._('ALL');
  static const base = ListAssetPropertiesFilter._('BASE');

  final String value;

  const ListAssetPropertiesFilter._(this.value);

  static const values = [all, base];

  static ListAssetPropertiesFilter fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ListAssetPropertiesFilter._(value));

  @override
  bool operator ==(other) =>
      other is ListAssetPropertiesFilter && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains a summary of an asset model.
///
/// @nodoc
class AssetModelSummary {
  /// The <a
  /// href="https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html">ARN</a>
  /// of the asset model, which has the following format.
  ///
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:asset-model/${AssetModelId}</code>
  final String arn;

  /// The date the asset model was created, in Unix epoch time.
  final DateTime creationDate;

  /// The asset model description.
  final String description;

  /// The ID of the asset model (used with IoT SiteWise API operations).
  final String id;

  /// The date the asset model was last updated, in Unix epoch time.
  final DateTime lastUpdateDate;

  /// The name of the asset model.
  final String name;

  /// The current status of the asset model.
  final AssetModelStatus status;

  /// The type of asset model.
  ///
  /// <ul>
  /// <li>
  /// <b>ASSET_MODEL</b> – (default) An asset model that you can use to create
  /// assets. Can't be included as a component in another asset model.
  /// </li>
  /// <li>
  /// <b>COMPONENT_MODEL</b> – A reusable component that you can include in the
  /// composite models of other asset models. You can't create assets directly
  /// from this type of asset model.
  /// </li>
  /// </ul>
  final AssetModelType? assetModelType;

  /// The external ID of the asset model. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  final String? externalId;

  /// The version number of the asset model.
  final String? version;

  AssetModelSummary({
    required this.arn,
    required this.creationDate,
    required this.description,
    required this.id,
    required this.lastUpdateDate,
    required this.name,
    required this.status,
    this.assetModelType,
    this.externalId,
    this.version,
  });

  factory AssetModelSummary.fromJson(Map<String, dynamic> json) {
    return AssetModelSummary(
      arn: (json['arn'] as String?) ?? '',
      creationDate: nonNullableTimeStampFromJson(json['creationDate'] ?? 0),
      description: (json['description'] as String?) ?? '',
      id: (json['id'] as String?) ?? '',
      lastUpdateDate: nonNullableTimeStampFromJson(json['lastUpdateDate'] ?? 0),
      name: (json['name'] as String?) ?? '',
      status: AssetModelStatus.fromJson(
          (json['status'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      assetModelType:
          (json['assetModelType'] as String?)?.let(AssetModelType.fromString),
      externalId: json['externalId'] as String?,
      version: json['version'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final creationDate = this.creationDate;
    final description = this.description;
    final id = this.id;
    final lastUpdateDate = this.lastUpdateDate;
    final name = this.name;
    final status = this.status;
    final assetModelType = this.assetModelType;
    final externalId = this.externalId;
    final version = this.version;
    return {
      'arn': arn,
      'creationDate': unixTimestampToJson(creationDate),
      'description': description,
      'id': id,
      'lastUpdateDate': unixTimestampToJson(lastUpdateDate),
      'name': name,
      'status': status,
      if (assetModelType != null) 'assetModelType': assetModelType.value,
      if (externalId != null) 'externalId': externalId,
      if (version != null) 'version': version,
    };
  }
}

/// @nodoc
class AssetModelType {
  static const assetModel = AssetModelType._('ASSET_MODEL');
  static const componentModel = AssetModelType._('COMPONENT_MODEL');
  static const interface = AssetModelType._('INTERFACE');

  final String value;

  const AssetModelType._(this.value);

  static const values = [assetModel, componentModel, interface];

  static AssetModelType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AssetModelType._(value));

  @override
  bool operator ==(other) => other is AssetModelType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains a summary of a property associated with a model. This includes
/// information about which interfaces the property belongs to, if any.
///
/// @nodoc
class AssetModelPropertySummary {
  /// The data type of the property.
  final PropertyDataType dataType;

  /// The name of the property.
  final String name;
  final PropertyType type;

  /// The ID of the composite model that contains the asset model property.
  final String? assetModelCompositeModelId;

  /// The data type of the structure for this property. This parameter exists on
  /// properties that have the <code>STRUCT</code> data type.
  final String? dataTypeSpec;

  /// The external ID of the property. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  final String? externalId;

  /// The ID of the property.
  final String? id;

  /// A list of interface summaries that describe which interfaces this property
  /// belongs to, including the interface asset model ID and the corresponding
  /// property ID in the interface.
  final List<InterfaceSummary>? interfaceSummaries;

  /// The structured path to the property from the root of the asset model.
  final List<AssetModelPropertyPathSegment>? path;

  /// The unit (such as <code>Newtons</code> or <code>RPM</code>) of the property.
  final String? unit;

  AssetModelPropertySummary({
    required this.dataType,
    required this.name,
    required this.type,
    this.assetModelCompositeModelId,
    this.dataTypeSpec,
    this.externalId,
    this.id,
    this.interfaceSummaries,
    this.path,
    this.unit,
  });

  factory AssetModelPropertySummary.fromJson(Map<String, dynamic> json) {
    return AssetModelPropertySummary(
      dataType:
          PropertyDataType.fromString((json['dataType'] as String?) ?? ''),
      name: (json['name'] as String?) ?? '',
      type: PropertyType.fromJson(
          (json['type'] as Map<String, dynamic>?) ?? const <String, dynamic>{}),
      assetModelCompositeModelId: json['assetModelCompositeModelId'] as String?,
      dataTypeSpec: json['dataTypeSpec'] as String?,
      externalId: json['externalId'] as String?,
      id: json['id'] as String?,
      interfaceSummaries: (json['interfaceSummaries'] as List?)
          ?.nonNulls
          .map((e) => InterfaceSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      path: (json['path'] as List?)
          ?.nonNulls
          .map((e) =>
              AssetModelPropertyPathSegment.fromJson(e as Map<String, dynamic>))
          .toList(),
      unit: json['unit'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dataType = this.dataType;
    final name = this.name;
    final type = this.type;
    final assetModelCompositeModelId = this.assetModelCompositeModelId;
    final dataTypeSpec = this.dataTypeSpec;
    final externalId = this.externalId;
    final id = this.id;
    final interfaceSummaries = this.interfaceSummaries;
    final path = this.path;
    final unit = this.unit;
    return {
      'dataType': dataType.value,
      'name': name,
      'type': type,
      if (assetModelCompositeModelId != null)
        'assetModelCompositeModelId': assetModelCompositeModelId,
      if (dataTypeSpec != null) 'dataTypeSpec': dataTypeSpec,
      if (externalId != null) 'externalId': externalId,
      if (id != null) 'id': id,
      if (interfaceSummaries != null) 'interfaceSummaries': interfaceSummaries,
      if (path != null) 'path': path,
      if (unit != null) 'unit': unit,
    };
  }
}

/// Contains summary information about an interface that a property belongs to.
///
/// @nodoc
class InterfaceSummary {
  /// The ID of the interface asset model that contains this property.
  final String interfaceAssetModelId;

  /// The ID of the property in the interface asset model that corresponds to this
  /// property.
  final String interfaceAssetModelPropertyId;

  InterfaceSummary({
    required this.interfaceAssetModelId,
    required this.interfaceAssetModelPropertyId,
  });

  factory InterfaceSummary.fromJson(Map<String, dynamic> json) {
    return InterfaceSummary(
      interfaceAssetModelId: (json['interfaceAssetModelId'] as String?) ?? '',
      interfaceAssetModelPropertyId:
          (json['interfaceAssetModelPropertyId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final interfaceAssetModelId = this.interfaceAssetModelId;
    final interfaceAssetModelPropertyId = this.interfaceAssetModelPropertyId;
    return {
      'interfaceAssetModelId': interfaceAssetModelId,
      'interfaceAssetModelPropertyId': interfaceAssetModelPropertyId,
    };
  }
}

/// @nodoc
class ListAssetModelPropertiesFilter {
  static const all = ListAssetModelPropertiesFilter._('ALL');
  static const base = ListAssetModelPropertiesFilter._('BASE');

  final String value;

  const ListAssetModelPropertiesFilter._(this.value);

  static const values = [all, base];

  static ListAssetModelPropertiesFilter fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ListAssetModelPropertiesFilter._(value));

  @override
  bool operator ==(other) =>
      other is ListAssetModelPropertiesFilter && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains a summary of the composite model.
///
/// @nodoc
class AssetModelCompositeModelSummary {
  /// The ID of the composite model that this summary describes..
  final String id;

  /// The name of the composite model that this summary describes..
  final String name;

  /// The composite model type. Valid values are <code>AWS/ALARM</code>,
  /// <code>CUSTOM</code>, or <code> AWS/L4E_ANOMALY</code>.
  final String type;

  /// The description of the composite model that this summary describes..
  final String? description;

  /// The external ID of a composite model on this asset model. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  final String? externalId;

  /// The path that includes all the pieces that make up the composite model.
  final List<AssetModelCompositeModelPathSegment>? path;

  AssetModelCompositeModelSummary({
    required this.id,
    required this.name,
    required this.type,
    this.description,
    this.externalId,
    this.path,
  });

  factory AssetModelCompositeModelSummary.fromJson(Map<String, dynamic> json) {
    return AssetModelCompositeModelSummary(
      id: (json['id'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      type: (json['type'] as String?) ?? '',
      description: json['description'] as String?,
      externalId: json['externalId'] as String?,
      path: (json['path'] as List?)
          ?.nonNulls
          .map((e) => AssetModelCompositeModelPathSegment.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    final name = this.name;
    final type = this.type;
    final description = this.description;
    final externalId = this.externalId;
    final path = this.path;
    return {
      'id': id,
      'name': name,
      'type': type,
      if (description != null) 'description': description,
      if (externalId != null) 'externalId': externalId,
      if (path != null) 'path': path,
    };
  }
}

/// Summary of an application for list operations
///
/// @nodoc
class ApplicationSummary {
  /// ARN of the application
  final String arn;

  /// Timestamp when the application was created
  final DateTime createdAt;

  /// Unique identifier of the application
  final String id;

  /// Name of the application
  final String name;

  /// Current status of the application
  final ApplicationStatus status;

  /// Name of the workspace this application belongs to
  final String workspaceName;

  ApplicationSummary({
    required this.arn,
    required this.createdAt,
    required this.id,
    required this.name,
    required this.status,
    required this.workspaceName,
  });

  factory ApplicationSummary.fromJson(Map<String, dynamic> json) {
    return ApplicationSummary(
      arn: (json['arn'] as String?) ?? '',
      createdAt: nonNullableTimeStampFromJson(json['createdAt'] ?? 0),
      id: (json['id'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      status: ApplicationStatus.fromString((json['status'] as String?) ?? ''),
      workspaceName: (json['workspaceName'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final createdAt = this.createdAt;
    final id = this.id;
    final name = this.name;
    final status = this.status;
    final workspaceName = this.workspaceName;
    return {
      'arn': arn,
      'createdAt': unixTimestampToJson(createdAt),
      'id': id,
      'name': name,
      'status': status.value,
      'workspaceName': workspaceName,
    };
  }
}

/// Current status of the application
///
/// @nodoc
class ApplicationStatus {
  static const creating = ApplicationStatus._('CREATING');
  static const active = ApplicationStatus._('ACTIVE');
  static const deleting = ApplicationStatus._('DELETING');

  final String value;

  const ApplicationStatus._(this.value);

  static const values = [creating, active, deleting];

  static ApplicationStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ApplicationStatus._(value));

  @override
  bool operator ==(other) => other is ApplicationStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains the summary of the actions, including information about where the
/// action resolves to.
///
/// @nodoc
class ActionSummary {
  /// The ID of the action definition.
  final String? actionDefinitionId;

  /// The ID of the action.
  final String? actionId;

  /// The detailed resource this action resolves to.
  final ResolveTo? resolveTo;

  /// The resource the action will be taken on.
  final TargetResource? targetResource;

  ActionSummary({
    this.actionDefinitionId,
    this.actionId,
    this.resolveTo,
    this.targetResource,
  });

  factory ActionSummary.fromJson(Map<String, dynamic> json) {
    return ActionSummary(
      actionDefinitionId: json['actionDefinitionId'] as String?,
      actionId: json['actionId'] as String?,
      resolveTo: json['resolveTo'] != null
          ? ResolveTo.fromJson(json['resolveTo'] as Map<String, dynamic>)
          : null,
      targetResource: json['targetResource'] != null
          ? TargetResource.fromJson(
              json['targetResource'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final actionDefinitionId = this.actionDefinitionId;
    final actionId = this.actionId;
    final resolveTo = this.resolveTo;
    final targetResource = this.targetResource;
    return {
      if (actionDefinitionId != null) 'actionDefinitionId': actionDefinitionId,
      if (actionId != null) 'actionId': actionId,
      if (resolveTo != null) 'resolveTo': resolveTo,
      if (targetResource != null) 'targetResource': targetResource,
    };
  }
}

/// Contains an access policy that defines an identity's access to an IoT
/// SiteWise Monitor resource.
///
/// @nodoc
class AccessPolicySummary {
  /// The ID of the access policy.
  final String id;

  /// The identity (an IAM Identity Center user, an IAM Identity Center group, or
  /// an IAM user).
  final Identity identity;

  /// The permissions for the access policy. Note that a project
  /// <code>ADMINISTRATOR</code> is also known as a project owner.
  final Permission permission;

  /// The IoT SiteWise Monitor resource (a portal or project).
  final Resource resource;

  /// The date the access policy was created, in Unix epoch time.
  final DateTime? creationDate;

  /// The date the access policy was last updated, in Unix epoch time.
  final DateTime? lastUpdateDate;

  AccessPolicySummary({
    required this.id,
    required this.identity,
    required this.permission,
    required this.resource,
    this.creationDate,
    this.lastUpdateDate,
  });

  factory AccessPolicySummary.fromJson(Map<String, dynamic> json) {
    return AccessPolicySummary(
      id: (json['id'] as String?) ?? '',
      identity: Identity.fromJson((json['identity'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
      permission: Permission.fromString((json['permission'] as String?) ?? ''),
      resource: Resource.fromJson((json['resource'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
      creationDate: timeStampFromJson(json['creationDate']),
      lastUpdateDate: timeStampFromJson(json['lastUpdateDate']),
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    final identity = this.identity;
    final permission = this.permission;
    final resource = this.resource;
    final creationDate = this.creationDate;
    final lastUpdateDate = this.lastUpdateDate;
    return {
      'id': id,
      'identity': identity,
      'permission': permission.value,
      'resource': resource,
      if (creationDate != null)
        'creationDate': unixTimestampToJson(creationDate),
      if (lastUpdateDate != null)
        'lastUpdateDate': unixTimestampToJson(lastUpdateDate),
    };
  }
}

/// @nodoc
class IdentityType {
  static const user = IdentityType._('USER');
  static const group = IdentityType._('GROUP');
  static const iam = IdentityType._('IAM');

  final String value;

  const IdentityType._(this.value);

  static const values = [user, group, iam];

  static IdentityType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => IdentityType._(value));

  @override
  bool operator ==(other) => other is IdentityType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class ResourceType {
  static const portal = ResourceType._('PORTAL');
  static const project = ResourceType._('PROJECT');

  final String value;

  const ResourceType._(this.value);

  static const values = [portal, project];

  static ResourceType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ResourceType._(value));

  @override
  bool operator ==(other) => other is ResourceType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains the response, citation, and trace from the SiteWise Assistant.
///
/// @nodoc
class ResponseStream {
  final AccessDeniedException? accessDeniedException;
  final ConflictingOperationException? conflictingOperationException;
  final InternalFailureException? internalFailureException;
  final InvalidRequestException? invalidRequestException;
  final LimitExceededException? limitExceededException;

  /// Contains the SiteWise Assistant's response.
  final InvocationOutput? output;
  final ResourceNotFoundException? resourceNotFoundException;
  final ThrottlingException? throttlingException;

  /// Contains tracing information of the SiteWise Assistant's reasoning and data
  /// access.
  final Trace? trace;

  ResponseStream({
    this.accessDeniedException,
    this.conflictingOperationException,
    this.internalFailureException,
    this.invalidRequestException,
    this.limitExceededException,
    this.output,
    this.resourceNotFoundException,
    this.throttlingException,
    this.trace,
  });

  factory ResponseStream.fromJson(Map<String, dynamic> json) {
    return ResponseStream(
      accessDeniedException: json['accessDeniedException'] != null
          ? AccessDeniedException.fromJson(
              json['accessDeniedException'] as Map<String, dynamic>)
          : null,
      conflictingOperationException:
          json['conflictingOperationException'] != null
              ? ConflictingOperationException.fromJson(
                  json['conflictingOperationException'] as Map<String, dynamic>)
              : null,
      internalFailureException: json['internalFailureException'] != null
          ? InternalFailureException.fromJson(
              json['internalFailureException'] as Map<String, dynamic>)
          : null,
      invalidRequestException: json['invalidRequestException'] != null
          ? InvalidRequestException.fromJson(
              json['invalidRequestException'] as Map<String, dynamic>)
          : null,
      limitExceededException: json['limitExceededException'] != null
          ? LimitExceededException.fromJson(
              json['limitExceededException'] as Map<String, dynamic>)
          : null,
      output: json['output'] != null
          ? InvocationOutput.fromJson(json['output'] as Map<String, dynamic>)
          : null,
      resourceNotFoundException: json['resourceNotFoundException'] != null
          ? ResourceNotFoundException.fromJson(
              json['resourceNotFoundException'] as Map<String, dynamic>)
          : null,
      throttlingException: json['throttlingException'] != null
          ? ThrottlingException.fromJson(
              json['throttlingException'] as Map<String, dynamic>)
          : null,
      trace: json['trace'] != null
          ? Trace.fromJson(json['trace'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final accessDeniedException = this.accessDeniedException;
    final conflictingOperationException = this.conflictingOperationException;
    final internalFailureException = this.internalFailureException;
    final invalidRequestException = this.invalidRequestException;
    final limitExceededException = this.limitExceededException;
    final output = this.output;
    final resourceNotFoundException = this.resourceNotFoundException;
    final throttlingException = this.throttlingException;
    final trace = this.trace;
    return {
      if (accessDeniedException != null)
        'accessDeniedException': accessDeniedException,
      if (conflictingOperationException != null)
        'conflictingOperationException': conflictingOperationException,
      if (internalFailureException != null)
        'internalFailureException': internalFailureException,
      if (invalidRequestException != null)
        'invalidRequestException': invalidRequestException,
      if (limitExceededException != null)
        'limitExceededException': limitExceededException,
      if (output != null) 'output': output,
      if (resourceNotFoundException != null)
        'resourceNotFoundException': resourceNotFoundException,
      if (throttlingException != null)
        'throttlingException': throttlingException,
      if (trace != null) 'trace': trace,
    };
  }
}

/// Contains tracing information of the SiteWise Assistant's reasoning and data
/// access.
///
/// @nodoc
class Trace {
  /// The cited text from the data source.
  final String? text;

  Trace({
    this.text,
  });

  factory Trace.fromJson(Map<String, dynamic> json) {
    return Trace(
      text: json['text'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final text = this.text;
    return {
      if (text != null) 'text': text,
    };
  }
}

/// This contains the SiteWise Assistant's response and the corresponding
/// citation.
///
/// @nodoc
class InvocationOutput {
  /// A list of citations, and related information for the SiteWise Assistant's
  /// response.
  final List<Citation>? citations;

  /// The text message of the SiteWise Assistant's response.
  final String? message;

  InvocationOutput({
    this.citations,
    this.message,
  });

  factory InvocationOutput.fromJson(Map<String, dynamic> json) {
    return InvocationOutput(
      citations: (json['citations'] as List?)
          ?.nonNulls
          .map((e) => Citation.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final citations = this.citations;
    final message = this.message;
    return {
      if (citations != null) 'citations': citations,
      if (message != null) 'message': message,
    };
  }
}

/// Contains text content to which the SiteWise Assistant refers to, and
/// generate the final response. It also contains information about the source.
///
/// @nodoc
class Citation {
  /// Contains the cited text from the data source.
  final Content? content;

  /// Contains information about the data source.
  final Reference? reference;

  Citation({
    this.content,
    this.reference,
  });

  factory Citation.fromJson(Map<String, dynamic> json) {
    return Citation(
      content: json['content'] != null
          ? Content.fromJson(json['content'] as Map<String, dynamic>)
          : null,
      reference: json['reference'] != null
          ? Reference.fromJson(json['reference'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final content = this.content;
    final reference = this.reference;
    return {
      if (content != null) 'content': content,
      if (reference != null) 'reference': reference,
    };
  }
}

/// Contains the reference information.
///
/// @nodoc
class Reference {
  /// Contains the dataset reference information.
  final DataSetReference? dataset;

  Reference({
    this.dataset,
  });

  factory Reference.fromJson(Map<String, dynamic> json) {
    return Reference(
      dataset: json['dataset'] != null
          ? DataSetReference.fromJson(json['dataset'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final dataset = this.dataset;
    return {
      if (dataset != null) 'dataset': dataset,
    };
  }
}

/// Contains the cited text from the data source.
///
/// @nodoc
class Content {
  /// The cited text from the data source.
  final String? text;

  Content({
    this.text,
  });

  factory Content.fromJson(Map<String, dynamic> json) {
    return Content(
      text: json['text'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final text = this.text;
    return {
      if (text != null) 'text': text,
    };
  }
}

/// Contains information about the dataset use and it's source.
///
/// @nodoc
class DataSetReference {
  /// The <a
  /// href="https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html">ARN</a>
  /// of the dataset. The format is
  /// <code>arn:${Partition}:iotsitewise:${Region}:${Account}:dataset/${DatasetId}</code>.
  final String? datasetArn;

  /// The data source for the dataset.
  final Source? source;

  DataSetReference({
    this.datasetArn,
    this.source,
  });

  factory DataSetReference.fromJson(Map<String, dynamic> json) {
    return DataSetReference(
      datasetArn: json['datasetArn'] as String?,
      source: json['source'] != null
          ? Source.fromJson(json['source'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final datasetArn = this.datasetArn;
    final source = this.source;
    return {
      if (datasetArn != null) 'datasetArn': datasetArn,
      if (source != null) 'source': source,
    };
  }
}

/// The data source for the dataset.
///
/// @nodoc
class Source {
  /// Contains the ARN of the dataset. If the source is Kendra, it's the ARN of
  /// the Kendra index.
  final String? arn;

  /// Contains the location information where the cited text is originally stored.
  /// For example, if the data source is Kendra, and the text synchronized is from
  /// an S3 bucket, then the location refers to an S3 object.
  final Location? location;

  Source({
    this.arn,
    this.location,
  });

  factory Source.fromJson(Map<String, dynamic> json) {
    return Source(
      arn: json['arn'] as String?,
      location: json['location'] != null
          ? Location.fromJson(json['location'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final arn = this.arn;
    final location = this.location;
    return {
      if (arn != null) 'arn': arn,
      if (location != null) 'location': location,
    };
  }
}

/// Contains location information about the cited text and where it's stored.
///
/// @nodoc
class Location {
  /// The URI of the location.
  final String? uri;

  Location({
    this.uri,
  });

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      uri: json['uri'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final uri = this.uri;
    return {
      if (uri != null) 'uri': uri,
    };
  }
}

/// A single matching segment of time-series data returned by a search.
///
/// @nodoc
class SearchResult {
  /// The identifier of the dataset that contains the matching data.
  final String datasetId;

  /// The end of the matching time-series segment, in nanoseconds since the Unix
  /// epoch.
  final TimeInNanos endTimestamp;

  /// The relevance score of this result. Higher scores indicate a stronger match.
  final double score;

  /// The identifier of the search that produced this result.
  final String searchId;

  /// The start of the matching time-series segment, in nanoseconds since the Unix
  /// epoch.
  final TimeInNanos startTimestamp;

  /// The identifier of the time series that contains the matching data.
  final String timeSeriesId;

  /// The timestamp of the most relevant point within the matching segment, in
  /// nanoseconds since the Unix epoch.
  final TimeInNanos topTimestamp;

  /// The name of the workspace the search ran against.
  final String workspaceName;

  SearchResult({
    required this.datasetId,
    required this.endTimestamp,
    required this.score,
    required this.searchId,
    required this.startTimestamp,
    required this.timeSeriesId,
    required this.topTimestamp,
    required this.workspaceName,
  });

  factory SearchResult.fromJson(Map<String, dynamic> json) {
    return SearchResult(
      datasetId: (json['datasetId'] as String?) ?? '',
      endTimestamp: TimeInNanos.fromJson(
          (json['endTimestamp'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      score: _s.parseJsonDouble(json['score']) ?? 0,
      searchId: (json['searchId'] as String?) ?? '',
      startTimestamp: TimeInNanos.fromJson(
          (json['startTimestamp'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      timeSeriesId: (json['timeSeriesId'] as String?) ?? '',
      topTimestamp: TimeInNanos.fromJson(
          (json['topTimestamp'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      workspaceName: (json['workspaceName'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final datasetId = this.datasetId;
    final endTimestamp = this.endTimestamp;
    final score = this.score;
    final searchId = this.searchId;
    final startTimestamp = this.startTimestamp;
    final timeSeriesId = this.timeSeriesId;
    final topTimestamp = this.topTimestamp;
    final workspaceName = this.workspaceName;
    return {
      'datasetId': datasetId,
      'endTimestamp': endTimestamp,
      'score': _s.encodeJsonDouble(score),
      'searchId': searchId,
      'startTimestamp': startTimestamp,
      'timeSeriesId': timeSeriesId,
      'topTimestamp': topTimestamp,
      'workspaceName': workspaceName,
    };
  }
}

/// Contains metadata about a column in the query results.
///
/// @nodoc
class ColumnInformation {
  /// The name of the column.
  final String name;

  /// The data type of the column. Valid values are STRING, DOUBLE, BOOLEAN,
  /// INTEGER, TIMESTAMP, and VARIANT.
  final String type;

  ColumnInformation({
    required this.name,
    required this.type,
  });

  factory ColumnInformation.fromJson(Map<String, dynamic> json) {
    return ColumnInformation(
      name: (json['name'] as String?) ?? '',
      type: (json['type'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final type = this.type;
    return {
      'name': name,
      'type': type,
    };
  }
}

/// Contains information about an interpolated asset property value.
///
/// @nodoc
class InterpolatedAssetPropertyValue {
  final TimeInNanos timestamp;
  final Variant value;

  InterpolatedAssetPropertyValue({
    required this.timestamp,
    required this.value,
  });

  factory InterpolatedAssetPropertyValue.fromJson(Map<String, dynamic> json) {
    return InterpolatedAssetPropertyValue(
      timestamp: TimeInNanos.fromJson(
          (json['timestamp'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      value: Variant.fromJson((json['value'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final timestamp = this.timestamp;
    final value = this.value;
    return {
      'timestamp': timestamp,
      'value': value,
    };
  }
}

/// Contains an asset property value (of a single type only).
///
/// @nodoc
class Variant {
  /// Asset property data of type Boolean (true or false).
  final bool? booleanValue;

  /// Asset property data of type double (floating point number). The min value is
  /// -10^10. The max value is 10^10. Double.NaN is allowed.
  final double? doubleValue;

  /// Asset property data of type integer (whole number).
  final int? integerValue;

  /// The type of null asset property data with BAD and UNCERTAIN qualities.
  final PropertyValueNullValue? nullValue;

  /// Asset property data of type string (sequence of characters). The allowed
  /// pattern: "^$|\[^\u0000-\u001F\u007F\]+". The max length is 1024.
  final String? stringValue;

  Variant({
    this.booleanValue,
    this.doubleValue,
    this.integerValue,
    this.nullValue,
    this.stringValue,
  });

  factory Variant.fromJson(Map<String, dynamic> json) {
    return Variant(
      booleanValue: json['booleanValue'] as bool?,
      doubleValue: _s.parseJsonDouble(json['doubleValue']),
      integerValue: json['integerValue'] as int?,
      nullValue: json['nullValue'] != null
          ? PropertyValueNullValue.fromJson(
              json['nullValue'] as Map<String, dynamic>)
          : null,
      stringValue: json['stringValue'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final booleanValue = this.booleanValue;
    final doubleValue = this.doubleValue;
    final integerValue = this.integerValue;
    final nullValue = this.nullValue;
    final stringValue = this.stringValue;
    return {
      if (booleanValue != null) 'booleanValue': booleanValue,
      if (doubleValue != null) 'doubleValue': _s.encodeJsonDouble(doubleValue),
      if (integerValue != null) 'integerValue': integerValue,
      if (nullValue != null) 'nullValue': nullValue,
      if (stringValue != null) 'stringValue': stringValue,
    };
  }
}

/// The value type of null asset property data with BAD and UNCERTAIN qualities.
///
/// @nodoc
class PropertyValueNullValue {
  /// The type of null asset property data.
  final RawValueType valueType;

  PropertyValueNullValue({
    required this.valueType,
  });

  factory PropertyValueNullValue.fromJson(Map<String, dynamic> json) {
    return PropertyValueNullValue(
      valueType: RawValueType.fromString((json['valueType'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    final valueType = this.valueType;
    return {
      'valueType': valueType.value,
    };
  }
}

/// @nodoc
class RawValueType {
  static const d = RawValueType._('D');
  static const b = RawValueType._('B');
  static const s = RawValueType._('S');
  static const i = RawValueType._('I');
  static const u = RawValueType._('U');

  final String value;

  const RawValueType._(this.value);

  static const values = [d, b, s, i, u];

  static RawValueType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => RawValueType._(value));

  @override
  bool operator ==(other) => other is RawValueType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// @nodoc
class Quality {
  static const good = Quality._('GOOD');
  static const bad = Quality._('BAD');
  static const uncertain = Quality._('UNCERTAIN');

  final String value;

  const Quality._(this.value);

  static const values = [good, bad, uncertain];

  static Quality fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => Quality._(value));

  @override
  bool operator ==(other) => other is Quality && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The allowed video data types.
///
/// @nodoc
class VideoDataType {
  static const videoMp4 = VideoDataType._('VIDEO-MP4');

  final String value;

  const VideoDataType._(this.value);

  static const values = [videoMp4];

  static VideoDataType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => VideoDataType._(value));

  @override
  bool operator ==(other) => other is VideoDataType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains the output format configuration for video processing.
///
/// @nodoc
class FormatSettings {
  /// The target frame rate for the output.
  final int? framesPerSecond;

  /// The target height of the output, in pixels.
  final int? heightInPixels;

  /// The target width of the output, in pixels.
  final int? widthInPixels;

  FormatSettings({
    this.framesPerSecond,
    this.heightInPixels,
    this.widthInPixels,
  });

  factory FormatSettings.fromJson(Map<String, dynamic> json) {
    return FormatSettings(
      framesPerSecond: json['framesPerSecond'] as int?,
      heightInPixels: json['heightInPixels'] as int?,
      widthInPixels: json['widthInPixels'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final framesPerSecond = this.framesPerSecond;
    final heightInPixels = this.heightInPixels;
    final widthInPixels = this.widthInPixels;
    return {
      if (framesPerSecond != null) 'framesPerSecond': framesPerSecond,
      if (heightInPixels != null) 'heightInPixels': heightInPixels,
      if (widthInPixels != null) 'widthInPixels': widthInPixels,
    };
  }
}

/// Contains asset property value information.
///
/// @nodoc
class AssetPropertyValue {
  /// The timestamp of the asset property value.
  final TimeInNanos timestamp;

  /// The value of the asset property (see <code>Variant</code>).
  final Variant value;

  /// The quality of the asset property value.
  final Quality? quality;

  AssetPropertyValue({
    required this.timestamp,
    required this.value,
    this.quality,
  });

  factory AssetPropertyValue.fromJson(Map<String, dynamic> json) {
    return AssetPropertyValue(
      timestamp: TimeInNanos.fromJson(
          (json['timestamp'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      value: Variant.fromJson((json['value'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
      quality: (json['quality'] as String?)?.let(Quality.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final timestamp = this.timestamp;
    final value = this.value;
    final quality = this.quality;
    return {
      'timestamp': timestamp,
      'value': value,
      if (quality != null) 'quality': quality.value,
    };
  }
}

/// @nodoc
class TimeOrdering {
  static const ascending = TimeOrdering._('ASCENDING');
  static const descending = TimeOrdering._('DESCENDING');

  final String value;

  const TimeOrdering._(this.value);

  static const values = [ascending, descending];

  static TimeOrdering fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => TimeOrdering._(value));

  @override
  bool operator ==(other) => other is TimeOrdering && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains aggregated asset property values (for example, average, minimum,
/// and maximum).
///
/// @nodoc
class AggregatedValue {
  /// The date the aggregating computations occurred, in Unix epoch time.
  final DateTime timestamp;

  /// The value of the aggregates.
  final Aggregates value;

  /// The quality of the aggregated data.
  final Quality? quality;

  AggregatedValue({
    required this.timestamp,
    required this.value,
    this.quality,
  });

  factory AggregatedValue.fromJson(Map<String, dynamic> json) {
    return AggregatedValue(
      timestamp: nonNullableTimeStampFromJson(json['timestamp'] ?? 0),
      value: Aggregates.fromJson((json['value'] as Map<String, dynamic>?) ??
          const <String, dynamic>{}),
      quality: (json['quality'] as String?)?.let(Quality.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final timestamp = this.timestamp;
    final value = this.value;
    final quality = this.quality;
    return {
      'timestamp': unixTimestampToJson(timestamp),
      'value': value,
      if (quality != null) 'quality': quality.value,
    };
  }
}

/// Contains the (pre-calculated) aggregate values for an asset property.
///
/// @nodoc
class Aggregates {
  /// The average (mean) value of the time series over a time interval window.
  final double? average;

  /// The count of data points in the time series over a time interval window.
  final double? count;

  /// The maximum value of the time series over a time interval window.
  final double? maximum;

  /// The minimum value of the time series over a time interval window.
  final double? minimum;

  /// The standard deviation of the time series over a time interval window.
  final double? standardDeviation;

  /// The sum of the time series over a time interval window.
  final double? sum;

  Aggregates({
    this.average,
    this.count,
    this.maximum,
    this.minimum,
    this.standardDeviation,
    this.sum,
  });

  factory Aggregates.fromJson(Map<String, dynamic> json) {
    return Aggregates(
      average: _s.parseJsonDouble(json['average']),
      count: _s.parseJsonDouble(json['count']),
      maximum: _s.parseJsonDouble(json['maximum']),
      minimum: _s.parseJsonDouble(json['minimum']),
      standardDeviation: _s.parseJsonDouble(json['standardDeviation']),
      sum: _s.parseJsonDouble(json['sum']),
    );
  }

  Map<String, dynamic> toJson() {
    final average = this.average;
    final count = this.count;
    final maximum = this.maximum;
    final minimum = this.minimum;
    final standardDeviation = this.standardDeviation;
    final sum = this.sum;
    return {
      if (average != null) 'average': _s.encodeJsonDouble(average),
      if (count != null) 'count': _s.encodeJsonDouble(count),
      if (maximum != null) 'maximum': _s.encodeJsonDouble(maximum),
      if (minimum != null) 'minimum': _s.encodeJsonDouble(minimum),
      if (standardDeviation != null)
        'standardDeviation': _s.encodeJsonDouble(standardDeviation),
      if (sum != null) 'sum': _s.encodeJsonDouble(sum),
    };
  }
}

/// @nodoc
class AggregateType {
  static const average = AggregateType._('AVERAGE');
  static const count = AggregateType._('COUNT');
  static const maximum = AggregateType._('MAXIMUM');
  static const minimum = AggregateType._('MINIMUM');
  static const sum = AggregateType._('SUM');
  static const standardDeviation = AggregateType._('STANDARD_DEVIATION');

  final String value;

  const AggregateType._(this.value);

  static const values = [
    average,
    count,
    maximum,
    minimum,
    sum,
    standardDeviation
  ];

  static AggregateType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AggregateType._(value));

  @override
  bool operator ==(other) => other is AggregateType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Represents a single row in the query results.
///
/// @nodoc
class Row {
  /// List of data points in a single row of the result set.
  final List<Datum> data;

  Row({
    required this.data,
  });

  factory Row.fromJson(Map<String, dynamic> json) {
    return Row(
      data: ((json['data'] as List?) ?? const [])
          .nonNulls
          .map((e) => Datum.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final data = this.data;
    return {
      'data': data,
    };
  }
}

/// Represents a single data point in a query result.
///
/// @nodoc
class Datum {
  /// Indicates if the data point is an array.
  final List<Datum>? arrayValue;

  /// Indicates if the data point is null.
  final bool? nullValue;

  /// Indicates if the data point is a row.
  final Row? rowValue;

  /// Indicates if the data point is a scalar value such as integer, string,
  /// double, or Boolean.
  final String? scalarValue;

  Datum({
    this.arrayValue,
    this.nullValue,
    this.rowValue,
    this.scalarValue,
  });

  factory Datum.fromJson(Map<String, dynamic> json) {
    return Datum(
      arrayValue: (json['arrayValue'] as List?)
          ?.nonNulls
          .map((e) => Datum.fromJson(e as Map<String, dynamic>))
          .toList(),
      nullValue: json['nullValue'] as bool?,
      rowValue: json['rowValue'] != null
          ? Row.fromJson(json['rowValue'] as Map<String, dynamic>)
          : null,
      scalarValue: json['scalarValue'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final arrayValue = this.arrayValue;
    final nullValue = this.nullValue;
    final rowValue = this.rowValue;
    final scalarValue = this.scalarValue;
    return {
      if (arrayValue != null) 'arrayValue': arrayValue,
      if (nullValue != null) 'nullValue': nullValue,
      if (rowValue != null) 'rowValue': rowValue,
      if (scalarValue != null) 'scalarValue': scalarValue,
    };
  }
}

/// A description of the column in the query results.
///
/// @nodoc
class ColumnInfo {
  /// The name of the column description.
  final String? name;

  /// The type of the column description.
  final ColumnType? type;

  ColumnInfo({
    this.name,
    this.type,
  });

  factory ColumnInfo.fromJson(Map<String, dynamic> json) {
    return ColumnInfo(
      name: json['name'] as String?,
      type: json['type'] != null
          ? ColumnType.fromJson(json['type'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final type = this.type;
    return {
      if (name != null) 'name': name,
      if (type != null) 'type': type,
    };
  }
}

/// The data type of the column.
///
/// @nodoc
class ColumnType {
  /// The allowed data types that the column has as it's value.
  final ScalarType? scalarType;

  ColumnType({
    this.scalarType,
  });

  factory ColumnType.fromJson(Map<String, dynamic> json) {
    return ColumnType(
      scalarType: (json['scalarType'] as String?)?.let(ScalarType.fromString),
    );
  }

  Map<String, dynamic> toJson() {
    final scalarType = this.scalarType;
    return {
      if (scalarType != null) 'scalarType': scalarType.value,
    };
  }
}

/// @nodoc
class ScalarType {
  static const boolean = ScalarType._('BOOLEAN');
  static const $int = ScalarType._('INT');
  static const $double = ScalarType._('DOUBLE');
  static const timestamp = ScalarType._('TIMESTAMP');
  static const string = ScalarType._('STRING');

  final String value;

  const ScalarType._(this.value);

  static const values = [boolean, $int, $double, timestamp, string];

  static ScalarType fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ScalarType._(value));

  @override
  bool operator ==(other) => other is ScalarType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The JSON payload of the action.
///
/// @nodoc
class ActionPayload {
  /// The payload of the action in a JSON string.
  final String stringValue;

  ActionPayload({
    required this.stringValue,
  });

  factory ActionPayload.fromJson(Map<String, dynamic> json) {
    return ActionPayload(
      stringValue: (json['stringValue'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final stringValue = this.stringValue;
    return {
      'stringValue': stringValue,
    };
  }
}

/// Contains the encryption configuration information for a workspace.
///
/// @nodoc
class WorkspaceEncryptionConfigurationInfo {
  /// The type of encryption used for the workspace.
  final EncryptionType encryptionType;

  /// The key ARN of the KMS key used for KMS encryption if
  /// <code>encryptionType</code> is <code>KMS_BASED_ENCRYPTION</code>.
  final String? kmsKeyArn;

  WorkspaceEncryptionConfigurationInfo({
    required this.encryptionType,
    this.kmsKeyArn,
  });

  factory WorkspaceEncryptionConfigurationInfo.fromJson(
      Map<String, dynamic> json) {
    return WorkspaceEncryptionConfigurationInfo(
      encryptionType:
          EncryptionType.fromString((json['encryptionType'] as String?) ?? ''),
      kmsKeyArn: json['kmsKeyArn'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final encryptionType = this.encryptionType;
    final kmsKeyArn = this.kmsKeyArn;
    return {
      'encryptionType': encryptionType.value,
      if (kmsKeyArn != null) 'kmsKeyArn': kmsKeyArn,
    };
  }
}

/// Contains statistics about a completed query execution.
///
/// @nodoc
class QueryStatistics {
  /// The total number of bytes scanned during query execution.
  final int bytesScanned;

  /// The total query execution time, in milliseconds.
  final int executionTimeInMillis;

  /// The total number of rows returned by the query.
  final int rowCount;

  QueryStatistics({
    required this.bytesScanned,
    required this.executionTimeInMillis,
    required this.rowCount,
  });

  factory QueryStatistics.fromJson(Map<String, dynamic> json) {
    return QueryStatistics(
      bytesScanned: (json['bytesScanned'] as int?) ?? 0,
      executionTimeInMillis: (json['executionTimeInMillis'] as int?) ?? 0,
      rowCount: (json['rowCount'] as int?) ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    final bytesScanned = this.bytesScanned;
    final executionTimeInMillis = this.executionTimeInMillis;
    final rowCount = this.rowCount;
    return {
      'bytesScanned': bytesScanned,
      'executionTimeInMillis': executionTimeInMillis,
      'rowCount': rowCount,
    };
  }
}

/// Contains an image that is uploaded to IoT SiteWise and available at a URL.
///
/// @nodoc
class ImageLocation {
  /// The ID of the image.
  final String id;

  /// The URL where the image is available. The URL is valid for 15 minutes so
  /// that you can view and download the image
  final String url;

  ImageLocation({
    required this.id,
    required this.url,
  });

  factory ImageLocation.fromJson(Map<String, dynamic> json) {
    return ImageLocation(
      id: (json['id'] as String?) ?? '',
      url: (json['url'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    final url = this.url;
    return {
      'id': id,
      'url': url,
    };
  }
}

/// @nodoc
class AuthMode {
  static const iam = AuthMode._('IAM');
  static const sso = AuthMode._('SSO');

  final String value;

  const AuthMode._(this.value);

  static const values = [iam, sso];

  static AuthMode fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => AuthMode._(value));

  @override
  bool operator ==(other) => other is AuthMode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains detailed execution information for a compute node within a pipeline
/// execution.
///
/// @nodoc
class ComputeNodeExecutionDetails {
  /// The name of the compute node.
  final String computeNodeName;

  /// A list of compute node names that this node depends on.
  final List<String> dependsOn;

  /// The current execution status of the compute node.
  final ComputeNodeExecutionStatus status;

  /// The ARN of the task.
  final String taskArn;

  /// The name of the task executed for this compute node.
  final String taskName;

  /// The task version that executed for this compute node.
  final String taskVersion;

  /// The time the compute node execution completed, in Unix epoch time.
  final DateTime? endTime;

  /// The fully resolved environment variables used for this compute node
  /// execution.
  final Map<String, String>? executionEnvironmentVariables;

  /// The time the compute node execution started, in Unix epoch time.
  final DateTime? startTime;

  ComputeNodeExecutionDetails({
    required this.computeNodeName,
    required this.dependsOn,
    required this.status,
    required this.taskArn,
    required this.taskName,
    required this.taskVersion,
    this.endTime,
    this.executionEnvironmentVariables,
    this.startTime,
  });

  factory ComputeNodeExecutionDetails.fromJson(Map<String, dynamic> json) {
    return ComputeNodeExecutionDetails(
      computeNodeName: (json['computeNodeName'] as String?) ?? '',
      dependsOn: ((json['dependsOn'] as List?) ?? const [])
          .nonNulls
          .map((e) => e as String)
          .toList(),
      status: ComputeNodeExecutionStatus.fromJson(
          (json['status'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      taskArn: (json['taskArn'] as String?) ?? '',
      taskName: (json['taskName'] as String?) ?? '',
      taskVersion: (json['taskVersion'] as String?) ?? '',
      endTime: timeStampFromJson(json['endTime']),
      executionEnvironmentVariables:
          (json['executionEnvironmentVariables'] as Map<String, dynamic>?)
              ?.map((k, e) => MapEntry(k, e as String)),
      startTime: timeStampFromJson(json['startTime']),
    );
  }

  Map<String, dynamic> toJson() {
    final computeNodeName = this.computeNodeName;
    final dependsOn = this.dependsOn;
    final status = this.status;
    final taskArn = this.taskArn;
    final taskName = this.taskName;
    final taskVersion = this.taskVersion;
    final endTime = this.endTime;
    final executionEnvironmentVariables = this.executionEnvironmentVariables;
    final startTime = this.startTime;
    return {
      'computeNodeName': computeNodeName,
      'dependsOn': dependsOn,
      'status': status,
      'taskArn': taskArn,
      'taskName': taskName,
      'taskVersion': taskVersion,
      if (endTime != null) 'endTime': unixTimestampToJson(endTime),
      if (executionEnvironmentVariables != null)
        'executionEnvironmentVariables': executionEnvironmentVariables,
      if (startTime != null) 'startTime': unixTimestampToJson(startTime),
    };
  }
}

/// Current execution status of a compute node within a pipeline execution.
///
/// @nodoc
class ComputeNodeExecutionStatus {
  /// Current state of the compute node execution.
  final ComputeNodeExecutionState state;

  /// Additional information about the compute node's failure. Populated when the
  /// compute node has failed.
  final ComputeNodeExecutionStateDetails? stateDetails;

  ComputeNodeExecutionStatus({
    required this.state,
    this.stateDetails,
  });

  factory ComputeNodeExecutionStatus.fromJson(Map<String, dynamic> json) {
    return ComputeNodeExecutionStatus(
      state: ComputeNodeExecutionState.fromString(
          (json['state'] as String?) ?? ''),
      stateDetails: json['stateDetails'] != null
          ? ComputeNodeExecutionStateDetails.fromJson(
              json['stateDetails'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final state = this.state;
    final stateDetails = this.stateDetails;
    return {
      'state': state.value,
      if (stateDetails != null) 'stateDetails': stateDetails,
    };
  }
}

/// The state of an individual compute node execution.
///
/// @nodoc
class ComputeNodeExecutionState {
  static const notStarted = ComputeNodeExecutionState._('NOT_STARTED');
  static const queued = ComputeNodeExecutionState._('QUEUED');
  static const running = ComputeNodeExecutionState._('RUNNING');
  static const succeeded = ComputeNodeExecutionState._('SUCCEEDED');
  static const failed = ComputeNodeExecutionState._('FAILED');

  final String value;

  const ComputeNodeExecutionState._(this.value);

  static const values = [notStarted, queued, running, succeeded, failed];

  static ComputeNodeExecutionState fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ComputeNodeExecutionState._(value));

  @override
  bool operator ==(other) =>
      other is ComputeNodeExecutionState && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Additional information about a compute node that has failed.
///
/// @nodoc
class ComputeNodeExecutionStateDetails {
  /// Classification of the failure.
  final ComputeNodeErrorCode code;

  /// Human-readable description of why the compute node failed.
  final String message;

  /// Detailed error entries to help diagnose the failure.
  final List<DetailedPipelineError>? details;

  ComputeNodeExecutionStateDetails({
    required this.code,
    required this.message,
    this.details,
  });

  factory ComputeNodeExecutionStateDetails.fromJson(Map<String, dynamic> json) {
    return ComputeNodeExecutionStateDetails(
      code: ComputeNodeErrorCode.fromString((json['code'] as String?) ?? ''),
      message: (json['message'] as String?) ?? '',
      details: (json['details'] as List?)
          ?.nonNulls
          .map((e) => DetailedPipelineError.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final code = this.code;
    final message = this.message;
    final details = this.details;
    return {
      'code': code.value,
      'message': message,
      if (details != null) 'details': details,
    };
  }
}

/// Classification of a compute node execution failure.
///
/// @nodoc
class ComputeNodeErrorCode {
  static const validationError = ComputeNodeErrorCode._('VALIDATION_ERROR');
  static const internalFailure = ComputeNodeErrorCode._('INTERNAL_FAILURE');
  static const executionError = ComputeNodeErrorCode._('EXECUTION_ERROR');
  static const timedOut = ComputeNodeErrorCode._('TIMED_OUT');

  final String value;

  const ComputeNodeErrorCode._(this.value);

  static const values = [
    validationError,
    internalFailure,
    executionError,
    timedOut
  ];

  static ComputeNodeErrorCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ComputeNodeErrorCode._(value));

  @override
  bool operator ==(other) =>
      other is ComputeNodeErrorCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Configuration for the enrichment job defining which analysis type to perform
/// on video time-series data. Currently supports event detection enrichment.
/// Exactly one member must be specified.
///
/// @nodoc
class EnrichmentJobConfiguration {
  /// Event detection configuration that generates embeddings from video
  /// time-series data enabling natural language similarity search on events. The
  /// service processes video data and creates embeddings stored in IoT SiteWise
  /// for semantic querying.
  final EventDetection? eventDetection;

  EnrichmentJobConfiguration({
    this.eventDetection,
  });

  factory EnrichmentJobConfiguration.fromJson(Map<String, dynamic> json) {
    return EnrichmentJobConfiguration(
      eventDetection: json['eventDetection'] != null
          ? EventDetection.fromJson(
              json['eventDetection'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final eventDetection = this.eventDetection;
    return {
      if (eventDetection != null) 'eventDetection': eventDetection,
    };
  }
}

/// Configuration for event detection enrichment on video time-series data.
///
/// Event detection generates embeddings from video data enabling natural
/// language similarity search on events. This allows customers to:
///
/// <ul>
/// <li>Query video events using semantic search after enrichment completes</li>
/// <li>Find relevant video segments through natural language queries</li>
/// <li>Search across video time-series data stored in IoT SiteWise</li>
/// </ul>
/// You must specify the dataset, exactly one time-series identifier
/// (timeSeriesId OR propertyAlias), and trim settings defining the video time
/// window to process.
///
/// @nodoc
class EventDetection {
  /// The IoT SiteWise dataset ID containing the video time-series data to
  /// analyze. Query IoT SiteWise to discover available datasets in your
  /// workspace.
  final String datasetId;

  /// Time range settings defining which portion of the video time-series data to
  /// process. Required to ensure predictable processing time and prevent
  /// analyzing unbounded datasets. Start and end times must be within the
  /// dataset's time bounds.
  final EnrichmentTrimSettings trimSettings;

  /// Human-readable alias for the video time series to analyze (e.g.,
  /// /camera/warehouse/zone-a). Specify either propertyAlias or timeSeriesId, but
  /// not both. Use this when you have configured friendly aliases in IoT SiteWise
  /// for better readability.
  final String? propertyAlias;

  /// Unique system identifier for the video time series to analyze. Specify
  /// either timeSeriesId or propertyAlias, but not both. Use this when you have
  /// the system-generated time series identifier from IoT SiteWise.
  final String? timeSeriesId;

  EventDetection({
    required this.datasetId,
    required this.trimSettings,
    this.propertyAlias,
    this.timeSeriesId,
  });

  factory EventDetection.fromJson(Map<String, dynamic> json) {
    return EventDetection(
      datasetId: (json['datasetId'] as String?) ?? '',
      trimSettings: EnrichmentTrimSettings.fromJson(
          (json['trimSettings'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      propertyAlias: json['propertyAlias'] as String?,
      timeSeriesId: json['timeSeriesId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final datasetId = this.datasetId;
    final trimSettings = this.trimSettings;
    final propertyAlias = this.propertyAlias;
    final timeSeriesId = this.timeSeriesId;
    return {
      'datasetId': datasetId,
      'trimSettings': trimSettings,
      if (propertyAlias != null) 'propertyAlias': propertyAlias,
      if (timeSeriesId != null) 'timeSeriesId': timeSeriesId,
    };
  }
}

/// Time range settings for extracting a specific window of video time-series
/// data to process.
///
/// Trim settings define the time bounds for enrichment and must satisfy:
///
/// <ul>
/// <li>Start and end times must be within the dataset's time bounds</li>
/// <li>Trim settings retrieve fully contained data segments within the
/// specified time range</li>
/// <li>endTime must be greater than startTime</li>
/// <li>Both times should represent valid data ranges in the dataset</li>
/// </ul>
/// Trim settings are required to:
///
/// <ul>
/// <li>Prevent accidentally analyzing unbounded datasets</li>
/// <li>Ensure predictable processing time and costs</li>
/// <li>Allow focused analysis on specific time periods of interest</li>
/// </ul>
///
/// @nodoc
class EnrichmentTrimSettings {
  /// End time for the video analysis time range in nanoseconds since Unix epoch
  /// (TimeInNanos format). Data segments at or before this time are included in
  /// the enrichment. Must be greater than startTime and within the dataset's time
  /// bounds.
  final TimeInNanos endTime;

  /// Start time for the video analysis time range in nanoseconds since Unix epoch
  /// (TimeInNanos format). Data segments at or after this time are included in
  /// the enrichment. Must be within the dataset's time bounds.
  ///
  /// Example (JavaScript): Date.parse('2024-01-01T00:00:00Z') * 1000000 Example
  /// (Python): int(datetime.timestamp() * 1e9)
  final TimeInNanos startTime;

  EnrichmentTrimSettings({
    required this.endTime,
    required this.startTime,
  });

  factory EnrichmentTrimSettings.fromJson(Map<String, dynamic> json) {
    return EnrichmentTrimSettings(
      endTime: TimeInNanos.fromJson(
          (json['endTime'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      startTime: TimeInNanos.fromJson(
          (json['startTime'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final endTime = this.endTime;
    final startTime = this.startTime;
    return {
      'endTime': endTime,
      'startTime': startTime,
    };
  }
}

/// Contains the location where error reports will be written on failure.
///
/// @nodoc
class ExportErrorReportLocation {
  /// The S3 URI prefix for the error report.
  final String s3Uri;

  ExportErrorReportLocation({
    required this.s3Uri,
  });

  factory ExportErrorReportLocation.fromJson(Map<String, dynamic> json) {
    return ExportErrorReportLocation(
      s3Uri: (json['s3Uri'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final s3Uri = this.s3Uri;
    return {
      's3Uri': s3Uri,
    };
  }
}

/// Input source for processing. Specify exactly one option.
///
/// @nodoc
class ProcessingInput {
  /// A dataset containing multiple items to process.
  final DatasetItem? dataset;

  /// List of individual timeseries items to process.
  final List<TimeseriesItem>? timeseries;

  ProcessingInput({
    this.dataset,
    this.timeseries,
  });

  factory ProcessingInput.fromJson(Map<String, dynamic> json) {
    return ProcessingInput(
      dataset: json['dataset'] != null
          ? DatasetItem.fromJson(json['dataset'] as Map<String, dynamic>)
          : null,
      timeseries: (json['timeseries'] as List?)
          ?.nonNulls
          .map((e) => TimeseriesItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final dataset = this.dataset;
    final timeseries = this.timeseries;
    return {
      if (dataset != null) 'dataset': dataset,
      if (timeseries != null) 'timeseries': timeseries,
    };
  }
}

/// A dataset to process.
///
/// @nodoc
class DatasetItem {
  /// The unique identifier for the dataset.
  final String datasetId;

  /// The optional subset of data types to export. If omitted, all data types are
  /// exported.
  final List<ExportDataType>? exportDataTypes;

  /// The trim settings applied to all items in the dataset. When omitted, the
  /// full dataset time range is used.
  final TrimSettings? trimSettings;

  DatasetItem({
    required this.datasetId,
    this.exportDataTypes,
    this.trimSettings,
  });

  factory DatasetItem.fromJson(Map<String, dynamic> json) {
    return DatasetItem(
      datasetId: (json['datasetId'] as String?) ?? '',
      exportDataTypes: (json['exportDataTypes'] as List?)
          ?.nonNulls
          .map((e) => ExportDataType.fromString((e as String)))
          .toList(),
      trimSettings: json['trimSettings'] != null
          ? TrimSettings.fromJson(json['trimSettings'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final datasetId = this.datasetId;
    final exportDataTypes = this.exportDataTypes;
    final trimSettings = this.trimSettings;
    return {
      'datasetId': datasetId,
      if (exportDataTypes != null)
        'exportDataTypes': exportDataTypes.map((e) => e.value).toList(),
      if (trimSettings != null) 'trimSettings': trimSettings,
    };
  }
}

/// Contains settings for trimming content to a specific time range.
///
/// @nodoc
class TrimSettings {
  /// The end time for the trim range. Must be greater than startTime.
  final TimeInNanos endTime;

  /// The start time for the trim range.
  final TimeInNanos startTime;

  TrimSettings({
    required this.endTime,
    required this.startTime,
  });

  factory TrimSettings.fromJson(Map<String, dynamic> json) {
    return TrimSettings(
      endTime: TimeInNanos.fromJson(
          (json['endTime'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      startTime: TimeInNanos.fromJson(
          (json['startTime'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
    );
  }

  Map<String, dynamic> toJson() {
    final endTime = this.endTime;
    final startTime = this.startTime;
    return {
      'endTime': endTime,
      'startTime': startTime,
    };
  }
}

/// Data types that can be exported from a dataset.
///
/// @nodoc
class ExportDataType {
  static const video = ExportDataType._('VIDEO');
  static const telemetry = ExportDataType._('TELEMETRY');
  static const annotation = ExportDataType._('ANNOTATION');

  final String value;

  const ExportDataType._(this.value);

  static const values = [video, telemetry, annotation];

  static ExportDataType fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => ExportDataType._(value));

  @override
  bool operator ==(other) => other is ExportDataType && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A single timeseries item to process. Exactly one of timeSeriesId or
/// propertyAlias must be provided.
///
/// @nodoc
class TimeseriesItem {
  /// The optional format settings for the output.
  final FormatSettings? formatSettings;

  /// The customer-friendly alias for the timeseries. Mutually exclusive with
  /// timeSeriesId.
  final String? propertyAlias;

  /// The unique identifier for the timeseries. Mutually exclusive with
  /// propertyAlias.
  final String? timeSeriesId;

  /// The trim settings for the time range to export. Required for VIDEO and
  /// TELEMETRY data types; optional for ANNOTATION data types.
  final TrimSettings? trimSettings;

  TimeseriesItem({
    this.formatSettings,
    this.propertyAlias,
    this.timeSeriesId,
    this.trimSettings,
  });

  factory TimeseriesItem.fromJson(Map<String, dynamic> json) {
    return TimeseriesItem(
      formatSettings: json['formatSettings'] != null
          ? FormatSettings.fromJson(
              json['formatSettings'] as Map<String, dynamic>)
          : null,
      propertyAlias: json['propertyAlias'] as String?,
      timeSeriesId: json['timeSeriesId'] as String?,
      trimSettings: json['trimSettings'] != null
          ? TrimSettings.fromJson(json['trimSettings'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final formatSettings = this.formatSettings;
    final propertyAlias = this.propertyAlias;
    final timeSeriesId = this.timeSeriesId;
    final trimSettings = this.trimSettings;
    return {
      if (formatSettings != null) 'formatSettings': formatSettings,
      if (propertyAlias != null) 'propertyAlias': propertyAlias,
      if (timeSeriesId != null) 'timeSeriesId': timeSeriesId,
      if (trimSettings != null) 'trimSettings': trimSettings,
    };
  }
}

/// Contains a definition for an action.
///
/// @nodoc
class ActionDefinition {
  /// The ID of the action definition.
  final String actionDefinitionId;

  /// The name of the action definition.
  final String actionName;

  /// The type of the action definition.
  final String actionType;

  ActionDefinition({
    required this.actionDefinitionId,
    required this.actionName,
    required this.actionType,
  });

  factory ActionDefinition.fromJson(Map<String, dynamic> json) {
    return ActionDefinition(
      actionDefinitionId: (json['actionDefinitionId'] as String?) ?? '',
      actionName: (json['actionName'] as String?) ?? '',
      actionType: (json['actionType'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final actionDefinitionId = this.actionDefinitionId;
    final actionName = this.actionName;
    final actionType = this.actionType;
    return {
      'actionDefinitionId': actionDefinitionId,
      'actionName': actionName,
      'actionType': actionType,
    };
  }
}

/// The Amazon S3 destination where errors associated with the job creation
/// request are saved.
///
/// @nodoc
class ErrorReportLocation {
  /// The name of the Amazon S3 bucket to which errors associated with the bulk
  /// import job are sent.
  final String bucket;

  /// Amazon S3 uses the prefix as a folder name to organize data in the bucket.
  /// Each Amazon S3 object has a key that is its unique identifier in the bucket.
  /// Each object in a bucket has exactly one key. The prefix must end with a
  /// forward slash (/). For more information, see <a
  /// href="https://docs.aws.amazon.com/AmazonS3/latest/userguide/using-prefixes.html">Organizing
  /// objects using prefixes</a> in the <i>Amazon Simple Storage Service User
  /// Guide</i>.
  final String prefix;

  ErrorReportLocation({
    required this.bucket,
    required this.prefix,
  });

  factory ErrorReportLocation.fromJson(Map<String, dynamic> json) {
    return ErrorReportLocation(
      bucket: (json['bucket'] as String?) ?? '',
      prefix: (json['prefix'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final bucket = this.bucket;
    final prefix = this.prefix;
    return {
      'bucket': bucket,
      'prefix': prefix,
    };
  }
}

/// Contains the configuration information of a job, such as the file format
/// used to save data in Amazon S3.
///
/// @nodoc
class JobConfiguration {
  /// The file format of the data in S3.
  final FileFormat? fileFormat;

  JobConfiguration({
    this.fileFormat,
  });

  factory JobConfiguration.fromJson(Map<String, dynamic> json) {
    return JobConfiguration(
      fileFormat: json['fileFormat'] != null
          ? FileFormat.fromJson(json['fileFormat'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final fileFormat = this.fileFormat;
    return {
      if (fileFormat != null) 'fileFormat': fileFormat,
    };
  }
}

/// The file format of the data in S3.
///
/// @nodoc
class FileFormat {
  /// The annotation format configuration.
  final Annotation? annotation;

  /// The file is in .CSV format.
  final Csv? csv;

  /// The MP4 format configuration.
  final Mp4? mp4;

  /// The file is in parquet format.
  final Parquet? parquet;

  FileFormat({
    this.annotation,
    this.csv,
    this.mp4,
    this.parquet,
  });

  factory FileFormat.fromJson(Map<String, dynamic> json) {
    return FileFormat(
      annotation: json['annotation'] != null
          ? Annotation.fromJson(json['annotation'] as Map<String, dynamic>)
          : null,
      csv: json['csv'] != null
          ? Csv.fromJson(json['csv'] as Map<String, dynamic>)
          : null,
      mp4: json['mp4'] != null
          ? Mp4.fromJson(json['mp4'] as Map<String, dynamic>)
          : null,
      parquet: json['parquet'] != null
          ? Parquet.fromJson(json['parquet'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final annotation = this.annotation;
    final csv = this.csv;
    final mp4 = this.mp4;
    final parquet = this.parquet;
    return {
      if (annotation != null) 'annotation': annotation,
      if (csv != null) 'csv': csv,
      if (mp4 != null) 'mp4': mp4,
      if (parquet != null) 'parquet': parquet,
    };
  }
}

/// A .CSV file.
///
/// @nodoc
class Csv {
  /// The column names specified in the .csv file.
  final List<ColumnName> columnNames;

  Csv({
    required this.columnNames,
  });

  factory Csv.fromJson(Map<String, dynamic> json) {
    return Csv(
      columnNames: ((json['columnNames'] as List?) ?? const [])
          .nonNulls
          .map((e) => ColumnName.fromString((e as String)))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final columnNames = this.columnNames;
    return {
      'columnNames': columnNames.map((e) => e.value).toList(),
    };
  }
}

/// A parquet file.
///
/// @nodoc
class Parquet {
  Parquet();

  factory Parquet.fromJson(Map<String, dynamic> _) {
    return Parquet();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// The MP4 video format configuration for bulk import files.
///
/// @nodoc
class Mp4 {
  Mp4();

  factory Mp4.fromJson(Map<String, dynamic> _) {
    return Mp4();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// The annotation format configuration for bulk import files.
///
/// @nodoc
class Annotation {
  Annotation();

  factory Annotation.fromJson(Map<String, dynamic> _) {
    return Annotation();
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

/// @nodoc
class ColumnName {
  static const alias = ColumnName._('ALIAS');
  static const assetId = ColumnName._('ASSET_ID');
  static const propertyId = ColumnName._('PROPERTY_ID');
  static const dataType = ColumnName._('DATA_TYPE');
  static const timestampSeconds = ColumnName._('TIMESTAMP_SECONDS');
  static const timestampNanoOffset = ColumnName._('TIMESTAMP_NANO_OFFSET');
  static const quality = ColumnName._('QUALITY');
  static const $value = ColumnName._('VALUE');

  final String value;

  const ColumnName._(this.value);

  static const values = [
    alias,
    assetId,
    propertyId,
    dataType,
    timestampSeconds,
    timestampNanoOffset,
    quality,
    $value
  ];

  static ColumnName fromString(String value) => values
      .firstWhere((e) => e.value == value, orElse: () => ColumnName._(value));

  @override
  bool operator ==(other) => other is ColumnName && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The file in Amazon S3 where your data is saved.
///
/// @nodoc
class File {
  /// The name of the Amazon S3 bucket from which data is imported.
  final String bucket;

  /// The key of the Amazon S3 object that contains your data. Each object has a
  /// key that is a unique identifier. Each object has exactly one key.
  final String key;

  /// The alias associated with the file's time series.
  final String? alias;

  /// The file format of the data in S3.
  final FileFormat? fileFormat;

  /// The nanosecond-precision start time for the file data.
  final TimeInNanos? startTime;

  /// The version ID to identify a specific version of the Amazon S3 object that
  /// contains your data.
  final String? versionId;

  File({
    required this.bucket,
    required this.key,
    this.alias,
    this.fileFormat,
    this.startTime,
    this.versionId,
  });

  factory File.fromJson(Map<String, dynamic> json) {
    return File(
      bucket: (json['bucket'] as String?) ?? '',
      key: (json['key'] as String?) ?? '',
      alias: json['alias'] as String?,
      fileFormat: json['fileFormat'] != null
          ? FileFormat.fromJson(json['fileFormat'] as Map<String, dynamic>)
          : null,
      startTime: json['startTime'] != null
          ? TimeInNanos.fromJson(json['startTime'] as Map<String, dynamic>)
          : null,
      versionId: json['versionId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final bucket = this.bucket;
    final key = this.key;
    final alias = this.alias;
    final fileFormat = this.fileFormat;
    final startTime = this.startTime;
    final versionId = this.versionId;
    return {
      'bucket': bucket,
      'key': key,
      if (alias != null) 'alias': alias,
      if (fileFormat != null) 'fileFormat': fileFormat,
      if (startTime != null) 'startTime': startTime,
      if (versionId != null) 'versionId': versionId,
    };
  }
}

/// Contains asset property information.
///
/// @nodoc
class Property {
  /// The property data type.
  final PropertyDataType dataType;

  /// The ID of the asset property.
  final String id;

  /// The name of the property.
  final String name;

  /// The alias that identifies the property, such as an OPC-UA server data stream
  /// path (for example, <code>/company/windfarm/3/turbine/7/temperature</code>).
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html">Mapping
  /// industrial data streams to asset properties</a> in the <i>IoT SiteWise User
  /// Guide</i>.
  final String? alias;

  /// The external ID of the asset property. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  final String? externalId;

  /// The asset property's notification topic and state. For more information, see
  /// <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetProperty.html">UpdateAssetProperty</a>.
  final PropertyNotification? notification;

  /// The structured path to the property from the root of the asset.
  final List<AssetPropertyPathSegment>? path;

  /// The property type (see <code>PropertyType</code>). A property contains one
  /// type.
  final PropertyType? type;

  /// The unit (such as <code>Newtons</code> or <code>RPM</code>) of the asset
  /// property.
  final String? unit;

  Property({
    required this.dataType,
    required this.id,
    required this.name,
    this.alias,
    this.externalId,
    this.notification,
    this.path,
    this.type,
    this.unit,
  });

  factory Property.fromJson(Map<String, dynamic> json) {
    return Property(
      dataType:
          PropertyDataType.fromString((json['dataType'] as String?) ?? ''),
      id: (json['id'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      alias: json['alias'] as String?,
      externalId: json['externalId'] as String?,
      notification: json['notification'] != null
          ? PropertyNotification.fromJson(
              json['notification'] as Map<String, dynamic>)
          : null,
      path: (json['path'] as List?)
          ?.nonNulls
          .map((e) =>
              AssetPropertyPathSegment.fromJson(e as Map<String, dynamic>))
          .toList(),
      type: json['type'] != null
          ? PropertyType.fromJson(json['type'] as Map<String, dynamic>)
          : null,
      unit: json['unit'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dataType = this.dataType;
    final id = this.id;
    final name = this.name;
    final alias = this.alias;
    final externalId = this.externalId;
    final notification = this.notification;
    final path = this.path;
    final type = this.type;
    final unit = this.unit;
    return {
      'dataType': dataType.value,
      'id': id,
      'name': name,
      if (alias != null) 'alias': alias,
      if (externalId != null) 'externalId': externalId,
      if (notification != null) 'notification': notification,
      if (path != null) 'path': path,
      if (type != null) 'type': type,
      if (unit != null) 'unit': unit,
    };
  }
}

/// Contains information about a composite model property on an asset.
///
/// @nodoc
class CompositeModelProperty {
  final Property assetProperty;

  /// The name of the property.
  final String name;

  /// The type of the composite model that defines this property.
  final String type;

  /// The external ID of the composite model that contains the property. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  final String? externalId;

  /// The ID of the composite model that contains the property.
  final String? id;

  CompositeModelProperty({
    required this.assetProperty,
    required this.name,
    required this.type,
    this.externalId,
    this.id,
  });

  factory CompositeModelProperty.fromJson(Map<String, dynamic> json) {
    return CompositeModelProperty(
      assetProperty: Property.fromJson(
          (json['assetProperty'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      name: (json['name'] as String?) ?? '',
      type: (json['type'] as String?) ?? '',
      externalId: json['externalId'] as String?,
      id: json['id'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final assetProperty = this.assetProperty;
    final name = this.name;
    final type = this.type;
    final externalId = this.externalId;
    final id = this.id;
    return {
      'assetProperty': assetProperty,
      'name': name,
      'type': type,
      if (externalId != null) 'externalId': externalId,
      if (id != null) 'id': id,
    };
  }
}

/// Maps a hierarchy from an interface asset model to a hierarchy in the asset
/// model where the interface is applied.
///
/// @nodoc
class HierarchyMapping {
  /// The ID of the hierarchy in the asset model where the interface is applied.
  final String assetModelHierarchyId;

  /// The ID of the hierarchy in the interface asset model.
  final String interfaceAssetModelHierarchyId;

  HierarchyMapping({
    required this.assetModelHierarchyId,
    required this.interfaceAssetModelHierarchyId,
  });

  factory HierarchyMapping.fromJson(Map<String, dynamic> json) {
    return HierarchyMapping(
      assetModelHierarchyId: (json['assetModelHierarchyId'] as String?) ?? '',
      interfaceAssetModelHierarchyId:
          (json['interfaceAssetModelHierarchyId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final assetModelHierarchyId = this.assetModelHierarchyId;
    final interfaceAssetModelHierarchyId = this.interfaceAssetModelHierarchyId;
    return {
      'assetModelHierarchyId': assetModelHierarchyId,
      'interfaceAssetModelHierarchyId': interfaceAssetModelHierarchyId,
    };
  }
}

/// Metadata for the composition relationship established by using
/// <code>composedAssetModelId</code> in <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_CreateAssetModelCompositeModel.html">
/// <code>CreateAssetModelCompositeModel</code> </a>.
///
/// @nodoc
class CompositionDetails {
  /// An array detailing the composition relationship for this composite model.
  final List<CompositionRelationshipItem>? compositionRelationship;

  CompositionDetails({
    this.compositionRelationship,
  });

  factory CompositionDetails.fromJson(Map<String, dynamic> json) {
    return CompositionDetails(
      compositionRelationship: (json['compositionRelationship'] as List?)
          ?.nonNulls
          .map((e) =>
              CompositionRelationshipItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final compositionRelationship = this.compositionRelationship;
    return {
      if (compositionRelationship != null)
        'compositionRelationship': compositionRelationship,
    };
  }
}

/// Represents a composite model that composed an asset model of type
/// <code>COMPONENT_MODEL</code>.
///
/// @nodoc
class CompositionRelationshipItem {
  /// The ID of the component.
  final String? id;

  CompositionRelationshipItem({
    this.id,
  });

  factory CompositionRelationshipItem.fromJson(Map<String, dynamic> json) {
    return CompositionRelationshipItem(
      id: json['id'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    return {
      if (id != null) 'id': id,
    };
  }
}

/// Contains information about the relationship between an asset model and an
/// interface asset model that is applied to it.
///
/// @nodoc
class InterfaceRelationship {
  /// The ID of the asset model that has the interface applied to it.
  final String id;

  InterfaceRelationship({
    required this.id,
  });

  factory InterfaceRelationship.fromJson(Map<String, dynamic> json) {
    return InterfaceRelationship(
      id: (json['id'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    return {
      'id': id,
    };
  }
}

/// Contains a summary of the composite model for a specific asset.
///
/// @nodoc
class AssetCompositeModelSummary {
  /// A description of the composite model that this summary describes.
  final String description;

  /// The ID of the composite model that this summary describes.
  final String id;

  /// The name of the composite model that this summary describes.
  final String name;

  /// The path that includes all the components of the asset model for the asset.
  final List<AssetCompositeModelPathSegment> path;

  /// The type of asset model.
  ///
  /// <ul>
  /// <li>
  /// <b>ASSET_MODEL</b> – (default) An asset model that you can use to create
  /// assets. Can't be included as a component in another asset model.
  /// </li>
  /// <li>
  /// <b>COMPONENT_MODEL</b> – A reusable component that you can include in the
  /// composite models of other asset models. You can't create assets directly
  /// from this type of asset model.
  /// </li>
  /// </ul>
  final String type;

  /// An external ID to assign to the asset model.
  ///
  /// If the composite model is a derived composite model, or one nested inside a
  /// component model, you can only set the external ID using
  /// <code>UpdateAssetModelCompositeModel</code> and specifying the derived ID of
  /// the model or property from the created model it's a part of.
  final String? externalId;

  AssetCompositeModelSummary({
    required this.description,
    required this.id,
    required this.name,
    required this.path,
    required this.type,
    this.externalId,
  });

  factory AssetCompositeModelSummary.fromJson(Map<String, dynamic> json) {
    return AssetCompositeModelSummary(
      description: (json['description'] as String?) ?? '',
      id: (json['id'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      path: ((json['path'] as List?) ?? const [])
          .nonNulls
          .map((e) => AssetCompositeModelPathSegment.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      type: (json['type'] as String?) ?? '',
      externalId: json['externalId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final description = this.description;
    final id = this.id;
    final name = this.name;
    final path = this.path;
    final type = this.type;
    final externalId = this.externalId;
    return {
      'description': description,
      'id': id,
      'name': name,
      'path': path,
      'type': type,
      if (externalId != null) 'externalId': externalId,
    };
  }
}

/// Contains asset property information.
///
/// @nodoc
class AssetProperty {
  /// The data type of the asset property.
  final PropertyDataType dataType;

  /// The ID of the asset property.
  final String id;

  /// The name of the property.
  final String name;

  /// The alias that identifies the property, such as an OPC-UA server data stream
  /// path (for example, <code>/company/windfarm/3/turbine/7/temperature</code>).
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html">Mapping
  /// industrial data streams to asset properties</a> in the <i>IoT SiteWise User
  /// Guide</i>.
  final String? alias;

  /// The data type of the structure for this property. This parameter exists on
  /// properties that have the <code>STRUCT</code> data type.
  final String? dataTypeSpec;

  /// The external ID of the asset property. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  final String? externalId;

  /// The asset property's notification topic and state. For more information, see
  /// <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetProperty.html">UpdateAssetProperty</a>.
  final PropertyNotification? notification;

  /// The structured path to the property from the root of the asset.
  final List<AssetPropertyPathSegment>? path;

  /// The unit (such as <code>Newtons</code> or <code>RPM</code>) of the asset
  /// property.
  final String? unit;

  AssetProperty({
    required this.dataType,
    required this.id,
    required this.name,
    this.alias,
    this.dataTypeSpec,
    this.externalId,
    this.notification,
    this.path,
    this.unit,
  });

  factory AssetProperty.fromJson(Map<String, dynamic> json) {
    return AssetProperty(
      dataType:
          PropertyDataType.fromString((json['dataType'] as String?) ?? ''),
      id: (json['id'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      alias: json['alias'] as String?,
      dataTypeSpec: json['dataTypeSpec'] as String?,
      externalId: json['externalId'] as String?,
      notification: json['notification'] != null
          ? PropertyNotification.fromJson(
              json['notification'] as Map<String, dynamic>)
          : null,
      path: (json['path'] as List?)
          ?.nonNulls
          .map((e) =>
              AssetPropertyPathSegment.fromJson(e as Map<String, dynamic>))
          .toList(),
      unit: json['unit'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final dataType = this.dataType;
    final id = this.id;
    final name = this.name;
    final alias = this.alias;
    final dataTypeSpec = this.dataTypeSpec;
    final externalId = this.externalId;
    final notification = this.notification;
    final path = this.path;
    final unit = this.unit;
    return {
      'dataType': dataType.value,
      'id': id,
      'name': name,
      if (alias != null) 'alias': alias,
      if (dataTypeSpec != null) 'dataTypeSpec': dataTypeSpec,
      if (externalId != null) 'externalId': externalId,
      if (notification != null) 'notification': notification,
      if (path != null) 'path': path,
      if (unit != null) 'unit': unit,
    };
  }
}

/// Represents one level between a composite model and the root of the asset.
///
/// @nodoc
class AssetCompositeModelPathSegment {
  /// The ID of the path segment.
  final String? id;

  /// The name of the path segment.
  final String? name;

  AssetCompositeModelPathSegment({
    this.id,
    this.name,
  });

  factory AssetCompositeModelPathSegment.fromJson(Map<String, dynamic> json) {
    return AssetCompositeModelPathSegment(
      id: json['id'] as String?,
      name: json['name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final id = this.id;
    final name = this.name;
    return {
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    };
  }
}

/// Contains information about a composite model in an asset. This object
/// contains the asset's properties that you define in the composite model.
///
/// @nodoc
class AssetCompositeModel {
  /// The name of the composite model.
  final String name;

  /// The asset properties that this composite model defines.
  final List<AssetProperty> properties;

  /// The type of the composite model. For alarm composite models, this type is
  /// <code>AWS/ALARM</code>.
  final String type;

  /// The description of the composite model.
  final String? description;

  /// The external ID of the asset composite model. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  final String? externalId;

  /// The ID of the asset composite model.
  final String? id;

  AssetCompositeModel({
    required this.name,
    required this.properties,
    required this.type,
    this.description,
    this.externalId,
    this.id,
  });

  factory AssetCompositeModel.fromJson(Map<String, dynamic> json) {
    return AssetCompositeModel(
      name: (json['name'] as String?) ?? '',
      properties: ((json['properties'] as List?) ?? const [])
          .nonNulls
          .map((e) => AssetProperty.fromJson(e as Map<String, dynamic>))
          .toList(),
      type: (json['type'] as String?) ?? '',
      description: json['description'] as String?,
      externalId: json['externalId'] as String?,
      id: json['id'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final name = this.name;
    final properties = this.properties;
    final type = this.type;
    final description = this.description;
    final externalId = this.externalId;
    final id = this.id;
    return {
      'name': name,
      'properties': properties,
      'type': type,
      if (description != null) 'description': description,
      if (externalId != null) 'externalId': externalId,
      if (id != null) 'id': id,
    };
  }
}

/// Contains an asset model property definition. This property definition is
/// applied to all assets created from the asset model.
///
/// @nodoc
class AssetModelPropertyDefinition {
  /// The data type of the property definition.
  ///
  /// The <code>VIDEO</code>, <code>ANNOTATION</code>, and <code>JSON</code> data
  /// types aren't supported for asset model properties. These types are used only
  /// by time series that store data for datasets in a workspace.
  ///
  /// If you specify <code>STRUCT</code>, you must also specify
  /// <code>dataTypeSpec</code> to identify the type of the structure for this
  /// property.
  final PropertyDataType dataType;

  /// The name of the property definition.
  final String name;

  /// The property definition type (see <code>PropertyType</code>). You can only
  /// specify one type in a property definition.
  final PropertyType type;

  /// The data type of the structure for this property. This parameter is required
  /// on properties that have the <code>STRUCT</code> data type.
  ///
  /// The options for this parameter depend on the type of the composite model in
  /// which you define this property. Use <code>AWS/ALARM_STATE</code> for alarm
  /// state in alarm composite models.
  final String? dataTypeSpec;

  /// An external ID to assign to the property definition. The external ID must be
  /// unique among property definitions within this asset model. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  final String? externalId;

  /// The ID to assign to the asset model property, if desired. IoT SiteWise
  /// automatically generates a unique ID for you, so this parameter is never
  /// required. However, if you prefer to supply your own ID instead, you can
  /// specify it here in UUID format. If you specify your own ID, it must be
  /// globally unique.
  final String? id;

  /// The unit of the property definition, such as <code>Newtons</code> or
  /// <code>RPM</code>.
  final String? unit;

  AssetModelPropertyDefinition({
    required this.dataType,
    required this.name,
    required this.type,
    this.dataTypeSpec,
    this.externalId,
    this.id,
    this.unit,
  });

  Map<String, dynamic> toJson() {
    final dataType = this.dataType;
    final name = this.name;
    final type = this.type;
    final dataTypeSpec = this.dataTypeSpec;
    final externalId = this.externalId;
    final id = this.id;
    final unit = this.unit;
    return {
      'dataType': dataType.value,
      'name': name,
      'type': type,
      if (dataTypeSpec != null) 'dataTypeSpec': dataTypeSpec,
      if (externalId != null) 'externalId': externalId,
      if (id != null) 'id': id,
      if (unit != null) 'unit': unit,
    };
  }
}

/// Contains a composite model definition in an asset model. This composite
/// model definition is applied to all assets created from the asset model.
///
/// @nodoc
class AssetModelCompositeModelDefinition {
  /// The name of the composite model.
  final String name;

  /// The type of the composite model. For alarm composite models, this type is
  /// <code>AWS/ALARM</code>.
  final String type;

  /// The description of the composite model.
  final String? description;

  /// An external ID to assign to the composite model. The external ID must be
  /// unique among composite models within this asset model. For more information,
  /// see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  final String? externalId;

  /// The ID to assign to the composite model, if desired. IoT SiteWise
  /// automatically generates a unique ID for you, so this parameter is never
  /// required. However, if you prefer to supply your own ID instead, you can
  /// specify it here in UUID format. If you specify your own ID, it must be
  /// globally unique.
  final String? id;

  /// The asset property definitions for this composite model.
  final List<AssetModelPropertyDefinition>? properties;

  AssetModelCompositeModelDefinition({
    required this.name,
    required this.type,
    this.description,
    this.externalId,
    this.id,
    this.properties,
  });

  Map<String, dynamic> toJson() {
    final name = this.name;
    final type = this.type;
    final description = this.description;
    final externalId = this.externalId;
    final id = this.id;
    final properties = this.properties;
    return {
      'name': name,
      'type': type,
      if (description != null) 'description': description,
      if (externalId != null) 'externalId': externalId,
      if (id != null) 'id': id,
      if (properties != null) 'properties': properties,
    };
  }
}

/// Contains an asset model hierarchy used in asset model creation. An asset
/// model hierarchy determines the kind (or type) of asset that can belong to a
/// hierarchy.
///
/// @nodoc
class AssetModelHierarchyDefinition {
  /// The ID of an asset model for this hierarchy. This can be either the actual
  /// ID in UUID format, or else <code>externalId:</code> followed by the external
  /// ID, if it has one. For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references">Referencing
  /// objects with external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  final String childAssetModelId;

  /// The name of the asset model hierarchy definition (as specified in the <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_CreateAssetModel.html">CreateAssetModel</a>
  /// or <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetModel.html">UpdateAssetModel</a>
  /// API operation).
  final String name;

  /// An external ID to assign to the asset model hierarchy. The external ID must
  /// be unique among asset model hierarchies within this asset model. For more
  /// information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids">Using
  /// external IDs</a> in the <i>IoT SiteWise User Guide</i>.
  final String? externalId;

  /// The ID to assign to the asset model hierarchy, if desired. IoT SiteWise
  /// automatically generates a unique ID for you, so this parameter is never
  /// required. However, if you prefer to supply your own ID instead, you can
  /// specify it here in UUID format. If you specify your own ID, it must be
  /// globally unique.
  final String? id;

  AssetModelHierarchyDefinition({
    required this.childAssetModelId,
    required this.name,
    this.externalId,
    this.id,
  });

  Map<String, dynamic> toJson() {
    final childAssetModelId = this.childAssetModelId;
    final name = this.name;
    final externalId = this.externalId;
    final id = this.id;
    return {
      'childAssetModelId': childAssetModelId,
      'name': name,
      if (externalId != null) 'externalId': externalId,
      if (id != null) 'id': id,
    };
  }
}

/// Contains error information for asset property value entries that are
/// associated with the <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchPutAssetPropertyValue.html">BatchPutAssetPropertyValue</a>
/// API.
///
/// @nodoc
class BatchPutAssetPropertyErrorEntry {
  /// The ID of the failed entry.
  final String entryId;

  /// The list of update property value errors.
  final List<BatchPutAssetPropertyError> errors;

  BatchPutAssetPropertyErrorEntry({
    required this.entryId,
    required this.errors,
  });

  factory BatchPutAssetPropertyErrorEntry.fromJson(Map<String, dynamic> json) {
    return BatchPutAssetPropertyErrorEntry(
      entryId: (json['entryId'] as String?) ?? '',
      errors: ((json['errors'] as List?) ?? const [])
          .nonNulls
          .map((e) =>
              BatchPutAssetPropertyError.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final entryId = this.entryId;
    final errors = this.errors;
    return {
      'entryId': entryId,
      'errors': errors,
    };
  }
}

/// Contains error information from updating a batch of asset property values.
///
/// @nodoc
class BatchPutAssetPropertyError {
  /// The error code.
  final BatchPutAssetPropertyValueErrorCode errorCode;

  /// The associated error message.
  final String errorMessage;

  /// A list of timestamps for each error, if any.
  final List<TimeInNanos> timestamps;

  BatchPutAssetPropertyError({
    required this.errorCode,
    required this.errorMessage,
    required this.timestamps,
  });

  factory BatchPutAssetPropertyError.fromJson(Map<String, dynamic> json) {
    return BatchPutAssetPropertyError(
      errorCode: BatchPutAssetPropertyValueErrorCode.fromString(
          (json['errorCode'] as String?) ?? ''),
      errorMessage: (json['errorMessage'] as String?) ?? '',
      timestamps: ((json['timestamps'] as List?) ?? const [])
          .nonNulls
          .map((e) => TimeInNanos.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    final timestamps = this.timestamps;
    return {
      'errorCode': errorCode.value,
      'errorMessage': errorMessage,
      'timestamps': timestamps,
    };
  }
}

/// @nodoc
class BatchPutAssetPropertyValueErrorCode {
  static const resourceNotFoundException =
      BatchPutAssetPropertyValueErrorCode._('ResourceNotFoundException');
  static const invalidRequestException =
      BatchPutAssetPropertyValueErrorCode._('InvalidRequestException');
  static const internalFailureException =
      BatchPutAssetPropertyValueErrorCode._('InternalFailureException');
  static const serviceUnavailableException =
      BatchPutAssetPropertyValueErrorCode._('ServiceUnavailableException');
  static const throttlingException =
      BatchPutAssetPropertyValueErrorCode._('ThrottlingException');
  static const limitExceededException =
      BatchPutAssetPropertyValueErrorCode._('LimitExceededException');
  static const conflictingOperationException =
      BatchPutAssetPropertyValueErrorCode._('ConflictingOperationException');
  static const timestampOutOfRangeException =
      BatchPutAssetPropertyValueErrorCode._('TimestampOutOfRangeException');
  static const accessDeniedException =
      BatchPutAssetPropertyValueErrorCode._('AccessDeniedException');

  final String value;

  const BatchPutAssetPropertyValueErrorCode._(this.value);

  static const values = [
    resourceNotFoundException,
    invalidRequestException,
    internalFailureException,
    serviceUnavailableException,
    throttlingException,
    limitExceededException,
    conflictingOperationException,
    timestampOutOfRangeException,
    accessDeniedException
  ];

  static BatchPutAssetPropertyValueErrorCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => BatchPutAssetPropertyValueErrorCode._(value));

  @override
  bool operator ==(other) =>
      other is BatchPutAssetPropertyValueErrorCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains a list of value updates for an asset property in the list of asset
/// entries consumed by the <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchPutAssetPropertyValue.html">BatchPutAssetPropertyValue</a>
/// API operation.
///
/// @nodoc
class PutAssetPropertyValueEntry {
  /// The user specified ID for the entry. You can use this ID to identify which
  /// entries failed.
  final String entryId;

  /// The list of property values to upload. You can specify up to 10
  /// <code>propertyValues</code> array elements.
  final List<AssetPropertyValue> propertyValues;

  /// The ID of the asset to update.
  final String? assetId;

  /// The alias that identifies the property, such as an OPC-UA server data stream
  /// path (for example, <code>/company/windfarm/3/turbine/7/temperature</code>).
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html">Mapping
  /// industrial data streams to asset properties</a> in the <i>IoT SiteWise User
  /// Guide</i>.
  final String? propertyAlias;

  /// The ID of the asset property for this entry.
  final String? propertyId;

  PutAssetPropertyValueEntry({
    required this.entryId,
    required this.propertyValues,
    this.assetId,
    this.propertyAlias,
    this.propertyId,
  });

  Map<String, dynamic> toJson() {
    final entryId = this.entryId;
    final propertyValues = this.propertyValues;
    final assetId = this.assetId;
    final propertyAlias = this.propertyAlias;
    final propertyId = this.propertyId;
    return {
      'entryId': entryId,
      'propertyValues': propertyValues,
      if (assetId != null) 'assetId': assetId,
      if (propertyAlias != null) 'propertyAlias': propertyAlias,
      if (propertyId != null) 'propertyId': propertyId,
    };
  }
}

/// Contains information for an entry that has been processed by the previous <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyValue.html">BatchGetAssetPropertyValueHistory</a>
/// request.
///
/// @nodoc
class BatchGetAssetPropertyValueHistorySkippedEntry {
  /// The completion status of each entry that is associated with the <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyValueHistory.html">BatchGetAssetPropertyValueHistory</a>
  /// API.
  final BatchEntryCompletionStatus completionStatus;

  /// The ID of the entry.
  final String entryId;

  /// The error information, such as the error code and the timestamp.
  final BatchGetAssetPropertyValueHistoryErrorInfo? errorInfo;

  BatchGetAssetPropertyValueHistorySkippedEntry({
    required this.completionStatus,
    required this.entryId,
    this.errorInfo,
  });

  factory BatchGetAssetPropertyValueHistorySkippedEntry.fromJson(
      Map<String, dynamic> json) {
    return BatchGetAssetPropertyValueHistorySkippedEntry(
      completionStatus: BatchEntryCompletionStatus.fromString(
          (json['completionStatus'] as String?) ?? ''),
      entryId: (json['entryId'] as String?) ?? '',
      errorInfo: json['errorInfo'] != null
          ? BatchGetAssetPropertyValueHistoryErrorInfo.fromJson(
              json['errorInfo'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final completionStatus = this.completionStatus;
    final entryId = this.entryId;
    final errorInfo = this.errorInfo;
    return {
      'completionStatus': completionStatus.value,
      'entryId': entryId,
      if (errorInfo != null) 'errorInfo': errorInfo,
    };
  }
}

/// @nodoc
class BatchEntryCompletionStatus {
  static const success = BatchEntryCompletionStatus._('SUCCESS');
  static const error = BatchEntryCompletionStatus._('ERROR');

  final String value;

  const BatchEntryCompletionStatus._(this.value);

  static const values = [success, error];

  static BatchEntryCompletionStatus fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => BatchEntryCompletionStatus._(value));

  @override
  bool operator ==(other) =>
      other is BatchEntryCompletionStatus && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// The error information, such as the error code and the timestamp.
///
/// @nodoc
class BatchGetAssetPropertyValueHistoryErrorInfo {
  /// The error code.
  final BatchGetAssetPropertyValueHistoryErrorCode errorCode;

  /// The date the error occurred, in Unix epoch time.
  final DateTime errorTimestamp;

  BatchGetAssetPropertyValueHistoryErrorInfo({
    required this.errorCode,
    required this.errorTimestamp,
  });

  factory BatchGetAssetPropertyValueHistoryErrorInfo.fromJson(
      Map<String, dynamic> json) {
    return BatchGetAssetPropertyValueHistoryErrorInfo(
      errorCode: BatchGetAssetPropertyValueHistoryErrorCode.fromString(
          (json['errorCode'] as String?) ?? ''),
      errorTimestamp: nonNullableTimeStampFromJson(json['errorTimestamp'] ?? 0),
    );
  }

  Map<String, dynamic> toJson() {
    final errorCode = this.errorCode;
    final errorTimestamp = this.errorTimestamp;
    return {
      'errorCode': errorCode.value,
      'errorTimestamp': unixTimestampToJson(errorTimestamp),
    };
  }
}

/// @nodoc
class BatchGetAssetPropertyValueHistoryErrorCode {
  static const resourceNotFoundException =
      BatchGetAssetPropertyValueHistoryErrorCode._('ResourceNotFoundException');
  static const invalidRequestException =
      BatchGetAssetPropertyValueHistoryErrorCode._('InvalidRequestException');
  static const accessDeniedException =
      BatchGetAssetPropertyValueHistoryErrorCode._('AccessDeniedException');

  final String value;

  const BatchGetAssetPropertyValueHistoryErrorCode._(this.value);

  static const values = [
    resourceNotFoundException,
    invalidRequestException,
    accessDeniedException
  ];

  static BatchGetAssetPropertyValueHistoryErrorCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => BatchGetAssetPropertyValueHistoryErrorCode._(value));

  @override
  bool operator ==(other) =>
      other is BatchGetAssetPropertyValueHistoryErrorCode &&
      other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains success information for an entry that is associated with the <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyValue.html">BatchGetAssetPropertyValueHistory</a>
/// API.
///
/// @nodoc
class BatchGetAssetPropertyValueHistorySuccessEntry {
  /// The requested historical values for the specified asset property.
  final List<AssetPropertyValue> assetPropertyValueHistory;

  /// The ID of the entry.
  final String entryId;

  BatchGetAssetPropertyValueHistorySuccessEntry({
    required this.assetPropertyValueHistory,
    required this.entryId,
  });

  factory BatchGetAssetPropertyValueHistorySuccessEntry.fromJson(
      Map<String, dynamic> json) {
    return BatchGetAssetPropertyValueHistorySuccessEntry(
      assetPropertyValueHistory: ((json['assetPropertyValueHistory']
                  as List?) ??
              const [])
          .nonNulls
          .map((e) => AssetPropertyValue.fromJson(e as Map<String, dynamic>))
          .toList(),
      entryId: (json['entryId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final assetPropertyValueHistory = this.assetPropertyValueHistory;
    final entryId = this.entryId;
    return {
      'assetPropertyValueHistory': assetPropertyValueHistory,
      'entryId': entryId,
    };
  }
}

/// A list of the errors (if any) associated with the batch request. Each error
/// entry contains the <code>entryId</code> of the entry that failed.
///
/// @nodoc
class BatchGetAssetPropertyValueHistoryErrorEntry {
  /// The ID of the entry.
  final String entryId;

  /// The error code.
  final BatchGetAssetPropertyValueHistoryErrorCode errorCode;

  /// The associated error message.
  final String errorMessage;

  BatchGetAssetPropertyValueHistoryErrorEntry({
    required this.entryId,
    required this.errorCode,
    required this.errorMessage,
  });

  factory BatchGetAssetPropertyValueHistoryErrorEntry.fromJson(
      Map<String, dynamic> json) {
    return BatchGetAssetPropertyValueHistoryErrorEntry(
      entryId: (json['entryId'] as String?) ?? '',
      errorCode: BatchGetAssetPropertyValueHistoryErrorCode.fromString(
          (json['errorCode'] as String?) ?? ''),
      errorMessage: (json['errorMessage'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final entryId = this.entryId;
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    return {
      'entryId': entryId,
      'errorCode': errorCode.value,
      'errorMessage': errorMessage,
    };
  }
}

/// Contains information for an asset property historical value entry that is
/// associated with the <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyValue.html">BatchGetAssetPropertyValueHistory</a>
/// API.
///
/// To identify an asset property, you must specify one of the following:
///
/// <ul>
/// <li>
/// The <code>assetId</code> and <code>propertyId</code> of an asset property.
/// </li>
/// <li>
/// A <code>propertyAlias</code>, which is a data stream alias (for example,
/// <code>/company/windfarm/3/turbine/7/temperature</code>). To define an asset
/// property's alias, see <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetProperty.html">UpdateAssetProperty</a>.
/// </li>
/// </ul>
///
/// @nodoc
class BatchGetAssetPropertyValueHistoryEntry {
  /// The ID of the entry.
  final String entryId;

  /// The ID of the asset in which the asset property was created.
  final String? assetId;

  /// The inclusive end of the range from which to query historical data,
  /// expressed in seconds in Unix epoch time.
  final DateTime? endDate;

  /// The alias that identifies the property, such as an OPC-UA server data stream
  /// path (for example, <code>/company/windfarm/3/turbine/7/temperature</code>).
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html">Mapping
  /// industrial data streams to asset properties</a> in the <i>IoT SiteWise User
  /// Guide</i>.
  final String? propertyAlias;

  /// The ID of the asset property, in UUID format.
  final String? propertyId;

  /// The quality by which to filter asset data.
  final List<Quality>? qualities;

  /// The exclusive start of the range from which to query historical data,
  /// expressed in seconds in Unix epoch time.
  final DateTime? startDate;

  /// The chronological sorting order of the requested information.
  ///
  /// Default: <code>ASCENDING</code>
  final TimeOrdering? timeOrdering;

  BatchGetAssetPropertyValueHistoryEntry({
    required this.entryId,
    this.assetId,
    this.endDate,
    this.propertyAlias,
    this.propertyId,
    this.qualities,
    this.startDate,
    this.timeOrdering,
  });

  Map<String, dynamic> toJson() {
    final entryId = this.entryId;
    final assetId = this.assetId;
    final endDate = this.endDate;
    final propertyAlias = this.propertyAlias;
    final propertyId = this.propertyId;
    final qualities = this.qualities;
    final startDate = this.startDate;
    final timeOrdering = this.timeOrdering;
    return {
      'entryId': entryId,
      if (assetId != null) 'assetId': assetId,
      if (endDate != null) 'endDate': unixTimestampToJson(endDate),
      if (propertyAlias != null) 'propertyAlias': propertyAlias,
      if (propertyId != null) 'propertyId': propertyId,
      if (qualities != null)
        'qualities': qualities.map((e) => e.value).toList(),
      if (startDate != null) 'startDate': unixTimestampToJson(startDate),
      if (timeOrdering != null) 'timeOrdering': timeOrdering.value,
    };
  }
}

/// Contains information for an entry that has been processed by the previous <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyValue.html">BatchGetAssetPropertyValue</a>
/// request.
///
/// @nodoc
class BatchGetAssetPropertyValueSkippedEntry {
  /// The completion status of each entry that is associated with the <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyValue.html">BatchGetAssetPropertyValue</a>
  /// request.
  final BatchEntryCompletionStatus completionStatus;

  /// The ID of the entry.
  final String entryId;

  /// The error information, such as the error code and the timestamp.
  final BatchGetAssetPropertyValueErrorInfo? errorInfo;

  BatchGetAssetPropertyValueSkippedEntry({
    required this.completionStatus,
    required this.entryId,
    this.errorInfo,
  });

  factory BatchGetAssetPropertyValueSkippedEntry.fromJson(
      Map<String, dynamic> json) {
    return BatchGetAssetPropertyValueSkippedEntry(
      completionStatus: BatchEntryCompletionStatus.fromString(
          (json['completionStatus'] as String?) ?? ''),
      entryId: (json['entryId'] as String?) ?? '',
      errorInfo: json['errorInfo'] != null
          ? BatchGetAssetPropertyValueErrorInfo.fromJson(
              json['errorInfo'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final completionStatus = this.completionStatus;
    final entryId = this.entryId;
    final errorInfo = this.errorInfo;
    return {
      'completionStatus': completionStatus.value,
      'entryId': entryId,
      if (errorInfo != null) 'errorInfo': errorInfo,
    };
  }
}

/// The error information, such as the error code and the timestamp.
///
/// @nodoc
class BatchGetAssetPropertyValueErrorInfo {
  /// The error code.
  final BatchGetAssetPropertyValueErrorCode errorCode;

  /// The date the error occurred, in Unix epoch time.
  final DateTime errorTimestamp;

  BatchGetAssetPropertyValueErrorInfo({
    required this.errorCode,
    required this.errorTimestamp,
  });

  factory BatchGetAssetPropertyValueErrorInfo.fromJson(
      Map<String, dynamic> json) {
    return BatchGetAssetPropertyValueErrorInfo(
      errorCode: BatchGetAssetPropertyValueErrorCode.fromString(
          (json['errorCode'] as String?) ?? ''),
      errorTimestamp: nonNullableTimeStampFromJson(json['errorTimestamp'] ?? 0),
    );
  }

  Map<String, dynamic> toJson() {
    final errorCode = this.errorCode;
    final errorTimestamp = this.errorTimestamp;
    return {
      'errorCode': errorCode.value,
      'errorTimestamp': unixTimestampToJson(errorTimestamp),
    };
  }
}

/// @nodoc
class BatchGetAssetPropertyValueErrorCode {
  static const resourceNotFoundException =
      BatchGetAssetPropertyValueErrorCode._('ResourceNotFoundException');
  static const invalidRequestException =
      BatchGetAssetPropertyValueErrorCode._('InvalidRequestException');
  static const accessDeniedException =
      BatchGetAssetPropertyValueErrorCode._('AccessDeniedException');

  final String value;

  const BatchGetAssetPropertyValueErrorCode._(this.value);

  static const values = [
    resourceNotFoundException,
    invalidRequestException,
    accessDeniedException
  ];

  static BatchGetAssetPropertyValueErrorCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => BatchGetAssetPropertyValueErrorCode._(value));

  @override
  bool operator ==(other) =>
      other is BatchGetAssetPropertyValueErrorCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains success information for an entry that is associated with the <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyValue.html">BatchGetAssetPropertyValue</a>
/// API.
///
/// @nodoc
class BatchGetAssetPropertyValueSuccessEntry {
  /// The ID of the entry.
  final String entryId;
  final AssetPropertyValue? assetPropertyValue;

  BatchGetAssetPropertyValueSuccessEntry({
    required this.entryId,
    this.assetPropertyValue,
  });

  factory BatchGetAssetPropertyValueSuccessEntry.fromJson(
      Map<String, dynamic> json) {
    return BatchGetAssetPropertyValueSuccessEntry(
      entryId: (json['entryId'] as String?) ?? '',
      assetPropertyValue: json['assetPropertyValue'] != null
          ? AssetPropertyValue.fromJson(
              json['assetPropertyValue'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final entryId = this.entryId;
    final assetPropertyValue = this.assetPropertyValue;
    return {
      'entryId': entryId,
      if (assetPropertyValue != null) 'assetPropertyValue': assetPropertyValue,
    };
  }
}

/// Contains error information for an asset property value entry that is
/// associated with the <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyValue.html">BatchGetAssetPropertyValue</a>
/// API.
///
/// @nodoc
class BatchGetAssetPropertyValueErrorEntry {
  /// The ID of the entry.
  final String entryId;

  /// The error code.
  final BatchGetAssetPropertyValueErrorCode errorCode;

  /// The associated error message.
  final String errorMessage;

  BatchGetAssetPropertyValueErrorEntry({
    required this.entryId,
    required this.errorCode,
    required this.errorMessage,
  });

  factory BatchGetAssetPropertyValueErrorEntry.fromJson(
      Map<String, dynamic> json) {
    return BatchGetAssetPropertyValueErrorEntry(
      entryId: (json['entryId'] as String?) ?? '',
      errorCode: BatchGetAssetPropertyValueErrorCode.fromString(
          (json['errorCode'] as String?) ?? ''),
      errorMessage: (json['errorMessage'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final entryId = this.entryId;
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    return {
      'entryId': entryId,
      'errorCode': errorCode.value,
      'errorMessage': errorMessage,
    };
  }
}

/// Contains information for an asset property value entry that is associated
/// with the <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyValue.html">BatchGetAssetPropertyValue</a>
/// API.
///
/// To identify an asset property, you must specify one of the following:
///
/// <ul>
/// <li>
/// The <code>assetId</code> and <code>propertyId</code> of an asset property.
/// </li>
/// <li>
/// A <code>propertyAlias</code>, which is a data stream alias (for example,
/// <code>/company/windfarm/3/turbine/7/temperature</code>). To define an asset
/// property's alias, see <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetProperty.html">UpdateAssetProperty</a>.
/// </li>
/// </ul>
///
/// @nodoc
class BatchGetAssetPropertyValueEntry {
  /// The ID of the entry.
  final String entryId;

  /// The ID of the asset in which the asset property was created.
  final String? assetId;

  /// The alias that identifies the property, such as an OPC-UA server data stream
  /// path (for example, <code>/company/windfarm/3/turbine/7/temperature</code>).
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html">Mapping
  /// industrial data streams to asset properties</a> in the <i>IoT SiteWise User
  /// Guide</i>.
  final String? propertyAlias;

  /// The ID of the asset property, in UUID format.
  final String? propertyId;

  BatchGetAssetPropertyValueEntry({
    required this.entryId,
    this.assetId,
    this.propertyAlias,
    this.propertyId,
  });

  Map<String, dynamic> toJson() {
    final entryId = this.entryId;
    final assetId = this.assetId;
    final propertyAlias = this.propertyAlias;
    final propertyId = this.propertyId;
    return {
      'entryId': entryId,
      if (assetId != null) 'assetId': assetId,
      if (propertyAlias != null) 'propertyAlias': propertyAlias,
      if (propertyId != null) 'propertyId': propertyId,
    };
  }
}

/// Contains information for an entry that has been processed by the previous <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyAggregates.html">BatchGetAssetPropertyAggregates</a>
/// request.
///
/// @nodoc
class BatchGetAssetPropertyAggregatesSkippedEntry {
  /// The completion status of each entry that is associated with the <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyAggregates.html">BatchGetAssetPropertyAggregates</a>
  /// API.
  final BatchEntryCompletionStatus completionStatus;

  /// The ID of the entry.
  final String entryId;

  /// The error information, such as the error code and the timestamp.
  final BatchGetAssetPropertyAggregatesErrorInfo? errorInfo;

  BatchGetAssetPropertyAggregatesSkippedEntry({
    required this.completionStatus,
    required this.entryId,
    this.errorInfo,
  });

  factory BatchGetAssetPropertyAggregatesSkippedEntry.fromJson(
      Map<String, dynamic> json) {
    return BatchGetAssetPropertyAggregatesSkippedEntry(
      completionStatus: BatchEntryCompletionStatus.fromString(
          (json['completionStatus'] as String?) ?? ''),
      entryId: (json['entryId'] as String?) ?? '',
      errorInfo: json['errorInfo'] != null
          ? BatchGetAssetPropertyAggregatesErrorInfo.fromJson(
              json['errorInfo'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final completionStatus = this.completionStatus;
    final entryId = this.entryId;
    final errorInfo = this.errorInfo;
    return {
      'completionStatus': completionStatus.value,
      'entryId': entryId,
      if (errorInfo != null) 'errorInfo': errorInfo,
    };
  }
}

/// Contains the error code and the timestamp for an asset property aggregate
/// entry that is associated with the <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyAggregates.html">BatchGetAssetPropertyAggregates</a>
/// API.
///
/// @nodoc
class BatchGetAssetPropertyAggregatesErrorInfo {
  /// The error code.
  final BatchGetAssetPropertyAggregatesErrorCode errorCode;

  /// The date the error occurred, in Unix epoch time.
  final DateTime errorTimestamp;

  BatchGetAssetPropertyAggregatesErrorInfo({
    required this.errorCode,
    required this.errorTimestamp,
  });

  factory BatchGetAssetPropertyAggregatesErrorInfo.fromJson(
      Map<String, dynamic> json) {
    return BatchGetAssetPropertyAggregatesErrorInfo(
      errorCode: BatchGetAssetPropertyAggregatesErrorCode.fromString(
          (json['errorCode'] as String?) ?? ''),
      errorTimestamp: nonNullableTimeStampFromJson(json['errorTimestamp'] ?? 0),
    );
  }

  Map<String, dynamic> toJson() {
    final errorCode = this.errorCode;
    final errorTimestamp = this.errorTimestamp;
    return {
      'errorCode': errorCode.value,
      'errorTimestamp': unixTimestampToJson(errorTimestamp),
    };
  }
}

/// @nodoc
class BatchGetAssetPropertyAggregatesErrorCode {
  static const resourceNotFoundException =
      BatchGetAssetPropertyAggregatesErrorCode._('ResourceNotFoundException');
  static const invalidRequestException =
      BatchGetAssetPropertyAggregatesErrorCode._('InvalidRequestException');
  static const accessDeniedException =
      BatchGetAssetPropertyAggregatesErrorCode._('AccessDeniedException');

  final String value;

  const BatchGetAssetPropertyAggregatesErrorCode._(this.value);

  static const values = [
    resourceNotFoundException,
    invalidRequestException,
    accessDeniedException
  ];

  static BatchGetAssetPropertyAggregatesErrorCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => BatchGetAssetPropertyAggregatesErrorCode._(value));

  @override
  bool operator ==(other) =>
      other is BatchGetAssetPropertyAggregatesErrorCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains success information for an entry that is associated with the <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyAggregates.html">BatchGetAssetPropertyAggregates</a>
/// API.
///
/// @nodoc
class BatchGetAssetPropertyAggregatesSuccessEntry {
  /// The requested aggregated asset property values (for example, average,
  /// minimum, and maximum).
  final List<AggregatedValue> aggregatedValues;

  /// The ID of the entry.
  final String entryId;

  BatchGetAssetPropertyAggregatesSuccessEntry({
    required this.aggregatedValues,
    required this.entryId,
  });

  factory BatchGetAssetPropertyAggregatesSuccessEntry.fromJson(
      Map<String, dynamic> json) {
    return BatchGetAssetPropertyAggregatesSuccessEntry(
      aggregatedValues: ((json['aggregatedValues'] as List?) ?? const [])
          .nonNulls
          .map((e) => AggregatedValue.fromJson(e as Map<String, dynamic>))
          .toList(),
      entryId: (json['entryId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final aggregatedValues = this.aggregatedValues;
    final entryId = this.entryId;
    return {
      'aggregatedValues': aggregatedValues,
      'entryId': entryId,
    };
  }
}

/// Contains error information for an asset property aggregate entry that is
/// associated with the <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyAggregates.html">BatchGetAssetPropertyAggregates</a>
/// API.
///
/// @nodoc
class BatchGetAssetPropertyAggregatesErrorEntry {
  /// The ID of the entry.
  final String entryId;

  /// The error code.
  final BatchGetAssetPropertyAggregatesErrorCode errorCode;

  /// The associated error message.
  final String errorMessage;

  BatchGetAssetPropertyAggregatesErrorEntry({
    required this.entryId,
    required this.errorCode,
    required this.errorMessage,
  });

  factory BatchGetAssetPropertyAggregatesErrorEntry.fromJson(
      Map<String, dynamic> json) {
    return BatchGetAssetPropertyAggregatesErrorEntry(
      entryId: (json['entryId'] as String?) ?? '',
      errorCode: BatchGetAssetPropertyAggregatesErrorCode.fromString(
          (json['errorCode'] as String?) ?? ''),
      errorMessage: (json['errorMessage'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final entryId = this.entryId;
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    return {
      'entryId': entryId,
      'errorCode': errorCode.value,
      'errorMessage': errorMessage,
    };
  }
}

/// Contains information for an asset property aggregate entry that is
/// associated with the <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyAggregates.html">BatchGetAssetPropertyAggregates</a>
/// API.
///
/// To identify an asset property, you must specify one of the following:
///
/// <ul>
/// <li>
/// The <code>assetId</code> and <code>propertyId</code> of an asset property.
/// </li>
/// <li>
/// A <code>propertyAlias</code>, which is a data stream alias (for example,
/// <code>/company/windfarm/3/turbine/7/temperature</code>). To define an asset
/// property's alias, see <a
/// href="https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetProperty.html">UpdateAssetProperty</a>.
/// </li>
/// </ul>
///
/// @nodoc
class BatchGetAssetPropertyAggregatesEntry {
  /// The data aggregating function.
  final List<AggregateType> aggregateTypes;

  /// The inclusive end of the range from which to query historical data,
  /// expressed in seconds in Unix epoch time.
  final DateTime endDate;

  /// The ID of the entry.
  final String entryId;

  /// The time interval over which to aggregate data.
  final String resolution;

  /// The exclusive start of the range from which to query historical data,
  /// expressed in seconds in Unix epoch time.
  final DateTime startDate;

  /// The ID of the asset in which the asset property was created.
  final String? assetId;

  /// The alias that identifies the property, such as an OPC-UA server data stream
  /// path (for example, <code>/company/windfarm/3/turbine/7/temperature</code>).
  /// For more information, see <a
  /// href="https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html">Mapping
  /// industrial data streams to asset properties</a> in the <i>IoT SiteWise User
  /// Guide</i>.
  final String? propertyAlias;

  /// The ID of the asset property, in UUID format.
  final String? propertyId;

  /// The quality by which to filter asset data.
  final List<Quality>? qualities;

  /// The chronological sorting order of the requested information.
  ///
  /// Default: <code>ASCENDING</code>
  final TimeOrdering? timeOrdering;

  BatchGetAssetPropertyAggregatesEntry({
    required this.aggregateTypes,
    required this.endDate,
    required this.entryId,
    required this.resolution,
    required this.startDate,
    this.assetId,
    this.propertyAlias,
    this.propertyId,
    this.qualities,
    this.timeOrdering,
  });

  Map<String, dynamic> toJson() {
    final aggregateTypes = this.aggregateTypes;
    final endDate = this.endDate;
    final entryId = this.entryId;
    final resolution = this.resolution;
    final startDate = this.startDate;
    final assetId = this.assetId;
    final propertyAlias = this.propertyAlias;
    final propertyId = this.propertyId;
    final qualities = this.qualities;
    final timeOrdering = this.timeOrdering;
    return {
      'aggregateTypes': aggregateTypes.map((e) => e.value).toList(),
      'endDate': unixTimestampToJson(endDate),
      'entryId': entryId,
      'resolution': resolution,
      'startDate': unixTimestampToJson(startDate),
      if (assetId != null) 'assetId': assetId,
      if (propertyAlias != null) 'propertyAlias': propertyAlias,
      if (propertyId != null) 'propertyId': propertyId,
      if (qualities != null)
        'qualities': qualities.map((e) => e.value).toList(),
      if (timeOrdering != null) 'timeOrdering': timeOrdering.value,
    };
  }
}

/// Contains error details for the requested associate project asset action.
///
/// @nodoc
class AssetErrorDetails {
  /// The ID of the asset, in UUID format.
  final String assetId;

  /// The error code.
  final AssetErrorCode code;

  /// The error message.
  final String message;

  AssetErrorDetails({
    required this.assetId,
    required this.code,
    required this.message,
  });

  factory AssetErrorDetails.fromJson(Map<String, dynamic> json) {
    return AssetErrorDetails(
      assetId: (json['assetId'] as String?) ?? '',
      code: AssetErrorCode.fromString((json['code'] as String?) ?? ''),
      message: (json['message'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final assetId = this.assetId;
    final code = this.code;
    final message = this.message;
    return {
      'assetId': assetId,
      'code': code.value,
      'message': message,
    };
  }
}

/// @nodoc
class AssetErrorCode {
  static const internalFailure = AssetErrorCode._('INTERNAL_FAILURE');

  final String value;

  const AssetErrorCode._(this.value);

  static const values = [internalFailure];

  static AssetErrorCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => AssetErrorCode._(value));

  @override
  bool operator ==(other) => other is AssetErrorCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains error information for a data segment disassociation that failed.
///
/// @nodoc
class FailedDataSegmentDisassociation {
  /// The nanosecond-precision end time of the data segment.
  final TimeInNanos endTimestamp;

  /// The error code for the failed disassociation.
  final DataSegmentErrorCode errorCode;

  /// The error message for the failed disassociation.
  final String errorMessage;

  /// The ID of the source dataset.
  final String sourceDatasetId;

  /// The nanosecond-precision start time of the data segment.
  final TimeInNanos startTimestamp;

  /// The ID of the time series.
  final String timeSeriesId;

  FailedDataSegmentDisassociation({
    required this.endTimestamp,
    required this.errorCode,
    required this.errorMessage,
    required this.sourceDatasetId,
    required this.startTimestamp,
    required this.timeSeriesId,
  });

  factory FailedDataSegmentDisassociation.fromJson(Map<String, dynamic> json) {
    return FailedDataSegmentDisassociation(
      endTimestamp: TimeInNanos.fromJson(
          (json['endTimestamp'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      errorCode:
          DataSegmentErrorCode.fromString((json['errorCode'] as String?) ?? ''),
      errorMessage: (json['errorMessage'] as String?) ?? '',
      sourceDatasetId: (json['sourceDatasetId'] as String?) ?? '',
      startTimestamp: TimeInNanos.fromJson(
          (json['startTimestamp'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      timeSeriesId: (json['timeSeriesId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final endTimestamp = this.endTimestamp;
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    final sourceDatasetId = this.sourceDatasetId;
    final startTimestamp = this.startTimestamp;
    final timeSeriesId = this.timeSeriesId;
    return {
      'endTimestamp': endTimestamp,
      'errorCode': errorCode.value,
      'errorMessage': errorMessage,
      'sourceDatasetId': sourceDatasetId,
      'startTimestamp': startTimestamp,
      'timeSeriesId': timeSeriesId,
    };
  }
}

/// @nodoc
class DataSegmentErrorCode {
  static const internalFailure = DataSegmentErrorCode._('INTERNAL_FAILURE');
  static const validationError = DataSegmentErrorCode._('VALIDATION_ERROR');
  static const resourceNotFound = DataSegmentErrorCode._('RESOURCE_NOT_FOUND');
  static const limitExceeded = DataSegmentErrorCode._('LIMIT_EXCEEDED');
  static const conflictingOperation =
      DataSegmentErrorCode._('CONFLICTING_OPERATION');

  final String value;

  const DataSegmentErrorCode._(this.value);

  static const values = [
    internalFailure,
    validationError,
    resourceNotFound,
    limitExceeded,
    conflictingOperation
  ];

  static DataSegmentErrorCode fromString(String value) =>
      values.firstWhere((e) => e.value == value,
          orElse: () => DataSegmentErrorCode._(value));

  @override
  bool operator ==(other) =>
      other is DataSegmentErrorCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// Contains information about a data segment entry to disassociate from a
/// dataset.
///
/// @nodoc
class DisassociateDataSegmentEntry {
  /// The nanosecond-precision end time of the data segment to disassociate.
  final TimeInNanos endTimestamp;

  /// The ID of the source dataset that contains the data segment.
  final String sourceDatasetId;

  /// The nanosecond-precision start time of the data segment to disassociate.
  final TimeInNanos startTimestamp;

  /// The ID of the time series.
  final String timeSeriesId;

  DisassociateDataSegmentEntry({
    required this.endTimestamp,
    required this.sourceDatasetId,
    required this.startTimestamp,
    required this.timeSeriesId,
  });

  Map<String, dynamic> toJson() {
    final endTimestamp = this.endTimestamp;
    final sourceDatasetId = this.sourceDatasetId;
    final startTimestamp = this.startTimestamp;
    final timeSeriesId = this.timeSeriesId;
    return {
      'endTimestamp': endTimestamp,
      'sourceDatasetId': sourceDatasetId,
      'startTimestamp': startTimestamp,
      'timeSeriesId': timeSeriesId,
    };
  }
}

/// Contains error information for a data segment deletion that failed.
///
/// @nodoc
class FailedDataSegmentDeletion {
  /// The nanosecond-precision end time of the data segment.
  final TimeInNanos endTimestamp;

  /// The error code for the failed deletion.
  final DataSegmentErrorCode errorCode;

  /// The error message for the failed deletion.
  final String errorMessage;

  /// The nanosecond-precision start time of the data segment.
  final TimeInNanos startTimestamp;

  /// The ID of the time series.
  final String timeSeriesId;

  FailedDataSegmentDeletion({
    required this.endTimestamp,
    required this.errorCode,
    required this.errorMessage,
    required this.startTimestamp,
    required this.timeSeriesId,
  });

  factory FailedDataSegmentDeletion.fromJson(Map<String, dynamic> json) {
    return FailedDataSegmentDeletion(
      endTimestamp: TimeInNanos.fromJson(
          (json['endTimestamp'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      errorCode:
          DataSegmentErrorCode.fromString((json['errorCode'] as String?) ?? ''),
      errorMessage: (json['errorMessage'] as String?) ?? '',
      startTimestamp: TimeInNanos.fromJson(
          (json['startTimestamp'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      timeSeriesId: (json['timeSeriesId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final endTimestamp = this.endTimestamp;
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    final startTimestamp = this.startTimestamp;
    final timeSeriesId = this.timeSeriesId;
    return {
      'endTimestamp': endTimestamp,
      'errorCode': errorCode.value,
      'errorMessage': errorMessage,
      'startTimestamp': startTimestamp,
      'timeSeriesId': timeSeriesId,
    };
  }
}

/// Contains information about a data segment entry to delete.
///
/// @nodoc
class DeleteDataSegmentEntry {
  /// The nanosecond-precision end time of the data segment to delete.
  final TimeInNanos endTimestamp;

  /// The nanosecond-precision start time of the data segment to delete.
  final TimeInNanos startTimestamp;

  /// The ID of the time series.
  final String timeSeriesId;

  DeleteDataSegmentEntry({
    required this.endTimestamp,
    required this.startTimestamp,
    required this.timeSeriesId,
  });

  Map<String, dynamic> toJson() {
    final endTimestamp = this.endTimestamp;
    final startTimestamp = this.startTimestamp;
    final timeSeriesId = this.timeSeriesId;
    return {
      'endTimestamp': endTimestamp,
      'startTimestamp': startTimestamp,
      'timeSeriesId': timeSeriesId,
    };
  }
}

/// Contains error information for a data segment association that failed.
///
/// @nodoc
class FailedDataSegmentAssociation {
  /// The nanosecond-precision end time of the data segment.
  final TimeInNanos endTimestamp;

  /// The error code for the failed association.
  final DataSegmentErrorCode errorCode;

  /// The error message for the failed association.
  final String errorMessage;

  /// The ID of the source dataset.
  final String sourceDatasetId;

  /// The nanosecond-precision start time of the data segment.
  final TimeInNanos startTimestamp;

  /// The ID of the time series.
  final String timeSeriesId;

  FailedDataSegmentAssociation({
    required this.endTimestamp,
    required this.errorCode,
    required this.errorMessage,
    required this.sourceDatasetId,
    required this.startTimestamp,
    required this.timeSeriesId,
  });

  factory FailedDataSegmentAssociation.fromJson(Map<String, dynamic> json) {
    return FailedDataSegmentAssociation(
      endTimestamp: TimeInNanos.fromJson(
          (json['endTimestamp'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      errorCode:
          DataSegmentErrorCode.fromString((json['errorCode'] as String?) ?? ''),
      errorMessage: (json['errorMessage'] as String?) ?? '',
      sourceDatasetId: (json['sourceDatasetId'] as String?) ?? '',
      startTimestamp: TimeInNanos.fromJson(
          (json['startTimestamp'] as Map<String, dynamic>?) ??
              const <String, dynamic>{}),
      timeSeriesId: (json['timeSeriesId'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final endTimestamp = this.endTimestamp;
    final errorCode = this.errorCode;
    final errorMessage = this.errorMessage;
    final sourceDatasetId = this.sourceDatasetId;
    final startTimestamp = this.startTimestamp;
    final timeSeriesId = this.timeSeriesId;
    return {
      'endTimestamp': endTimestamp,
      'errorCode': errorCode.value,
      'errorMessage': errorMessage,
      'sourceDatasetId': sourceDatasetId,
      'startTimestamp': startTimestamp,
      'timeSeriesId': timeSeriesId,
    };
  }
}

/// Contains information about a data segment entry to associate with a dataset.
///
/// @nodoc
class AssociateDataSegmentEntry {
  /// The nanosecond-precision end time of the data segment to associate.
  final TimeInNanos endTimestamp;

  /// The ID of the source dataset that contains the data segment.
  final String sourceDatasetId;

  /// The nanosecond-precision start time of the data segment to associate.
  final TimeInNanos startTimestamp;

  /// The ID of the time series.
  final String timeSeriesId;

  AssociateDataSegmentEntry({
    required this.endTimestamp,
    required this.sourceDatasetId,
    required this.startTimestamp,
    required this.timeSeriesId,
  });

  Map<String, dynamic> toJson() {
    final endTimestamp = this.endTimestamp;
    final sourceDatasetId = this.sourceDatasetId;
    final startTimestamp = this.startTimestamp;
    final timeSeriesId = this.timeSeriesId;
    return {
      'endTimestamp': endTimestamp,
      'sourceDatasetId': sourceDatasetId,
      'startTimestamp': startTimestamp,
      'timeSeriesId': timeSeriesId,
    };
  }
}

/// @nodoc
class PreconditionFailedException extends _s.GenericAwsException {
  PreconditionFailedException({String? type, String? message})
      : super(
            type: type, code: 'PreconditionFailedException', message: message);
}

/// @nodoc
class QueryTimeoutException extends _s.GenericAwsException {
  QueryTimeoutException({String? type, String? message})
      : super(type: type, code: 'QueryTimeoutException', message: message);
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
class ServiceUnavailableException extends _s.GenericAwsException {
  ServiceUnavailableException({String? type, String? message})
      : super(
            type: type, code: 'ServiceUnavailableException', message: message);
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
class ValidationException extends _s.GenericAwsException {
  ValidationException({String? type, String? message})
      : super(type: type, code: 'ValidationException', message: message);
}

final _exceptionFns = <String, _s.AwsExceptionFn>{
  'AccessDeniedException': (type, message) =>
      AccessDeniedException(message: message),
  'ConflictingOperationException': (type, message) =>
      ConflictingOperationException(message: message),
  'InternalFailureException': (type, message) =>
      InternalFailureException(message: message),
  'InvalidRequestException': (type, message) =>
      InvalidRequestException(message: message),
  'LimitExceededException': (type, message) =>
      LimitExceededException(message: message),
  'PreconditionFailedException': (type, message) =>
      PreconditionFailedException(type: type, message: message),
  'QueryTimeoutException': (type, message) =>
      QueryTimeoutException(type: type, message: message),
  'ResourceAlreadyExistsException': (type, message) =>
      ResourceAlreadyExistsException(type: type, message: message),
  'ResourceNotFoundException': (type, message) =>
      ResourceNotFoundException(message: message),
  'ServiceUnavailableException': (type, message) =>
      ServiceUnavailableException(type: type, message: message),
  'ThrottlingException': (type, message) =>
      ThrottlingException(message: message),
  'TooManyTagsException': (type, message) =>
      TooManyTagsException(type: type, message: message),
  'UnauthorizedException': (type, message) =>
      UnauthorizedException(type: type, message: message),
  'ValidationException': (type, message) =>
      ValidationException(type: type, message: message),
};
