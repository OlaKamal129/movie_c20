import 'package:flutter/material.dart';

class AppProvider extends ChangeNotifier {

  ThemeMode _themeMode = ThemeMode.dark;

  ThemeMode get themeMode => _themeMode;

  void changeTheme() {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void changeThemeWithMode(ThemeMode mode) {
    if (_themeMode != mode) {
      _themeMode = mode;
      notifyListeners();
    }
  }
  String _local = 'en';

  String get local => _local;

  void changeLocal() {
    _local = _local == 'en' ? 'ar' : 'en';
    notifyListeners();
  }

  void changeLocalWithCode(String code) {
    if (_local != code) {
      _local = code;
      notifyListeners();
    }
  }

  
  Locale get locale => Locale(_local);
}
