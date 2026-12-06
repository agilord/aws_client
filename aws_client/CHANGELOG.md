# Changelog

## 0.12.0

- **Breaking:** a payload AWS models as streaming (S3's `GetObject`,
  `PutObject` and `UploadPart` bodies among those of 21 services) is now a
  `Stream<List<int>>` instead of a `Uint8List`, so the client never holds an
  object whole unless its caller does:
  - An output's stream is the response's own, read once by the caller:
    `await ByteStream(output.body!).toBytes()` (`package:http`) for its bytes,
    or `pipe` it to a file. Until it is read or cancelled, the connection
    stays in use. `toJson()` leaves it out.
  - An input's stream is sent as it is read, signed `UNSIGNED-PAYLOAD`, where
    the service accepts that (S3, and operations modeled `v4-unsigned-body`).
    S3 needs its length: pass `contentLength` along, or the stream is read
    whole first and hashed, as before. Such a body is sent once, never
    retried, since it cannot be read again; S3 verifies it against a
    `checksumSHA256` when one is given. `Stream.value(bytes)` sends bytes
    already in memory.
  - Where the service must hash the body (Glacier, Lambda, CloudSearch
    Domain, CodeArtifact, Lookout for Vision, Omics read set parts), the
    stream is read whole, hashed and sent as before.
- The request signer signs an `x-amz-content-sha256` header set beforehand
  instead of hashing the body, and hashes a body once instead of twice.
- **Breaking:** removed the dated service libraries such as
  `package:aws_client/s3_2006_03_01.dart`. Since 0.9.0 every service has a
  single API version, so each one duplicated its undated library: import
  `package:aws_client/s3.dart` instead.
- Added `package:aws_client/aws_client.dart`, one import for the credentials,
  credential providers, retry options and base exceptions shared by every
  service.
- Removing the dated libraries and adding `aws_client.dart` shorten pub.dev's
  analysis of the package, which was running out of time and left it with no
  pub points.

## 0.11.1

- S3 calls on a bucket itself (`listObjectsV2`, `listMultipartUploads`,
  `createBucket`, `deleteBucket`…) were refused with `SignatureDoesNotMatch`.

## 0.11.0

- **Behavior change:** requests are now retried automatically on throttling
  errors, HTTP 429/500/502/503/504 responses and transport failures, with
  full-jitter exponential backoff and three attempts in total (the `standard`
  retry mode of the official AWS SDKs). Every operation is retried, including
  non-idempotent ones. Configure or turn this off per client with the
  `retryOptions` parameter (`RetryOptions.disabled()` opts out).
- **Behavior change:** clients built without `credentials` or
  `credentialsProvider` now resolve credentials through the full default chain
  (environment, web identity, shared config files, container endpoint, instance
  metadata), cached and refreshed before expiry, instead of only the
  environment variables and `~/.aws/credentials`. Instance metadata and
  container requests time out after one second so a host without credentials
  fails fast instead of hanging.
- **Potentially breaking:** every service library now also exports
  `RetryOptions`, `AwsException` and `GenericAwsException`. `package:retry` has
  its own `RetryOptions`: a file that imports it alongside a service library
  without a prefix and uses `RetryOptions` must now add `hide RetryOptions` to
  one of the imports, or import one of them with a prefix.
- `AwsException` and `GenericAwsException` being exported means an error from
  any service can be caught by a shared type. `GenericAwsException` also
  exposes the response's HTTP `statusCode`.
- The default credential provider chain now also resolves ECS/EKS container
  credentials (`fromContainer`) and web identity / IRSA
  (`fromWebIdentity`, via STS `AssumeRoleWithWebIdentity`), and the EC2 instance
  metadata provider now uses IMDSv2.
- Added `fromSso` (IAM Identity Center profiles, including token refresh) and
  `fromProcess` (`credential_process`) providers, both part of the default
  chain.
- Query and REST-XML services: an error response with an empty or non-XML body
  (such as a proxy's HTML error page) now throws a `GenericAwsException`
  carrying the HTTP status instead of an XML parsing error, so a 5xx is
  retried.

## 0.10.0

- **Breaking:** refreshed the service catalogue (IoT Events, IoT Events Data, Panorama and SimSpaceWeaver were dropped upstream, six new services added).
- Added DynamoDB vector search, including a `DocumentClient.searchVectors()` wrapper.

## 0.9.3

- Exclude the `test/` and `integration_test/` directories from the published package.

## 0.9.2

- More accurate endpoint resolution, including FIPS, dual-stack and S3 addressing.
- Fixed request/response handling for special float values (`NaN`, `Infinity`) and several XML parsing bugs.

## 0.9.1

- Hide generated data, enum and exception classes from dartdoc to keep pub.dev analysis within its time limit.

## 0.9.0

- **Breaking:** refreshed the service catalogue (some discontinued services dropped, many new ones added) along with a handful of API surface changes.
- **Breaking:** generated enums are now const classes instead of Dart `enum`s, so unknown values from the server no longer throw.
- Added version-less imports: `package:aws_client/<service>.dart` re-exports the latest API version (e.g. `package:aws_client/s3.dart`) alongside the existing version-pinned import.

## 0.8.0

- Removed clients for AWS services dropped from the AWS SDK: Alexa for Business, Backup Storage, CodeStar (`code_star`), GameSparks, Honeycode, IoT RoboRunner, Macie Classic (`macie`; use `macie2`) and Mobile.
- `DocumentClient` decodes integral DynamoDB numbers (`N`/`NS`) as `int` instead of always `double`.
- Require `package:xml` 7.x (drops `xml` 6.x support).
- Support compilation to WebAssembly (Wasm).
- Raise the minimum Dart SDK to `3.5.0`.

## 0.7.1

- Fix a missing enum value in LambdaUpdateStatusReasonCode

## 0.7.0

- Generate all the APIs with version v2.1692.0 of the AWS SDK
- Add `ChecksumAlgorithm.crc64nvme` in `package:aws_client/s3_2006_03_01.dart`

## 0.6.1

- Allow `package:intl` version 0.20.x

## 0.6.0

- Expose `package:aws_client/credential_providers.dart` for advanced options to resolve the `AwsClientCredentials`
- Remove double-encode of request URI when generating signature for S3
- Internal refactoring of the query protocol
- Internal refactor of enums serialization

## 0.5.0

- Generate all the APIs with version v2.1635.0 of the AWS SDK

## 0.4.3

- Updated `pubspec.yaml`.

## 0.4.2

- Upgrade dependencies

## 0.4.1

- Add more examples

## 0.4.0

- Generate all the APIs with version v2.1384.0 of the AWS SDK

## 0.3.0

- Repository refactoring in preparation for API code generator.

## 0.2.0

Thanks to [kmcgill88](https://github.com/kmcgill88):

- Add support for Lambda `invoke`

## 0.1.3

Thanks to [paulreimer](https://github.com/paulreimer) and [ipconfiger](https://github.com/ipconfiger)!

- Allow 'service' field in AwsRequestBuilder constructor to override detection from uri.
- URI-encoding for path in Request signature.
- Create Queue api.
- SNS Service API support.
- Upgrade to `http_client` `1.0`
- Expanded lints.

## 0.1.2

- Dart 2 support.

## 0.1.1

- Updated to use `http_client` 0.3.0.

## 0.1.0

**Breaking changes**:

- Updated to use `http_client` 0.2.0, which has a slightly different
  API to initialize the HTTP Client.

## 0.0.2

- Enable url-form-encoding (for `POST` requests).
- Use `POST` request for SQS methods (enables larger messages to be sent).

## 0.0.1

- Initial version.
- Support for 3 methods in SQS.
