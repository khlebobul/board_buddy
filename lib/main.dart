import 'package:board_buddy/l10n/l10n.dart';
import 'package:board_buddy/features/splash/view/splash_screen.dart';
import 'package:board_buddy/shared/services/language_service.dart';
import 'package:board_buddy/shared/services/logger_service.dart';
import 'package:board_buddy/shared/services/preferences_service.dart';
import 'package:board_buddy/shared/services/theme_service.dart';
import 'package:board_buddy/config/theme/app_theme.dart';
import 'package:board_buddy/config/routes/routes.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talker_flutter/talker_flutter.dart';
import 'package:talker_bloc_logger/talker_bloc_logger.dart';

final talker = TalkerFlutter.init(
  settings: TalkerSettings(
    enabled: true,
    colors: {
      'error': AnsiPen()..red(),
      'info': AnsiPen()..magenta(),
      'debug': AnsiPen()..green(),
      'bloc-event': AnsiPen()..yellow(),
      'bloc-transition': AnsiPen()..blue(),
      'bloc-create': AnsiPen()..cyan(),
      'bloc-close': AnsiPen()..red(bold: true),
      'success': AnsiPen()..green(),
    },
  ),
);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  LoggerService.initialize(talker);

  Bloc.observer = TalkerBlocObserver(
    talker: talker,
    settings: const TalkerBlocLoggerSettings(
      printEventFullData: false,
      printStateFullData: false,
      printChanges: true,
      printCreations: true,
      printClosings: true,
    ),
  );

  await ThemeService.initializeTheme();

  final keepScreenOn = await PreferencesService.getKeepScreenOn();
  await WakelockPlus.toggle(enable: keepScreenOn);

  FlutterError.onError = (details) {
    talker.handle(details.exception, details.stack);
  };

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) {
    runApp(const MyApp());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static final Future<String> _initialLanguage =
      LanguageService.getInitialLanguage();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeService.themeNotifier,
      builder: (context, themeMode, child) {
        return FutureBuilder<String>(
          future: _initialLanguage,
          builder: (BuildContext context, AsyncSnapshot<String> snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const SizedBox.shrink();
            } else {
              return ValueListenableBuilder<Locale>(
                valueListenable: LanguageService.localeNotifier,
                builder: (context, locale, child) {
                  return MaterialApp(
                    routes: AppRoutes.routes,
                    onGenerateRoute: AppRoutes.onGenerateRoute,
                    debugShowCheckedModeBanner: false,
                    theme: UIThemes.lightTheme(),
                    darkTheme: UIThemes.darkTheme(),
                    themeMode: themeMode,
                    home: const SplashScreen(),
                    locale: locale,
                    navigatorObservers: [TalkerRouteObserver(talker)],
                    builder: (context, child) {
                      return TalkerWrapper(talker: talker, child: child!);
                    },
                    localizationsDelegates: const [
                      S.delegate,
                      ...GlobalMaterialLocalizations.delegates,
                    ],
                    supportedLocales: S.supportedLocales,
                  );
                },
              );
            }
          },
        );
      },
    );
  }
}
