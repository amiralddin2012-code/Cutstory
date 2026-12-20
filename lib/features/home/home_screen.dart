import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_constants.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/utils/ffmpeg_helper.dart';
import '../../widgets/donate_button.dart';
import '../settings/settings_screen.dart';
import '../video/video_editor_screen.dart';
import '../video/output_folder_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _openOutputFolder(BuildContext context) async {
    try {
      await FfmpegHelper.outputDirectory();
      if (!context.mounted) return;
      await Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const OutputFolderScreen()),
      );
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to access output folder: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.content_cut_rounded, color: cs.primary),
          const SizedBox(width: 8),
          Text(AppConstants.appName),
        ]),
        actions: [
          IconButton(
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const SettingsScreen())),
            icon: const Icon(Icons.settings_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [cs.primary, cs.secondary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.tagline, style: const TextStyle(
                        color: Colors.white, fontSize: 22,
                        fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Text(AppConstants.appName,
                        style: const TextStyle(color: Colors.white70)),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _FeatureTile(icon: Icons.call_split_rounded, title: l.splitVideo,
                  color: cs.primary, onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) =>
                          const VideoEditorScreen(mode: EditorMode.split)))),
              const SizedBox(height: 14),
              _FeatureTile(icon: Icons.content_cut_rounded, title: l.trimVideo,
                  color: cs.secondary, onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) =>
                          const VideoEditorScreen(mode: EditorMode.trim)))),
              const SizedBox(height: 14),
              _FeatureTile(icon: Icons.merge_type_rounded, title: l.mergeVideo,
                  color: cs.tertiary, onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) =>
                          const VideoEditorScreen(mode: EditorMode.merge)))),
              const SizedBox(height: 24),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.folder_open_rounded),
                  title: Text(l.outputFolder),
                  subtitle: Text(l.openFolder),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _openOutputFolder(context),
                ),
              ),
              const SizedBox(height: 24),
              const DonateButton(),
              const SizedBox(height: 12),
              Center(child: Text('${AppConstants.copyright} ${l.copyright}',
                  style: TextStyle(fontSize: 11,
                      color: Theme.of(context).disabledColor))),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final VoidCallback onTap;
  const _FeatureTile({required this.icon, required this.title,
      required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.25),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: Colors.white, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(child: Text(title, style: const TextStyle(
                color: Colors.white, fontSize: 18,
                fontWeight: FontWeight.w600))),
            const Icon(Icons.arrow_forward_rounded, color: Colors.white),
          ]),
        ),
      ),
    );
  }
}
