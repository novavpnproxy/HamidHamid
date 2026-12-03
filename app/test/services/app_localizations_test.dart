import 'package:flutter_test/flutter_test.dart';
import 'package:nova_vpn_app/services/app_localizations.dart';

void main() {
  const keys = <String>[
    'settings',
    'account',
    'network',
    'split',
    'appearance',
    'light',
    'application',
    'language',
    'contact',
    'faq',
    'privacy',
    'terms',
    'version',
    'close',
    'save',
    'cancel',
    'soon',
    'join',
    'connected',
    'connecting',
    'disconnected',
    'selectServer',
    'locations',
    'favorites',
    'recent',
  ];

  test('exposes all 36 language choices', () {
    expect(NovaLocalizations.supportedLanguageCodes, hasLength(36));
    expect(NovaLocalizations.supportedLanguageCodes.toSet(), hasLength(36));
  });

  test('has a non-empty translation for every supported language and key', () {
    for (final language in NovaLocalizations.supportedLanguageCodes) {
      for (final key in keys) {
        expect(
          NovaLocalizations.text(language, key),
          isNotEmpty,
          reason: 'Missing translation: $language / $key',
        );
      }
    }
  });

  test('marks right-to-left languages correctly', () {
    for (final language in ['fa', 'fa-AF', 'ar', 'ur', 'he']) {
      expect(NovaLocalizations.isRtl(language), isTrue);
    }
    for (final language in ['en', 'de', 'fr', 'tr']) {
      expect(NovaLocalizations.isRtl(language), isFalse);
    }
  });
}
