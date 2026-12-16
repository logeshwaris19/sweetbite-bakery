import 'package:flutter/material.dart';

import 'site.dart';
import 'store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final store = await BakeryStore.create();
  runApp(SweetBiteApp(store: store));
}

class SweetBiteApp extends StatelessWidget {
  const SweetBiteApp({super.key, required this.store});

  final BakeryStore store;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: store,
      builder: (context, _) {
        return MaterialApp(
          title: 'SweetBite Bakery',
          debugShowCheckedModeBanner: false,
          theme: _buildTheme(Brightness.light),
          darkTheme: _buildTheme(Brightness.dark),
          themeMode: store.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          onGenerateRoute: (settings) {
            final route = settings.name ?? '/';
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (_) => SiteScaffold(store: store, route: route),
            );
          },
        );
      },
    );
  }

  ThemeData _buildTheme(Brightness brightness) {
    const gold = Color(0xFFEFBD7E);
    final dark = brightness == Brightness.dark;
    final scheme =
        ColorScheme.fromSeed(
          seedColor: const Color(0xFFAD6B3B),
          brightness: brightness,
        ).copyWith(
          primary: gold,
          onPrimary: const Color(0xFF241712),
          secondary: const Color(0xFFAD6B3B),
          surface: dark ? const Color(0xFF241B16) : const Color(0xFFFFFDF9),
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: dark
          ? const Color(0xFF17110E)
          : const Color(0xFFFFFAF4),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF211510),
        foregroundColor: Color(0xFFFFFAF4),
        surfaceTintColor: Colors.transparent,
      ),
      dividerColor: dark ? const Color(0xFF49372B) : const Color(0xFFEADFD4),
      textTheme: ThemeData(brightness: brightness).textTheme.apply(
        bodyColor: dark ? const Color(0xFFF3E7DB) : const Color(0xFF2A1B14),
        displayColor: dark ? const Color(0xFFF3E7DB) : const Color(0xFF2A1B14),
      ),
    );
  }
}
