import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  bool _useSystemTheme = true;
  bool _hidePreview = false;
  bool _appLock = false;

  bool get useSystemTheme => _useSystemTheme;
  bool get hidePreview => _hidePreview;
  bool get appLock => _appLock;

  SettingsProvider() {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    _useSystemTheme = prefs.getBool('systemTheme') ?? true;
    _hidePreview = prefs.getBool('hidePreview') ?? false;
    _appLock = prefs.getBool('appLock') ?? false;
    notifyListeners();
  }

  Future<void> toggleSystemTheme(bool value) async {
    _useSystemTheme = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('systemTheme', value);
    notifyListeners();
  }

  Future<void> toggleHidePreview(bool value) async {
    _hidePreview = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('hidePreview', value);
    notifyListeners();
  }

  Future<void> toggleAppLock(bool value) async {
    _appLock = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('appLock', value);
    notifyListeners();
  }
}
