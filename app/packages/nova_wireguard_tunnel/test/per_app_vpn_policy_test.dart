import 'package:flutter_test/flutter_test.dart';
import 'package:nova_wireguard_tunnel/nova_wireguard_tunnel.dart';

void main() {
  test('all mode sends no stale application selection', () {
    final policy = PerAppVpnPolicy.create(
      mode: PerAppTunnelMode.all,
      packageNames: const ['com.example.old'],
    );
    expect(policy.toMap(), {
      'tunnelMode': 'all',
      'packageNames': <String>[],
    });
  });

  test('include mode requires at least one selected package', () {
    expect(
      () => PerAppVpnPolicy.create(
        mode: PerAppTunnelMode.include,
        packageNames: const [],
      ),
      throwsFormatException,
    );
  });

  test('include and exclude modes normalize and deduplicate package names', () {
    final included = PerAppVpnPolicy.create(
      mode: PerAppTunnelMode.include,
      packageNames: const [' com.example.app ', 'com.example.app'],
    );
    expect(included.toMap(), {
      'tunnelMode': 'include',
      'packageNames': ['com.example.app'],
    });

    final excluded = PerAppVpnPolicy.create(
      mode: PerAppTunnelMode.exclude,
      packageNames: const ['com.example.skip'],
    );
    expect(excluded.toMap(), {
      'tunnelMode': 'exclude',
      'packageNames': ['com.example.skip'],
    });
  });
}
