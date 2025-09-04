// ignore_for_file: public_member_api_docs, sort_constructors_first
import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";
import "package:velocity_x/velocity_x.dart";

class MyThemes {
  TextTheme lightThemeFont;
  TextTheme darkThemeFont;
  MyThemes({required this.lightThemeFont, required this.darkThemeFont});

  ThemeData get lightTheme => ThemeData(
    dividerColor: Colors.black,
    shadowColor: lightBlueColor,
    cardColor: darkCreamColor,
    focusColor: deepPurpleColor,
    canvasColor: faintPurpleColor,
    splashColor: Colors.white,
    brightness: Brightness.light,
    textTheme: lightThemeFont,
    scaffoldBackgroundColor: lightCreamColor,
    drawerTheme: DrawerThemeData(backgroundColor: lightCreamColor),
    appBarTheme: AppBarTheme(
      backgroundColor: blueColor,
      centerTitle: true,
      titleTextStyle: GoogleFonts.lato(
        textStyle: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 30.0,
        ),
      ),
      iconTheme: IconThemeData(color: Colors.white),
    ),
  );

  ThemeData get darkTheme => ThemeData(
    dividerColor: Colors.white,
    shadowColor: lightPurpleColor,
    cardColor: faintDarkBlueColor,
    focusColor: darkIndigoColor,
    canvasColor: lightIndigoColor,
    splashColor: const Color.fromARGB(255, 21, 21, 21),
    textTheme: darkThemeFont,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: darkBlueColor,
    drawerTheme: DrawerThemeData(backgroundColor: darkBlueColor),
    appBarTheme: AppBarTheme(
      backgroundColor: darkPurpleColor,
      centerTitle: true,
      titleTextStyle: GoogleFonts.lato(
        textStyle: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 30.0,
        ),
      ),
      iconTheme: IconThemeData(color: Colors.white),
    ),
  );

  static Color faintDarkBlueColor = const Color.fromARGB(255, 0, 41, 76);
  static Color darkBlueColor = const Color.fromARGB(255, 0, 25, 46);
  static Color lightCreamColor = const Color.fromARGB(255, 210, 210, 210);
  static Color darkCreamColor = const Color.fromARGB(255, 199, 199, 199);
  static Color lightPurpleColor = const Color.fromARGB(255, 144, 106, 250);
  static Color darkPurpleColor = const Color.fromARGB(255, 103, 16, 252);
  static Color lightBlueColor = Vx.blue400;
  static Color blueColor = Vx.blue500;
  static Color deepPurpleColor = Colors.deepPurpleAccent;
  static Color darkIndigoColor = Vx.indigo700;
  static Color faintPurpleColor = Color.fromARGB(255, 144, 106, 250);
  static Color lightIndigoColor = Vx.indigo500;
  static Color greenColor = Vx.green500;
  static Color fullBlueColor = const Color.fromARGB(255, 0, 144, 147);
}
