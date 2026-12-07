import 'package:aws_client_generator/builders/library_builder.dart';
import 'package:aws_client_generator/smithy/ast.dart';
import 'package:aws_client_generator/smithy/from_smithy.dart';
import 'package:test/test.dart';

SmithyModel _model() => SmithyModel.fromJson({
      'smithy': '2.0',
      'shapes': {
        'example#Demo': {
          'type': 'service',
          'version': '2016-11-15',
          'operations': [
            {'target': 'example#Describe'}
          ],
          'traits': {
            'aws.protocols#ec2Query': <String, Object?>{},
            'aws.api#service': {'sdkId': 'Demo', 'endpointPrefix': 'demo'},
            'aws.auth#sigv4': {'name': 'demo'},
          },
        },
        'example#Describe': {
          'type': 'operation',
          'input': {'target': 'example#DescribeRequest'},
          'output': {'target': 'example#DescribeResult'},
        },
        'example#DescribeRequest': {
          'type': 'structure',
          'members': {
            'Ids': {
              'target': 'example#IdList',
              'traits': {'aws.protocols#ec2QueryName': 'Id'},
            },
            'filters': {
              'target': 'example#FilterList',
              'traits': {'smithy.api#xmlName': 'filter'},
            },
            'dryRun': {'target': 'smithy.api#Boolean'},
          },
        },
        'example#DescribeResult': {
          'type': 'structure',
          'members': {
            'Items': {
              'target': 'example#IdList',
              'traits': {'smithy.api#xmlName': 'itemSet'},
            },
          },
        },
        'example#IdList': {
          'type': 'list',
          'member': {
            'target': 'smithy.api#String',
            'traits': {'smithy.api#xmlName': 'item'},
          },
        },
        'example#FilterList': {
          'type': 'list',
          'member': {'target': 'example#Filter'},
        },
        'example#Filter': {
          'type': 'structure',
          'members': {
            'Name': {'target': 'smithy.api#String'},
          },
        },
      },
    });

void main() {
  group('ec2Query codegen', () {
    final api = apiFromSmithy(_model(), uid: 'demo-2016-11-15');
    final code =
        buildService(api, sharedLibraryPath: 'package:aws_client/src/shared');

    test('maps to the ec2 protocol with the ec2QueryName trait', () {
      expect(api.metadata.protocol, 'ec2');
      expect(
          api.shapes['DescribeRequest']!.membersMap!['Ids']!.queryName, 'Id');
      expect(api.operations['Describe']!.output!.resultWrapper, isNull);
    });

    test('uses Ec2Protocol and emits close()', () {
      expect(code, contains('final _s.Ec2Protocol _protocol;'));
      expect(code, contains('void close()'));
    });

    test('ec2QueryName wins and lists are flattened without a member name', () {
      expect(code, contains("'Id.\${i1 + 1}': ids[i1],"));
    });

    test('xmlName is used with its first letter uppercased', () {
      expect(code, contains("'Filter.\${i1 + 1}.\${e2.key}': e2.value,"));
    });

    test('the member name is used with its first letter uppercased', () {
      expect(code, contains("'DryRun': dryRun.toString(),"));
    });

    test('nested structures serialize with EC2 names', () {
      expect(code, matches(RegExp(r"if \(name != null\)\s*'Name': name,")));
    });

    test('the output is read from the root element with xmlName', () {
      expect(code, contains('return DescribeResult.fromXml(\$result);'));
      expect(code, contains("_s.extractXmlChild(elem, 'itemSet')"));
      expect(code, contains("_s.extractXmlStringListValues(elem, 'item')"));
    });
  });
}
