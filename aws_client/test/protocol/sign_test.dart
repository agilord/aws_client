import 'package:aws_client/src/shared/src/credentials.dart';
import 'package:aws_client/src/shared/src/protocol/endpoint.dart';
import 'package:aws_client/src/shared/src/protocol/sign.dart';
import 'package:http/http.dart';
import 'package:test/test.dart';

void main() {
  test('an empty path is signed as /', () {
    String signed(String url) {
      final rq = Request('GET', Uri.parse(url));
      signAws4HmacSha256(
        rq: rq,
        service: ServiceMetadata(endpointPrefix: 's3'),
        region: 'us-east-1',
        credentials: AwsClientCredentials(accessKey: 'a', secretKey: 'b'),
      );
      return '${rq.headers['X-Amz-Date']} ${rq.headers['Authorization']}';
    }

    String empty, slash;
    // Signed within the same second, so that only the paths differ.
    do {
      empty = signed('https://bucket.s3.amazonaws.com?uploads');
      slash = signed('https://bucket.s3.amazonaws.com/?uploads');
    } while (empty.split(' ').first != slash.split(' ').first);
    expect(empty, slash);
  });
}
