import 'dart:io';

import 'package:aws_client_generator/builders/package_root_builder.dart';
import 'package:dart_style/dart_style.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

void main() {
  test('the committed lib/aws_client.dart matches the builder', () {
    final formatted =
        DartFormatter(fixes: StyleFix.all).format(buildPrimaryLibrary());
    expect(
      File(p.join('..', 'aws_client', 'lib', 'aws_client.dart'))
          .readAsStringSync(),
      formatted,
    );
  });
}
