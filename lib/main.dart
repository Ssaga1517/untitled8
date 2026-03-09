import 'package:flutter/material.dart';
import 'package:untitled8/ThemeApp.dart';
import 'HomeScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: AppThemeData.theme,
      darkTheme: AppThemeData.theme1,
      themeMode: .system,
      home: Homescreen(),
    );
  }
}
