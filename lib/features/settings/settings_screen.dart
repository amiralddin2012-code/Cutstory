import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../main.dart';
import '../../core/constants/app_constants.dart';
import '../../core/localization/app_localizations.dart';
import '../../widgets/donate_button.dart';
import '../../widgets/watermark.dart';
import '../about/about_screen.dart';
import '../language/language_picker_screen.dart';
import '../themes/theme_picker_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _openExternal(BuildContext context, Uri uri) async {
    try {
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!opened && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No compatible app or page could be opened.')),
        );
      }
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to open link: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: Text(l.settings)),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        _Row(icon: Icons.translate_rounded, title: l.language, subtitle: AppLocalizations.languageName(state.locale),
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LanguagePickerScreen()))),
        _Row(icon: Icons.palette_rounded, title: l.themes, subtitle: state.theme.name,
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ThemePickerScreen()))),
        SwitchListTile(title: Text(state.dark ? l.darkMode : l.lightMode), secondary: const Icon(Icons.dark_mode_rounded),
          value: state.dark, onChanged: (_) => state.toggleDark()),
        SwitchListTile(title: Text(l.watermark), secondary: const Icon(Icons.branding_watermark_rounded),
          value: state.watermarkEnabled, onChanged: (_) => state.toggleWatermark()),
        const Divider(height: 24),
        const Padding(padding: EdgeInsets.symmetric(vertical: 8), child: DonateButton()),
        _Row(icon: Icons.favorite_rounded, title: l.likeApp, onTap: () => _openExternal(context, Uri.parse('https://play.google.com/store/apps/details?id=com.cutstory.cutstory'))),
        _Row(icon: Icons.mail_rounded, title: l.contactUs, subtitle: AppConstants.contactEmail,
          onTap: () => _openExternal(context, Uri(scheme: 'mailto', path: AppConstants.contactEmail, queryParameters: {'subject': 'CutStory support'}))),
        _Row(icon: Icons.info_rounded, title: l.about, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutScreen()))),
        const SizedBox(height: 32),
        const Center(child: Watermark()),
        const SizedBox(height: 12),
        Center(child: Text('${AppConstants.copyright} ${l.copyright}', textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: Theme.of(context).disabledColor))),
      ]),
    );
  }
}

class _Row extends StatelessWidget {
  final IconData icon; final String title; final String? subtitle; final VoidCallback onTap;
  const _Row({required this.icon, required this.title, this.subtitle, required this.onTap});
  @override
  Widget build(BuildContext context) => Card(margin: const EdgeInsets.symmetric(vertical: 6),
    child: ListTile(leading: Icon(icon), title: Text(title), subtitle: subtitle != null ? Text(subtitle!) : null,
      trailing: const Icon(Icons.chevron_right_rounded), onTap: onTap));
}
