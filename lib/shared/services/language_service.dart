import 'dart:ui';

import 'package:board_buddy/features/splash/view/splash_screen.dart';
import 'package:board_buddy/l10n/l10n.dart';
import 'package:board_buddy/shared/services/preferences_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageService {
  static const String _languageCodeKey = 'language_code';

  /// Active app locale. Blocs read [strings] from this; [MaterialApp] listens
  /// so `S.of(context)` stays on the same language.
  static final ValueNotifier<Locale> localeNotifier = ValueNotifier(
    const Locale('en'),
  );

  static S get strings => lookupS(localeNotifier.value);

  static const List<String> supportedLanguageCodes = [
    'en',
    'ru',
    'de',
    'fr',
    'es',
    'it',
    'zh',
    'ja',
    'ko',
    'hi',
  ];

  static Future<String> getInitialLanguage() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    final String? savedLanguage = prefs.getString(_languageCodeKey);
    final initialLanguage = _resolvedLanguageCode(
      savedLanguage ??
          PlatformDispatcher.instance.locale.languageCode.toLowerCase(),
    );

    if (savedLanguage != initialLanguage) {
      await prefs.setString(_languageCodeKey, initialLanguage);
    }
    localeNotifier.value = Locale(initialLanguage);

    return initialLanguage;
  }

  static String _resolvedLanguageCode(String languageCode) {
    return supportedLanguageCodes.contains(languageCode) ? languageCode : 'en';
  }

  static void changeLanguage(BuildContext context, String languageCode) {
    if (!supportedLanguageCodes.contains(languageCode)) {
      throw ArgumentError('Unsupported language code: $languageCode');
    }

    PreferencesService.setLanguageCode(languageCode).then((_) {
      localeNotifier.value = Locale(languageCode);
      if (!context.mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation1, animation2) =>
              const SplashScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: Duration.zero,
          reverseTransitionDuration: Duration.zero,
        ),
        (Route<dynamic> route) => false,
      );
    });
  }
}
