import 'package:flutter/material.dart';

class AppThemeData {
  static final ThemeData theme = ThemeData(
    scaffoldBackgroundColor: Colors.white,
    brightness: Brightness.light,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.redAccent[700],
      titleTextStyle: TextStyle(fontWeight: .bold, color: Colors.white),
      centerTitle: true,
    ),
  );

  static final ThemeData theme1 = ThemeData(
    scaffoldBackgroundColor: Colors.black,
    brightness: Brightness.dark,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.black,
      titleTextStyle: TextStyle(fontWeight: .bold, color: Colors.white),
      centerTitle: true,
    ),
  );
}
