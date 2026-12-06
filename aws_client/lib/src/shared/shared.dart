export 'package:collection/collection.dart' show IterableNullableExtension;
export 'package:http/http.dart' show ByteStream, Client;
export 'package:xml/xml.dart'
    show XmlElement, XmlAttribute, XmlFindExtension, XmlName, XmlNode;

export 'src/credentials.dart';
export 'src/model/shape.dart';
export 'src/protocol/aws_request_body.dart' show AwsRequestBody;
export 'src/protocol/ec2.dart';
export 'src/protocol/endpoint.dart'
    show
        ServiceMetadata,
        Endpoint,
        ResolvedEndpoint,
        EndpointAuthScheme,
        EndpointResolutionException;
export 'src/protocol/json.dart';
export 'src/protocol/query.dart';
export 'src/protocol/rest_json.dart';
export 'src/protocol/rest_xml.dart';
export 'src/protocol/retry.dart' show RetryOptions, RetrySleeper;
export 'src/protocol/shared.dart';
export 'src/scoping_extensions.dart';
export 'src/utils/json_converters.dart';
export 'src/validation/utils.dart';
