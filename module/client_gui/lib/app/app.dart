import 'package:ff_client_gui/app/home.dart';
import 'package:ff_client_gui/l10n/app_localizations.dart';
import 'package:ff_client_gui/l10n/l10n.dart';
import 'package:ff_common_widget/theme/fast_forward_theme.dart';
import 'package:flutter/material.dart';

class FastForwardClientGuiApp extends StatelessWidget {
  const FastForwardClientGuiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => context.l10n.appTitle ?? 'FastForward Client GUI',
      theme: FastForwardTheme.dark(
        accentColor: const Color(0xFF6B7EFF),
      ),
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const FastForwardClientGuiHomeScreen(),
    );
  }
}
