import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  late ThemeData _selectedTheme;
  //Typography defaultTypography;
  late SharedPreferences prefs;
  //ThemeData dark = ThemeData.dark().copyWith();
  late ThemeData light = ThemeData.light().copyWith();

  ThemeData darkTheme = ThemeData(
    appBarTheme: const AppBarTheme(
      backgroundColor: Color.fromARGB(255, 29, 29, 29),
    ),
    scaffoldBackgroundColor: const Color.fromARGB(255, 0, 0, 0),
    primaryColor: Colors.black87,
    brightness: Brightness.dark,
    highlightColor: Colors.white,
    colorScheme: const ColorScheme.dark(
      surface: Colors.black54,
    ),
    textSelectionTheme:
        const TextSelectionThemeData(selectionColor: Colors.grey),
  );

  ThemeProvider(bool darkThemeOn) {
    _selectedTheme = darkTheme;
  }

  ThemeData getTheme() => _selectedTheme;
}
