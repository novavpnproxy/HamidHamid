/// Policy passed to Android when creating the WireGuard VPN interface.
enum PerAppTunnelMode {
  all,
  include,
  exclude,
}

extension PerAppTunnelModeValue on PerAppTunnelMode {
  String get wireValue => name;

  static PerAppTunnelMode parse(String? value) => PerAppTunnelMode.values
      .where((mode) => mode.name == value)
      .firstOrNull ?? PerAppTunnelMode.all;
}

/// Validates and prepares package selections for the native VPN builder.
class PerAppVpnPolicy {
  const PerAppVpnPolicy({
    required this.mode,
    required this.packageNames,
  });

  final PerAppTunnelMode mode;
  final List<String> packageNames;

  factory PerAppVpnPolicy.create({
    required PerAppTunnelMode mode,
    required Iterable<String> packageNames,
  }) {
    final packages = packageNames
        .map((name) => name.trim())
        .where((name) => name.isNotEmpty)
        .toSet()
        .toList(growable: false);
    if (mode == PerAppTunnelMode.include && packages.isEmpty) {
      throw const FormatException(
        'Choose at least one app for the selected-apps-only mode.',
      );
    }
    return PerAppVpnPolicy(mode: mode, packageNames: packages);
  }

  Map<String, Object?> toMap() => {
        'tunnelMode': mode.wireValue,
        'packageNames': mode == PerAppTunnelMode.all
            ? const <String>[]
            : packageNames,
      };
}
