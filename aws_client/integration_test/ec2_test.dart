import 'package:aws_client/ec2.dart';
import 'package:test/test.dart';

import 'harness.dart';

void main() {
  late Ec2 ec2;

  setUp(() => ec2 = localClient(Ec2.new));
  tearDown(() => ec2.close());

  test('EC2 (ec2): describe the region and its availability zones', () async {
    final regions = await ec2.describeRegions(regionNames: [testRegion]);
    expect(regions.regions!.map((r) => r.regionName), equals([testRegion]));

    final zones = await ec2.describeAvailabilityZones();
    expect(zones.availabilityZones, isNotEmpty);
    for (final zone in zones.availabilityZones!) {
      expect(zone.regionName, equals(testRegion));
      expect(zone.zoneName, startsWith(testRegion));
    }
  });

  test('EC2 (ec2): VPC, subnet and security group with an ingress rule',
      () async {
    final name = uniqueName('ec2-vpc');
    final vpc = await ec2.createVpc(
      cidrBlock: '10.0.0.0/16',
      tagSpecifications: [
        TagSpecification(
          resourceType: ResourceType.vpc,
          tags: [Tag(key: 'Name', value: name)],
        ),
      ],
    );
    final vpcId = vpc.vpc!.vpcId!;
    expect(vpc.vpc!.cidrBlock, equals('10.0.0.0/16'));

    // Filter.1.Name / Filter.1.Value.1: a structure list holding a string list.
    final found = await ec2.describeVpcs(filters: [
      Filter(name: 'tag:Name', values: [name]),
    ]);
    expect(found.vpcs!.map((v) => v.vpcId), equals([vpcId]));

    final subnet =
        await ec2.createSubnet(vpcId: vpcId, cidrBlock: '10.0.1.0/24');
    final subnetId = subnet.subnet!.subnetId!;
    expect(subnet.subnet!.vpcId, equals(vpcId));

    final group = await ec2.createSecurityGroup(
      groupName: uniqueName('ec2-sg'),
      description: 'aws_client smoke test',
      vpcId: vpcId,
    );
    final groupId = group.groupId!;

    await ec2.authorizeSecurityGroupIngress(
      groupId: groupId,
      ipPermissions: [
        IpPermission(
          ipProtocol: 'tcp',
          fromPort: 22,
          toPort: 22,
          ipRanges: [IpRange(cidrIp: '203.0.113.0/24', description: 'ssh')],
        ),
      ],
    );

    final groups = await ec2.describeSecurityGroups(groupIds: [groupId]);
    final permission = groups.securityGroups!.single.ipPermissions!.single;
    expect(permission.ipProtocol, equals('tcp'));
    expect(permission.fromPort, equals(22));
    expect(permission.toPort, equals(22));
    expect(permission.ipRanges!.single.cidrIp, equals('203.0.113.0/24'));

    await ec2.deleteSecurityGroup(groupId: groupId);
    await ec2.deleteSubnet(subnetId: subnetId);
    await ec2.deleteVpc(vpcId: vpcId);
  });

  test('EC2 (ec2): create, describe and delete a key pair', () async {
    final keyName = uniqueName('ec2-key');
    final created = await ec2.createKeyPair(keyName: keyName);
    expect(created.keyName, equals(keyName));
    expect(created.keyFingerprint, isNotNull);
    expect(created.keyMaterial, contains('PRIVATE KEY'));

    final described = await ec2.describeKeyPairs(keyNames: [keyName]);
    expect(described.keyPairs!.single.keyName, equals(keyName));

    await ec2.deleteKeyPair(keyName: keyName);
    await expectLater(
      ec2.describeKeyPairs(keyNames: [keyName]),
      throwsA(isA<GenericAwsException>()
          .having((e) => e.code, 'code', 'InvalidKeyPair.NotFound')),
    );
  });

  test('EC2 (ec2): run, find, stop and terminate an instance', () async {
    final images = await ec2.describeImages();
    final imageId = images.images!.first.imageId!;

    final name = uniqueName('ec2-instance');
    final reservation = await ec2.runInstances(
      imageId: imageId,
      instanceType: InstanceType.t3Micro,
      minCount: 1,
      maxCount: 1,
      tagSpecifications: [
        TagSpecification(
          resourceType: ResourceType.instance,
          tags: [Tag(key: 'Name', value: name)],
        ),
      ],
    );
    final instance = reservation.instances!.single;
    final instanceId = instance.instanceId!;
    expect(instanceId, startsWith('i-'));
    expect(instance.imageId, equals(imageId));
    expect(instance.instanceType, equals(InstanceType.t3Micro));

    final found = await ec2.describeInstances(filters: [
      Filter(name: 'tag:Name', values: [name]),
    ]);
    final described = found.reservations!.single.instances!.single;
    expect(described.instanceId, equals(instanceId));
    expect(described.state!.name,
        anyOf(InstanceStateName.pending, InstanceStateName.running));
    expect(
        described.tags!.map((t) => (t.key, t.value)), contains(('Name', name)));

    final stopped = await ec2.stopInstances(instanceIds: [instanceId]);
    expect(stopped.stoppingInstances!.single.instanceId, equals(instanceId));

    final terminated = await ec2.terminateInstances(instanceIds: [instanceId]);
    final change = terminated.terminatingInstances!.single;
    expect(change.instanceId, equals(instanceId));
    expect(change.currentState!.name,
        anyOf(InstanceStateName.shuttingDown, InstanceStateName.terminated));
  });

  test('EC2 (ec2): an unknown instance throws with the EC2 error code',
      () async {
    await expectLater(
      ec2.describeInstances(instanceIds: ['i-0123456789abcdef0']),
      throwsA(isA<GenericAwsException>()
          .having((e) => e.code, 'code', 'InvalidInstanceID.NotFound')),
    );
  });
}
