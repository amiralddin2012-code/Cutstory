import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../core/localization/app_localizations.dart';

class Watermark extends StatelessWidget {
  const Watermark({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Text(AppConstants.appName, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.primary)),
      const SizedBox(height: 4),
      Text('${AppConstants.copyright} ${l.copyright}', textAlign: TextAlign.center,
        style: TextStyle(fontSize: 11, color: Theme.of(context).disabledColor)),
    ]);
  }
}
