import 'dart:io';
import 'package:aws_client/s3.dart';

void main() async {
  final api = S3(region: 'us-east-2');
  await api.createBucket(bucket: 'my_bucket');
  final file = File('my_file.png');
  await api.putObject(
      bucket: 'my_bucket',
      key: 'my_file.png',
      body: AwsRequestBody.stream(file.openRead(), length: file.lengthSync()));
  final object = await api.getObject(bucket: 'my_bucket', key: 'my_file.png');
  await object.body!.pipe(File('my_file_copy.png').openWrite());
  api.close();
}
