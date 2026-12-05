/// One WireGuard interface and peer, parsed from a wg-quick configuration.
class WireGuardConfig {
  const WireGuardConfig({
    required this.address,
    required this.serverPublicKey,
    required this.endpoint,
    required this.allowedIps,
    this.dns = const [],
    this.privateKey,
    this.presharedKey,
    this.persistentKeepalive = 25,
    this.mtu = 1280,
  });

  final String address;
  final String serverPublicKey;
  final String endpoint;
  final List<String> allowedIps;
  final List<String> dns;
  final String? privateKey;
  final String? presharedKey;
  final int persistentKeepalive;
  final int mtu;

  factory WireGuardConfig.parse(String text) {
    final interface = <String, String>{};
    final peer = <String, String>{};
    Map<String, String>? section;
    var peerCount = 0;
    for (final raw in text.split(RegExp(r'\r?\n'))) {
      final line = raw.split('#').first.trim();
      if (line.isEmpty) continue;
      if (line.toLowerCase() == '[interface]') {
        section = interface;
        continue;
      }
      if (line.toLowerCase() == '[peer]') {
        if (++peerCount > 1) throw const FormatException('Only one [Peer] is supported.');
        section = peer;
        continue;
      }
      final separator = line.indexOf('=');
      if (section == null || separator < 1) continue;
      final key = line.substring(0, separator).trim().toLowerCase();
      final value = line.substring(separator + 1).trim();
      section[key] = section.containsKey(key) ? '${section[key]}, $value' : value;
    }
    String requiredValue(Map<String, String> values, String key) {
      final value = values[key];
      if (value == null || value.isEmpty) throw FormatException('Missing $key.');
      return value;
    }
    List<String> list(String? value) => (value ?? '')
        .split(',').map((item) => item.trim()).where((item) => item.isNotEmpty).toList();
    final keepalive = peer['persistentkeepalive'];
    return WireGuardConfig(
      address: list(requiredValue(interface, 'address')).join(', '),
      serverPublicKey: requiredValue(peer, 'publickey'),
      endpoint: requiredValue(peer, 'endpoint'),
      allowedIps: list(requiredValue(peer, 'allowedips')),
      dns: list(interface['dns']),
      privateKey: interface['privatekey'],
      presharedKey: peer['presharedkey'],
      persistentKeepalive: keepalive == null || keepalive.toLowerCase() == 'off'
          ? 0
          : int.tryParse(keepalive) ?? 0,
      mtu: int.tryParse(interface['mtu'] ?? '') ?? 1280,
    );
  }

  String? validate() {
    if (address.trim().isEmpty) return 'address is empty';
    if (!_key.hasMatch(serverPublicKey.trim())) return 'serverPublicKey is invalid';
    if (!_endpoint.hasMatch(endpoint.trim())) return 'endpoint is invalid';
    if (allowedIps.isEmpty) return 'allowedIps is empty';
    if (privateKey != null && !_key.hasMatch(privateKey!.trim())) return 'privateKey is invalid';
    if (presharedKey != null && !_key.hasMatch(presharedKey!.trim())) return 'presharedKey is invalid';
    if (persistentKeepalive < 0 || persistentKeepalive > 65535) return 'keepalive out of range';
    if (mtu < 576 || mtu > 65535) return 'mtu out of range';
    return null;
  }

  Map<String, Object?> toMap() => {
        'address': address.split(',').map((item) => item.trim()).where((item) => item.isNotEmpty).toList(),
        'serverPublicKey': serverPublicKey.trim(),
        'endpoint': endpoint.trim(),
        'allowedIps': allowedIps.map((item) => item.trim()).where((item) => item.isNotEmpty).toList(),
        'dns': dns.map((item) => item.trim()).where((item) => item.isNotEmpty).toList(),
        'privateKey': privateKey?.trim(),
        'presharedKey': presharedKey?.trim(),
        'keepalive': persistentKeepalive,
        'mtu': mtu,
      };

  static final _key = RegExp(r'^[A-Za-z0-9+/]{42}[AEIMQUYcgkosw480]=$');
  static final _endpoint = RegExp(r'^(\[[0-9A-Fa-f:.]+\]|[^\s:\[\]]+):\d{1,5}$');
}
