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

  ThemeOption get theme => _theme;
  Locale get locale => _locale;
  bool get dark => _dark;
  bool get watermarkEnabled => _watermarkEnabled;

  Future<void> loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    _locale = Locale(prefs.getString('language') ?? 'en');
    _theme = AppColors.byId(prefs.getString('theme_id') ?? 'sunset');
    _dark = prefs.getBool('dark_mode') ?? true;
    _watermarkEnabled = prefs.getBool('watermark') ?? true;
    notifyListeners();
  }

  Future<void> setLocale(Locale l) async {
    _locale = l;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', l.languageCode);
  }

  Future<void> setTheme(ThemeOption t) async {
    _theme = t;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme_id', t.id);
  }

  Future<void> toggleDark() async {
    _dark = !_dark;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('dark_mode', _dark);
  }

  Future<void> toggleWatermark() async {
    _watermarkEnabled = !_watermarkEnabled;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('watermark', _watermarkEnabled);
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final appState = AppState();
  await appState.loadPreferences();
  runApp(
    ChangeNotifierProvider.value(
      value: appState,
      child: const CutStoryApp(),
    ),
  );
}
