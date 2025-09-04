import "package:calculator/pages/main_page.dart";
import "package:calculator/pages/history_page.dart";
import "package:calculator/utils/my_routes.dart";
import "package:calculator/utils/my_theme.dart";
import "package:calculator/utils/theme_notifier.dart";
import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";
import "package:provider/provider.dart";

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeNotifier(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final lightThemeFont = GoogleFonts.latoTextTheme(
      ThemeData.light().textTheme,
    );
    final darkThemeFont = GoogleFonts.latoTextTheme(ThemeData.dark().textTheme);
    final themeNotifier = Provider.of<ThemeNotifier>(context);
    var mytheme = MyThemes(
      lightThemeFont: lightThemeFont,
      darkThemeFont: darkThemeFont,
    );
    return MaterialApp(
      themeMode: themeNotifier.currentTheme,
      theme: mytheme.lightTheme,
      darkTheme: mytheme.darkTheme,

      debugShowCheckedModeBanner: false,
      initialRoute: MyRoutes.calculatorRoute,
      routes: {
        MyRoutes.calculatorRoute: (context) => MainPage(),
        MyRoutes.historyRoute: (context) => MyHistory(),
      },
    );
  }
}
