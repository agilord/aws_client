import 'dart:convert';

import 'package:path/path.dart' as p;

/// Services the hand-written code imports: they must stay in the pub.dev
/// release.
const servicesUsedByHandWrittenCode = {'dynamo_db', 'sts'};

/// Reads `generator/unpublished_services.txt`: one service directory name per
/// line, `#` starting a comment.
Set<String> parseUnpublishedServices(String content) => {
      for (final line in LineSplitter.split(content))
        if (line.split('#').first.trim() case final name when name.isNotEmpty)
          name,
    };

/// `aws_client/.pubignore`: the test folders, plus the library and generated
/// sources of each service left out of the pub.dev release.
String buildPubignore(Iterable<String> unpublished) => [
      'test/',
      'integration_test/',
      '',
      '# Generated from generator/unpublished_services.txt: services kept in the',
      '# repository but left out of the pub.dev release.',
      for (final service in unpublished.toList()..sort()) ...[
        'lib/$service.dart',
        'lib/src/generated/$service/',
      ],
      '',
    ].join('\n');

/// `aws_client/README.md` from its template.
///
/// [apis] maps each service's directory name to its line in the API lists, in
/// the order they are listed. [readFile] reads a file of the package for the
/// `INCLUDE` markers.
String buildReadme(
  String template,
  Map<String, String> apis,
  Set<String> unpublished,
  String Function(String path) readFile,
) {
  String list({required bool published}) => [
        for (final MapEntry(key: service, value: line) in apis.entries)
          if (unpublished.contains(service) != published) '- $line',
      ].join('\n');
  return template
      .replaceAll('<!-- INSERT API LIST -->', list(published: true))
      .replaceAll(
          '<!-- INSERT GITHUB-ONLY API LIST -->', list(published: false))
      .replaceAllMapped(RegExp(r'<!-- INCLUDE: (\S+) -->'), (m) {
    final path = m.group(1)!;
    final lang = p.extension(path).replaceFirst('.', '');
    return '```$lang\n${readFile(path).trimRight()}\n```';
  });
}

/// `lib/aws_client.dart`: the types shared by every service client.
///
/// pana computes most of the package's tags from this primary library alone;
/// without it, it walks the imports of every service library in `lib/`, which
/// takes most of the pub.dev analysis budget.
String buildPrimaryLibrary() => '''
/// Types shared by every service client in this package: credentials and the
/// providers that resolve them, retry options and the base exceptions.
///
/// Each service has its own library, such as `package:aws_client/s3.dart`,
/// which also exports the credentials, retry and exception types.
library;

export 'src/credential_providers/aws_credential_providers.dart';
export 'src/shared/shared.dart'
    show
        AwsClientCredentials,
        AwsClientCredentialsProvider,
        AwsException,
        GenericAwsException,
        RetryOptions;
''';
