import 'package:flutter/material.dart';
import 'core/api_client.dart';
import 'core/constants.dart';
import 'screens/auth_gate.dart';
import 'core/l10n.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await L10n.init(); // recharge la langue sauvegardée
  await ApiClient.init(); // recharge le token sauvegardé
  runApp(const ClientApp());
}

class ClientApp extends StatelessWidget {
  const ClientApp({super.key});

  static OutlineInputBorder _border(Color c, [double w = 1]) =>
      OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: c, width: w));

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<String>(
        valueListenable: L10n.lang,
        builder: (_, lang, __) => _app(lang),
      );

  Widget _app(String lang) => MaterialApp(
        title: 'Easy Auto',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: kBg,
          colorScheme: ColorScheme.fromSeed(seedColor: kBlue, primary: kBlue, secondary: kYellow),
          dividerTheme: const DividerThemeData(color: kLine, space: 1, thickness: 1),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            foregroundColor: kInk,
            elevation: 0,
            scrolledUnderElevation: 0,
            surfaceTintColor: Colors.transparent,
          ),
          floatingActionButtonTheme: const FloatingActionButtonThemeData(
            backgroundColor: kYellow,
            foregroundColor: kNavy,
            elevation: 4,
          ),
          filledButtonTheme: FilledButtonThemeData(
            style: FilledButton.styleFrom(
              backgroundColor: kBlue,
              foregroundColor: Colors.white,
              minimumSize: const Size(0, 48),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              textStyle: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: kBg,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            border: _border(Colors.transparent),
            enabledBorder: _border(kLine),
            focusedBorder: _border(kBlue, 1.8),
            labelStyle: const TextStyle(color: kMuted),
          ),
          chipTheme: ChipThemeData(
            backgroundColor: Colors.white,
            selectedColor: kBlue,
            side: const BorderSide(color: kLine),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            labelStyle: const TextStyle(fontWeight: FontWeight.w700, color: kInk),
            secondaryLabelStyle: const TextStyle(fontWeight: FontWeight.w700, color: Colors.white),
            checkmarkColor: Colors.white,
            showCheckmark: false,
          ),
          navigationBarTheme: NavigationBarThemeData(
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.transparent,
            indicatorColor: kYellowSoft,
            height: 68,
            labelTextStyle: WidgetStateProperty.resolveWith((s) => TextStyle(
                  fontSize: 11,
                  fontWeight: s.contains(WidgetState.selected) ? FontWeight.w800 : FontWeight.w500,
                  color: s.contains(WidgetState.selected) ? kInk : kMuted,
                )),
            iconTheme: WidgetStateProperty.resolveWith((s) => IconThemeData(color: s.contains(WidgetState.selected) ? kBlue : kMuted)),
          ),
        ),
        // Sens d'écriture : droite → gauche pour l'arabe
        builder: (context, child) => Directionality(textDirection: L10n.dir, child: child!),
        // La clé reconstruit tout l'écran quand la langue change
        home: KeyedSubtree(key: ValueKey(lang), child: const AuthGate()),
      );
}
