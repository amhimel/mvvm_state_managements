import 'package:flutter/material.dart';
import 'package:mvvm_statemanagements/constants/theme_data.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider with ChangeNotifier {
  ThemeData _themeMode = MyAppTheme.lightTheme;
  ThemeData get themeData => _themeMode;
  final String themeKey = 'isDarkMode';
  ThemeProvider(){
    loadTheme();
  }

  Future<void> toggleTheme() async {
    final preferences = await SharedPreferences.getInstance();
    _themeMode = _themeMode == MyAppTheme.darkTheme
        ? MyAppTheme.lightTheme
        : MyAppTheme.darkTheme;
    await preferences.setBool(themeKey, _themeMode == MyAppTheme.darkTheme);
    notifyListeners();
  }
  Future<void> loadTheme() async {
    final preferences =
    await SharedPreferences.getInstance();
    final isDarkMode =
        preferences.getBool(themeKey) ?? false;
    _themeMode = isDarkMode
        ? MyAppTheme.darkTheme
        : MyAppTheme.lightTheme;
    notifyListeners();
  }
}
