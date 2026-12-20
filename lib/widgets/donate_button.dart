import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/constants/app_constants.dart';
import '../core/localization/app_localizations.dart';

class DonateButton extends StatelessWidget {
  const DonateButton({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    return FilledButton.icon(
      onPressed: () => launchUrl(Uri.parse(AppConstants.donateUrl), mode: LaunchMode.externalApplication),
      icon: const Icon(Icons.coffee_rounded),
      label: Text(l.buyMeCoffee),
      style: FilledButton.styleFrom(backgroundColor: cs.tertiary, foregroundColor: Colors.black87,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14)),
    );
  }
}
