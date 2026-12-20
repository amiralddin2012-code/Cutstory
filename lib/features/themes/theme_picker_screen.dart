import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../main.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_colors.dart';

class ThemePickerScreen extends StatelessWidget {
  const ThemePickerScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: Text(l.chooseTheme)),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 16, crossAxisSpacing: 16),
        itemCount: AppColors.themes.length,
        itemBuilder: (_, i) {
          final t = AppColors.themes[i];
          final selected = state.theme.id == t.id;
          return GestureDetector(
            onTap: () => state.setTheme(t),
            child: Container(
              decoration: BoxDecoration(gradient: t.gradient, borderRadius: BorderRadius.circular(20),
                border: Border.all(color: selected ? Colors.white : Colors.transparent, width: 3)),
              child: Stack(children: [
                Positioned(bottom: 12, left: 12, child: Text(t.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18))),
                if (selected) const Positioned(top: 10, right: 10, child: Icon(Icons.check_circle_rounded, color: Colors.white)),
              ]),
            ),
          );
        },
      ),
    );
  }
}
