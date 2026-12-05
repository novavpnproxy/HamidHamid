import 'package:flutter/material.dart';

import '../services/storage_service.dart';

class PerAppVpnScreen extends StatefulWidget {
  const PerAppVpnScreen({super.key});

  @override
  State<PerAppVpnScreen> createState() => _PerAppVpnScreenState();
}

class _PerAppVpnScreenState extends State<PerAppVpnScreen> {
  final _storage = StorageService();
  String _mode = 'all';
  final Set<String> _selected = <String>{};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final mode = await _storage.readPerAppVpnMode();
    final packages = await _storage.readPerAppVpnPackages();
    if (!mounted) return;
    setState(() {
      _mode = mode;
      _selected
        ..clear()
        ..addAll(packages);
      _loading = false;
    });
  }

  Future<void> _saveMode(String mode) async {
    await _storage.writePerAppVpnMode(mode);
    if (mounted) setState(() => _mode = mode);
  }

  Future<void> _saveSelection() async {
    await _storage.writePerAppVpnPackages(_selected.toList(growable: false));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Per-app VPN')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                RadioListTile<String>(
                  value: 'all',
                  groupValue: _mode,
                  title: const Text('Tunnel all phone apps'),
                  onChanged: (value) => value == null ? null : _saveMode(value),
                ),
                RadioListTile<String>(
                  value: 'include',
                  groupValue: _mode,
                  title: const Text('Tunnel only selected apps'),
                  onChanged: (value) => value == null ? null : _saveMode(value),
                ),
                RadioListTile<String>(
                  value: 'exclude',
                  groupValue: _mode,
                  title: const Text('Exclude selected apps from tunnel'),
                  onChanged: (value) => value == null ? null : _saveMode(value),
                ),
                if (_mode != 'all') ...[
                  const Divider(),
                  TextField(
                    decoration: const InputDecoration(
                      labelText: 'Android package names',
                      hintText: 'com.example.app, com.example.other',
                    ),
                    controller: TextEditingController(
                      text: _selected.join(', '),
                    ),
                    onSubmitted: (value) async {
                      _selected
                        ..clear()
                        ..addAll(value
                            .split(',')
                            .map((e) => e.trim())
                            .where((e) => e.isNotEmpty));
                      await _saveSelection();
                      if (mounted) setState(() {});
                    },
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: _selected
                        .map((packageName) => Chip(
                              label: Text(packageName),
                              onDeleted: () async {
                                setState(() => _selected.remove(packageName));
                                await _saveSelection();
                              },
                            ))
                        .toList(growable: false),
                  ),
                ],
              ],
            ),
    );
  }
}
