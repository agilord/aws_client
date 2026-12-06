import 'dart:typed_data';

import 'package:http/http.dart';

/// The body of an upload: bytes you already have, or a stream read as it is
/// sent.
final class AwsRequestBody {
  /// The body's length in bytes; null for [AwsRequestBody.chunked].
  final int? length;
  final Uint8List? _bytes;
  final Stream<List<int>>? _stream;

  /// Bytes already in memory. A failed request is retried.
  AwsRequestBody.bytes(List<int> bytes)
      : _bytes = bytes is Uint8List ? bytes : Uint8List.fromList(bytes),
        _stream = null,
        length = bytes.length;

  /// A stream of [length] bytes, read as it is sent, so it never has to fit
  /// in memory.
  ///
  /// A stream can only be read once, so a failed request is not retried.
  /// Glacier, Lambda and other services that need the body's hash read it
  /// into memory before sending it.
  AwsRequestBody.stream(Stream<List<int>> stream, {required int this.length})
      : _bytes = null,
        _stream = stream;

  /// A stream of unknown length, for the services that accept one (Lex,
  /// MediaStore). S3 needs the length: it throws an [ArgumentError] before
  /// sending anything.
  AwsRequestBody.chunked(Stream<List<int>> stream)
      : _bytes = null,
        _stream = stream,
        length = null;
}

/// The payload hash signed for a body sent as it is read, where the service
/// accepts it: S3, and the operations modeled `v4-unsigned-body`.
const unsignedPayloadHash = 'UNSIGNED-PAYLOAD';

/// What [body] is sent as: its bytes, or itself to be sent as it is read
/// ([streamOf]). A stream the service must hash is read whole into bytes.
Future<Object> payloadOf(
  AwsRequestBody body, {
  required bool unsignedPayload,
  required bool requiresLength,
}) async {
  if (body._bytes case final bytes?) return bytes;
  if (requiresLength && body.length == null) {
    throw ArgumentError.value(body, 'body',
        'this operation needs its length: use AwsRequestBody.bytes or AwsRequestBody.stream');
  }
  if (!unsignedPayload) return ByteStream(body._stream!).toBytes();
  return body;
}

Stream<List<int>> streamOf(AwsRequestBody body) => body._stream!;

/// The method, URL and headers of [signed] over [body], read only as the
/// client writes it: the client pauses [body] while its connection is busy,
/// so no more of it is held at once than the client's own buffer.
BaseRequest withStreamedBody(Request signed, AwsRequestBody body) =>
    _StreamedBodyRequest(signed, body);

final class _StreamedBodyRequest extends BaseRequest {
  final Stream<List<int>> _body;

  _StreamedBodyRequest(Request signed, AwsRequestBody body)
      : _body = streamOf(body),
        super(signed.method, signed.url) {
    headers.addAll(signed.headers);
    contentLength = body.length;
  }

  @override
  ByteStream finalize() {
    super.finalize();
    return ByteStream(_body);
  }
}
