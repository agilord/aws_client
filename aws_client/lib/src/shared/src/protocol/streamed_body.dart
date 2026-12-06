import 'package:http/http.dart';

/// The payload hash signed for a body sent as it is read, where the service
/// accepts it: S3, and the operations modeled `v4-unsigned-body`.
const unsignedPayloadHash = 'UNSIGNED-PAYLOAD';

/// The method, URL and headers of [signed] over [body], read only as the
/// client writes it: the client pauses [body] while its connection is busy,
/// so no more of it is held at once than the client's own buffer. A
/// `Content-Length` header in [signed] becomes its content length; without
/// one, the body is sent chunked.
BaseRequest withStreamedBody(Request signed, Stream<List<int>> body) =>
    _StreamedBodyRequest(signed, body);

/// Whether [payload] is a stream to send as it is read: the service takes it
/// unhashed ([unsignedPayload]), and its length is given in [headers] when
/// the operation requires one ([requiresLength]). Any other stream is read
/// whole first, then hashed and sent with its length.
bool sendsAsRead(
  Object? payload,
  Map<String, String>? headers, {
  required bool unsignedPayload,
  required bool requiresLength,
}) =>
    payload is Stream<List<int>> &&
    unsignedPayload &&
    (!requiresLength ||
        (headers?.keys.any((k) => k.toLowerCase() == 'content-length') ??
            false));

final class _StreamedBodyRequest extends BaseRequest {
  final Stream<List<int>> _body;

  _StreamedBodyRequest(Request signed, this._body)
      : super(signed.method, signed.url) {
    headers.addAll(signed.headers);
    if (signed.headers['content-length'] case final length?) {
      contentLength = int.parse(length);
    }
  }

  @override
  ByteStream finalize() {
    super.finalize();
    return ByteStream(_body);
  }
}
