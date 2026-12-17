import 'package:board_buddy/l10n/l10n.dart';
import 'package:board_buddy/shared/services/language_service.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('unsupported saved locale falls back to English everywhere', () async {
    SharedPreferences.setMockInitialValues({'language_code': 'xx'});
    LanguageService.localeNotifier.value = const Locale('ru');

    expect(await LanguageService.getInitialLanguage(), 'en');
    expect(LanguageService.localeNotifier.value, const Locale('en'));
    expect(LanguageService.strings.pointsCount(1), 'point');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('language_code'), 'en');
  });

  test('generated locales match the language service', () {
    expect(
      S.supportedLocales.map((locale) => locale.languageCode).toSet(),
      LanguageService.supportedLanguageCodes.toSet(),
    );
  });

  test('english placeholders and plurals', () {
    final strings = lookupS(const Locale('en'));

    expect(strings.pointsCount(0), 'points');
    expect(strings.pointsCount(1), 'point');
    expect(strings.pointsCount(2), 'points');
    expect(
      strings.didPlayerReachBid('alex', 100),
      'did alex reach their bid (100 points)?',
    );
  });

  test('russian plural categories keep one, few, and many', () {
    final strings = lookupS(const Locale('ru'));

    expect(strings.pointsCount(1), 'очко');
    expect(strings.pointsCount(2), 'очка');
    expect(strings.pointsCount(5), 'очков');
    expect(strings.pointsCount(11), 'очков');
    expect(strings.pointsCount(21), 'очко');
    expect(strings.pointsCount(22), 'очка');
    expect(
      strings.didPlayerReachBid('Алекс', 120),
      'набрал ли Алекс свою ставку (120 очков)?',
    );
  });

  test('every locale substitutes both placeholders', () {
    for (final code in LanguageService.supportedLanguageCodes) {
      final message = lookupS(Locale(code)).didPlayerReachBid('Alex', 120);

      expect(message, contains('Alex'), reason: code);
      expect(message, contains('120'), reason: code);
      expect(message, isNot(contains('{playerName}')), reason: code);
      expect(message, isNot(contains('{winningBid}')), reason: code);
      expect(lookupS(Locale(code)).pointsCount(1), isNotEmpty, reason: code);
    }
  });
}
