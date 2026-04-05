import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_start.dart';
import 'core/theme/light_theme.dart';
import 'core/theme/dark_theme.dart';
import 'core/localization/locale_provider.dart';
import 'core/localization/app_localization_delegate.dart';

import 'features/onboarding/onboarding_screen.dart';

class QariApp extends ConsumerWidget {
  const QariApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);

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
        final locale = Localizations.localeOf(context);

        return Directionality(
          textDirection: locale.languageCode == 'ar'
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: child!,
        );
      },

      theme: LightTheme.theme,
      darkTheme: DarkTheme.theme,
      themeMode: ThemeMode.system,

      home: const AppStart(),
    );
  }
}
