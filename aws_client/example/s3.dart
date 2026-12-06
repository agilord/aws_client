import 'dart:io';
import 'package:aws_client/s3.dart';

void main() async {
  final api = S3(region: 'us-east-2');
  await api.createBucket(bucket: 'my_bucket');
  final file = File('my_file.png');
  // Sent as it is read: a body with its length is never held whole.
  await api.putObject(
      bucket: 'my_bucket',
      key: 'my_file.png',
      body: file.openRead(),
      contentLength: file.lengthSync());
  final object = await api.getObject(bucket: 'my_bucket', key: 'my_file.png');
  await object.body!.pipe(File('my_file_copy.png').openWrite());
  api.close();
}
