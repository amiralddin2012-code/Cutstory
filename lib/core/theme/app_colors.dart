import 'package:flutter/material.dart';

class ThemeOption {
  final String id;
  final String name;
  final Color primary;
  final Color secondary;
  final Color accent;
  const ThemeOption({
    required this.id,
    required this.name,
    required this.primary,
    required this.secondary,
    required this.accent,
  });
  LinearGradient get gradient => LinearGradient(
        colors: [primary, secondary],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
}

class AppColors {
  static const List<ThemeOption> themes = [
    ThemeOption(id: 'sunset', name: 'Sunset', primary: Color(0xFFFF6B35), secondary: Color(0xFFF7C59F), accent: Color(0xFFFFE66D)),
    ThemeOption(id: 'ocean', name: 'Ocean', primary: Color(0xFF0077B6), secondary: Color(0xFF00B4D8), accent: Color(0xFF90E0EF)),
    ThemeOption(id: 'royal', name: 'Royal', primary: Color(0xFF6A0DAD), secondary: Color(0xFF9D4EDD), accent: Color(0xFFE0AAFF)),
    ThemeOption(id: 'forest', name: 'Forest', primary: Color(0xFF2D6A4F), secondary: Color(0xFF52B788), accent: Color(0xFFB7E4C7)),
    ThemeOption(id: 'cherry', name: 'Cherry', primary: Color(0xFFD90429), secondary: Color(0xFFEF233C), accent: Color(0xFFFF8FA3)),
    ThemeOption(id: 'midnight', name: 'Midnight', primary: Color(0xFF1B263B), secondary: Color(0xFF415A77), accent: Color(0xFF778DA9)),
  ];
  static ThemeOption byId(String id) => themes.firstWhere((t) => t.id == id, orElse: () => themes[0]);
}
