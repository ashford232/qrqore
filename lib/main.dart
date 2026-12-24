import 'package:material_ui/material_ui.dart';

import 'package:qrqore/views/home.dart';

void main() {
  runApp(const QrQore());
}

class QrQore extends StatefulWidget {
  const QrQore({super.key});

  static const _appBarTheme = AppBarThemeData(
    elevation: 0,
    scrolledUnderElevation: 0,
    surfaceTintColor: Colors.transparent,
  );

  @override
  State<QrQore> createState() => _QrQoreState();
}

class _QrQoreState extends State<QrQore> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        brightness: Brightness.light,
        useMaterial3: true,
        fontFamily: 'AtkinsonHyperlegibleNext',

        appBarTheme: QrQore._appBarTheme,
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.blue,
        brightness: Brightness.dark,
        useMaterial3: true,
        fontFamily: 'AtkinsonHyperlegibleNext',
        appBarTheme: QrQore._appBarTheme,
      ),
      localizationsDelegates: [GlobalMaterialLocalizations.delegate],
      supportedLocales: const [Locale('en')],
      themeMode: ThemeMode.system,
      home: const Home(),
    );
  }
}
