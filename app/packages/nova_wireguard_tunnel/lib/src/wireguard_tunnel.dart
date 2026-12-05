import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'per_app_vpn_policy.dart';
import 'wireguard_config.dart';

export 'per_app_vpn_policy.dart';

/// Current tunnel state.
enum WireGuardState { down, up }

/// A user-launchable Android application visible to NOVA.
@immutable
class InstalledVpnApp {
  const InstalledVpnApp({required this.packageName, required this.label});

  final String packageName;
  final String label;

  factory InstalledVpnApp.fromMap(Map<Object?, Object?> map) => InstalledVpnApp(
        packageName: map['packageName'] as String,
        label: map['label'] as String? ?? map['packageName'] as String,
      );
}

class WireGuardException implements Exception {
  const WireGuardException(this.code, this.message);
  final String code;
  final String message;
  @override
  String toString() => 'WireGuardException($code): $message';
}

/// NOVA's WireGuard tunnel, retaining the upstream start/stop/config API.
class WireGuardTunnel {
  const WireGuardTunnel();
  static const MethodChannel _channel = MethodChannel('nova_wireguard_tunnel');

  bool get isSupported => !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  Future<String> publicKey() async =>
      (await _invoke<String>('publicKey')) ?? '';

  Future<bool> isPrepared() async {
    if (!isSupported) return false;
    return (await _invoke<bool>('isPrepared')) ?? false;
  }

  Future<bool> prepare() async => (await _invoke<bool>('prepare')) ?? false;

  Future<List<InstalledVpnApp>> getInstalledApps() async {
    final items = await _invoke<List<Object?>>('installedApps') ?? const [];
    return items
        .whereType<Map<Object?, Object?>>()
        .map(InstalledVpnApp.fromMap)
        .toList(growable: false);
  }

  Future<void> start(
    WireGuardConfig config, {
    PerAppTunnelMode tunnelMode = PerAppTunnelMode.all,
    Iterable<String> packageNames = const <String>[],
  }) async {
    final issue = config.validate();
    if (issue != null) throw WireGuardException('bad_config', issue);
    final policy = PerAppVpnPolicy.create(
      mode: tunnelMode,
      packageNames: packageNames,
    );
    await _invoke<bool>('up', <String, Object?>{
      ...config.toMap(),
      ...policy.toMap(),
    });
  }

  Future<void> stop() async {
    if (isSupported) await _invoke<bool>('down');
  }

  Future<WireGuardState> state() async {
    if (!isSupported) return WireGuardState.down;
    return await _invoke<String>('state') == 'up'
        ? WireGuardState.up
        : WireGuardState.down;
  }

  Future<T?> _invoke<T>(String method, [Object? arguments]) async {
    if (!isSupported) {
      throw const WireGuardException(
        'unsupported',
        'NOVA WireGuard tunnels are supported on Android only.',
      );
    }
    try {
      return await _channel.invokeMethod<T>(method, arguments);
    } on PlatformException catch (error) {
      throw WireGuardException(error.code, error.message ?? error.code);
    } on MissingPluginException {
      throw const WireGuardException(
        'unsupported',
        'The NOVA WireGuard plugin is not registered; rebuild the app.',
      );
    }
  }
}
