import 'dart:async';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_constants.dart';
import '../../core/localization/app_localizations.dart';
import '../home/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _scale = Tween<double>(begin: 0.7, end: 1.0).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));
    _controller.forward();
    Timer(const Duration(seconds: AppConstants.splashDurationSeconds), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 500),
          pageBuilder: (_, __, ___) => const HomeScreen(),
        ));
      }
    });
  }

  @override
  void dispose() { _controller.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: LinearGradient(
          begin: Alignment.topLeft, end: Alignment.bottomRight,
          colors: [cs.primary, cs.secondary, cs.tertiary],
        )),
        child: SafeArea(
          child: FadeTransition(opacity: _fade, child: Column(children: [
            const Spacer(),
            ScaleTransition(scale: _scale, child: Container(
              width: 130, height: 130,
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(32),
                boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 20)]),
              child: Icon(Icons.content_cut_rounded, size: 70, color: cs.primary),
            )),
            const SizedBox(height: 24),
            Text(AppConstants.appName, style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1)),
            const SizedBox(height: 8),
            Text('${l.version} ${AppConstants.version}  •  ${l.build} ${AppConstants.buildNumber}',
                style: const TextStyle(color: Colors.white70, fontSize: 14)),
            const Spacer(),
            Container(margin: const EdgeInsets.symmetric(horizontal: 28), padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.18), borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white30)),
              child: Column(children: [
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  const Icon(Icons.favorite_rounded, color: Colors.white, size: 18),
                  const SizedBox(width: 8),
                  Text(l.splashReminder, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ]),
                const SizedBox(height: 8),
                Text(l.splashReminderBody, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 13, height: 1.5)),
                const SizedBox(height: 12),
                TextButton.icon(onPressed: () => launchUrl(Uri.parse(AppConstants.donateUrl), mode: LaunchMode.externalApplication),
                  icon: const Icon(Icons.coffee_rounded), label: Text(l.buyMeCoffee),
                  style: TextButton.styleFrom(backgroundColor: Colors.white, foregroundColor: cs.primary)),
              ]),
            ),
            const SizedBox(height: 20),
            Text('${AppConstants.copyright} ${l.copyright}', style: const TextStyle(color: Colors.white70, fontSize: 12)),
            const SizedBox(height: 24),
          ])),
        ),
      ),
    );
  }
}
