import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pocki/l10n/app_localizations.dart';

import 'router.dart';
import 'theme/pocki_theme.dart';

final goRouterProvider = Provider<GoRouter>((ref) => createRouter());
final themeProvider = Provider<ThemeData>((ref) => PockiTheme.light());

class PockiApp extends ConsumerWidget {
  const PockiApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);
    final theme = ref.watch(themeProvider);

    return MaterialApp.router(
      title: 'Pocki',
      theme: theme,
      routerConfig: router,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('ko'), Locale('en')],
    );
  }
}
