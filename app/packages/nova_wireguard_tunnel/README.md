# nova_wireguard_tunnel

NOVA's Android-only Flutter WireGuard plugin, based on `flutter_wireguard_tunnel` 0.1.1 (MIT) and the official WireGuard GoBackend. It adds `all`, `include`, and `exclude` app routing. The fork must retain the upstream copyright and MIT license notice when distributed.

The native bridge places selected package names into WireGuard's `Interface.Builder.includeApplications` or `excludeApplications`. `GoBackend` applies those values to Android's `VpnService.Builder` before establishing the TUN interface. An empty include list is rejected to avoid accidentally starting a tunnel with ambiguous routing. NOVA itself is always included in include mode to keep app-originated tunnel checks reachable, and cannot be excluded.

The Android manifest query lists user-launchable apps rather than requesting broad `QUERY_ALL_PACKAGES`. Some installed apps without a launcher activity will therefore not appear in the picker.

The plugin is currently vendored under `app/packages/nova_wireguard_tunnel` because creating a separate GitHub repository was blocked by account permissions. It is not yet a device-verified release. Run `flutter test` and an Android build, then verify routing on a real device before distributing.
