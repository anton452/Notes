import 'package:flutter/material.dart';

final ThemeData appThemeLight = ThemeData(
  brightness: Brightness.light,
  primarySwatch: Colors.indigo,
  scaffoldBackgroundColor: Colors.grey[100],
  textTheme: TextTheme(
    bodyMedium: TextStyle(fontSize: 18, color: Colors.black87),
  ),
);

final ThemeData appThemeDark = ThemeData(
  brightness: Brightness.dark,
  primarySwatch: Colors.indigo,
  scaffoldBackgroundColor: Colors.grey[900],
  textTheme: TextTheme(
    bodyMedium: TextStyle(fontSize: 18, color: Colors.white70),
  ),
);
