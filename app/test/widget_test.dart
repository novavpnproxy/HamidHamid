import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nova_vpn_app/app.dart';

void main() {
  testWidgets('renders the approved NOVA splash branding', (tester) async {
    await tester.pumpWidget(const NovaVpnApp());

    expect(find.text('NOVA VPN'), findsOneWidget);
    expect(find.text('JEYRAN GROUP'), findsOneWidget);
    expect(find.text('اینترنت آزاد را با ما تجربه کنید'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
  });
}
