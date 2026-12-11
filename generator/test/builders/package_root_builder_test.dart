import 'dart:io';

import 'package:aws_client_generator/builders/package_root_builder.dart';
import 'package:dart_style/dart_style.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

final _packageDir = p.join('..', 'aws_client');
final _unpublished = parseUnpublishedServices(
    File('unpublished_services.txt').readAsStringSync());

/// The services in the README's API list under [heading].
Set<String> _listedUnder(String readme, String heading) {
  final start = readme.indexOf(heading);
  expect(start, isNot(-1), reason: 'README has no "$heading"');
  final end = readme.indexOf('\n## ', start + heading.length);
  final section = readme.substring(start, end == -1 ? null : end);
  return RegExp(r'^- .*\(`package:aws_client/([a-z0-9_]+)\.dart`\)$',
          multiLine: true)
      .allMatches(section)
      .map((m) => m.group(1)!)
      .toSet();
}

void main() {
  test('the committed lib/aws_client.dart matches the builder', () {
    final formatted =
        DartFormatter(fixes: StyleFix.all).format(buildPrimaryLibrary());
    expect(
      File(p.join(_packageDir, 'lib', 'aws_client.dart')).readAsStringSync(),
      formatted,
    );
  });

  test('parseUnpublishedServices skips comments and blank lines', () {
    expect(parseUnpublishedServices('# why\n\nb\na # note\n'), {'a', 'b'});
  });

  group('the unpublished services', () {
    test('are all generated', () {
      for (final service in _unpublished) {
        expect(
            Directory(p.join(_packageDir, 'lib', 'src', 'generated', service))
                .existsSync(),
            isTrue,
            reason: service);
      }
    });

    test('leave out the services the hand-written code imports', () {
      expect(_unpublished.intersection(servicesUsedByHandWrittenCode), isEmpty);
    });

    test('match the committed .pubignore', () {
      expect(File(p.join(_packageDir, '.pubignore')).readAsStringSync(),
          buildPubignore(_unpublished));
    });

    test('are the README\'s GitHub-only services', () {
      final readme = File(p.join(_packageDir, 'README.md')).readAsStringSync();
      final generated =
          Directory(p.join(_packageDir, 'lib', 'src', 'generated'))
              .listSync()
              .whereType<Directory>()
              .map((d) => p.basename(d.path))
              .toSet();
      final published = _listedUnder(readme, '## Available AWS APIs');
      expect(_listedUnder(readme, '## Services available from GitHub only'),
          _unpublished);
      expect(published, generated.difference(_unpublished));
    });
  });
}
