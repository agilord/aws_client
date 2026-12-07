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
