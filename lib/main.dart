import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app.dart';
import 'core/theme/app_colors.dart';

class AppState extends ChangeNotifier {
  ThemeOption _theme = AppColors.themes[0];
  Locale _locale = const Locale('en');
  bool _dark = true;
  bool _watermarkEnabled = true;
  int _preferenceRevision = 0;

  ThemeOption get theme => _theme;
  Locale get locale => _locale;
  bool get dark => _dark;
  bool get watermarkEnabled => _watermarkEnabled;

  Future<void> loadPreferences() async {
    final revisionAtStart = _preferenceRevision;
    try {
      final prefs = await SharedPreferences.getInstance();
      if (revisionAtStart != _preferenceRevision) return;
      final language = prefs.getString('language') ?? 'en';
      _locale = Locale(language);
      _theme = AppColors.byId(prefs.getString('theme_id') ?? 'sunset');
      _dark = prefs.getBool('dark_mode') ?? true;
      _watermarkEnabled = prefs.getBool('watermark') ?? true;
      notifyListeners();
    } catch (error, stackTrace) {
      debugPrint('CutStory: failed to load preferences: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  Future<void> setLocale(Locale l) async {
    _preferenceRevision++;
    _locale = l;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('language', l.languageCode);
    } catch (error) {
      debugPrint('CutStory: failed to save language preference: $error');
    }
  }

  Future<void> setTheme(ThemeOption t) async {
    _theme = t;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('theme_id', t.id);
    } catch (error) {
      debugPrint('CutStory: failed to save theme preference: $error');
    }
  }

  Future<void> toggleDark() async {
    _dark = !_dark;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('dark_mode', _dark);
    } catch (error) {
      debugPrint('CutStory: failed to save dark mode preference: $error');
    }
  }

  Future<void> toggleWatermark() async {
    _watermarkEnabled = !_watermarkEnabled;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('watermark', _watermarkEnabled);
    } catch (error) {
      debugPrint('CutStory: failed to save watermark preference: $error');
    }
  }
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final appState = AppState();
  runApp(
    ChangeNotifierProvider.value(
      value: appState,
      child: const CutStoryApp(),
    ),
  );
  unawaited(appState.loadPreferences());
}
