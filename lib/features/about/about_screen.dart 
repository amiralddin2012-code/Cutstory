import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/localization/app_localizations.dart';
import '../../widgets/watermark.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(l.about)),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Center(child: Container(width: 110, height: 110, decoration: BoxDecoration(color: cs.primary, borderRadius: BorderRadius.circular(28)),
          child: const Icon(Icons.content_cut_rounded, size: 60, color: Colors.white))),
        const SizedBox(height: 16),
        Center(child: Text(AppConstants.appName, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold))),
        const SizedBox(height: 4),
        Center(child: Text('${l.version} ${AppConstants.version}  •  ${l.build} ${AppConstants.buildNumber}')),
        const SizedBox(height: 20),
        Card(child: Padding(padding: const EdgeInsets.all(16), child: Text(l.appDescription, style: const TextStyle(height: 1.6)))),
        const SizedBox(height: 16),
        ListTile(title: Text(l.developer, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(AppConstants.developerName)),
        ListTile(title: Text(l.contactUs, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(AppConstants.contactEmail)),
        const SizedBox(height: 32),
        const Center(child: Watermark()),
      ]),
    );
  }
}
