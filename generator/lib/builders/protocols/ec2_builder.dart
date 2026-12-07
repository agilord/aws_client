import '../../model/api.dart';
import '../../model/descriptor.dart';
import '../../model/operation.dart';
import '../../model/shape.dart';
import 'query_builder.dart';
import 'service_builder.dart';

/// Builds clients for the EC2 query protocol (`aws.protocols#ec2Query`).
///
/// Requests use the query protocol's form encoding with EC2's own key rules
/// (see [ec2QueryLines]); responses have no result wrapper, so the output
/// shape is read straight from the root element.
class Ec2ServiceBuilder extends ServiceBuilder {
  final Api api;

  Ec2ServiceBuilder(this.api);

  @override
  String constructor() => buildProtocolConstructor(api, 'Ec2Protocol');

  @override
  String imports() => '';

  @override
  String operationContent(Operation operation) {
    final parameterShape = api.shapes[operation.parameterType];

    final buf = StringBuffer();
    buf.writeln('    final \$request = <String, String>{');
    for (var member in parameterShape?.members ?? <Member>[]) {
      member.shapeClass!.markUsed(true);
      for (var line in ec2QueryLines(member.fieldName,
          member: member, prefixes: [ec2QueryName(member)])) {
        buf.writeln(line);
      }
    }
    buf.writeln('};');
    final params = [
      '\$request, ',
      "action: '${operation.name}',",
      "version: '${api.metadata.apiVersion}',",
      'method: \'${operation.http.method}\', ',
      'requestUri: \'${operation.http.requestUri}\', ',
      'exceptionFnMap: _exceptionFns, ',
      if (operation.authtype == 'none') 'signed: false, ',
      if (buildOperationEndpoint(api, operation) case final ep?) ep,
      if (buildHostPrefix(operation) case final hp?) hp,
    ].join();
    if (operation.hasReturnType) {
      buf.writeln('    final \$result = await _protocol.send($params);');
      buf.writeln('    return ${operation.returnType}.fromXml(\$result);');
    } else {
      buf.writeln('    await _protocol.send($params);');
    }
    return buf.toString();
  }
}

/// The request key of a structure member: its `ec2QueryName`, else its
/// `xmlName` with the first letter uppercased, else its name with the first
/// letter uppercased.
String ec2QueryName(Member member) =>
    member.queryName ?? _upperFirst(member.locationName ?? member.name);

String _upperFirst(String s) =>
    s.isEmpty ? s : s.substring(0, 1).toUpperCase() + s.substring(1);

/// Map-literal entries serializing [variable] under the key [prefixes].
///
/// Unlike the query protocol, every list is flattened (`Name.1`, `Name.2`, …,
/// whatever its member name or `xmlFlattened` trait) and an empty list sends
/// nothing. EC2 has no input maps; a map would fall back to the query layout.
Iterable<String> ec2QueryLines(String variable,
    {Member? member,
    Descriptor? descriptor,
    required List<String> prefixes}) sync* {
  final shape = (member?.shapeClass ?? descriptor?.shapeClass)!;

  if (shape.type == 'map') {
    yield* queryLines(variable,
        member: member, descriptor: descriptor, prefixes: prefixes);
    return;
  }

  final idempotency = member?.idempotencyToken ?? false
      ? '?? _s.generateIdempotencyToken()'
      : '';

  if (!(member?.isRequired ?? false) &&
      !(member?.idempotencyToken ?? false) &&
      descriptor == null) {
    yield 'if ($variable != null)';
  }

  final key = prefixes.join('.');
  if (shape.type == 'structure') {
    final loopVariable = 'e${prefixes.length}';
    yield 'for (var $loopVariable in $variable.toQueryMap().entries)';
    yield "'$key.\${$loopVariable.key}': $loopVariable.value,";
  } else if (shape.type == 'list') {
    final loopVariable = 'i${prefixes.length}';
    yield 'for (var $loopVariable = 0; $loopVariable < $variable.length; $loopVariable++)';
    yield* ec2QueryLines('$variable[$loopVariable]',
        descriptor: shape.member!,
        prefixes: [...prefixes, '\${$loopVariable + 1}']);
  } else {
    final code = encodeQueryCode(shape, variable,
        member: member, descriptor: descriptor);
    yield "'$key': $code$idempotency,";
  }
}
