import 'package:meta/meta.dart';

import '../../../shared/shared.dart';

Client Function() _factory = Client.new;

/// Builds the HTTP client the default chain reaches the container credentials
/// endpoint and the instance metadata service with.
Client createMetadataClient() => _factory();

/// Makes [createMetadataClient] build its clients with [factory].
@visibleForTesting
void overrideMetadataClient(Client Function() factory) => _factory = factory;
