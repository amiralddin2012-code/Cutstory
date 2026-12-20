import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../main.dart';
import '../../core/localization/app_localizations.dart';

class LanguagePickerScreen extends StatelessWidget {
  const LanguagePickerScreen({super.key});
  static const flags = {'en': '🇬🇧', 'ar': '🇸🇦', 'fr': '🇫🇷', 'de': '🇩🇪', 'es': '🇪🇸'};
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: Text(l.chooseLanguage)),
      body: ListView(children: AppLocalizations.supportedLocales.map((loc) {
        final selected = state.locale.languageCode == loc.languageCode;
        return ListTile(
          leading: Text(flags[loc.languageCode]!, style: const TextStyle(fontSize: 28)),
          title: Text(AppLocalizations.languageName(loc)),
          trailing: selected ? Icon(Icons.check_rounded, color: Theme.of(context).colorScheme.primary) : null,
          onTap: () => state.setLocale(loc),
        );
      }).toList()),
    );
  }
}
