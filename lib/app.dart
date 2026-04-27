import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_start.dart';
import 'core/theme/light_theme.dart';
import 'core/theme/dark_theme.dart';
import 'core/localization/locale_provider.dart';
import 'core/localization/app_localization_delegate.dart';
import 'core/theme/theme_provider.dart';

import 'features/onboarding/onboarding_screen.dart';

class QariApp extends ConsumerWidget {
  const QariApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    final themeMode = ref.watch(themeProvider);

    return MaterialApp(
      title: 'QARI',
      debugShowCheckedModeBanner: false,

      locale: locale,

      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
        Locale('fr'),
        Locale('es'),
        Locale('ur'),
        Locale('zh'),
        Locale('tr'),
        Locale('ru'),
        Locale('it'),
        Locale('pt'),
        Locale('de'),
      ],

      localizationsDelegates: const [
        AppLocalizationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      builder: (context, child) {
        if (child == null) return const SizedBox.shrink();
        
        final locale = Localizations.localeOf(context);
        final rtlLanguages = ['ar', 'ur'];

        return Directionality(
          textDirection: rtlLanguages.contains(locale.languageCode)
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: child,
        );
      },

      theme: LightTheme.theme,
      darkTheme: DarkTheme.theme,
      themeMode: themeMode,

      home: const AppStart(),
    );
  }
}
