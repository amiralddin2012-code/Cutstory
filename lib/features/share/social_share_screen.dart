import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/localization/app_localizations.dart';

class SocialPlatform {
  final String name; final IconData icon; final Color color; final String url;
  const SocialPlatform({required this.name, required this.icon, required this.color, required this.url});
}

class SocialShareScreen extends StatelessWidget {
  final List<String> files;
  const SocialShareScreen({super.key, required this.files});

  static const platforms = <SocialPlatform>[
    SocialPlatform(name: 'WhatsApp', icon: Icons.chat_bubble_rounded, color: Color(0xFF25D366), url: 'https://wa.me/'),
    SocialPlatform(name: 'Instagram', icon: Icons.camera_alt_rounded, color: Color(0xFFE1306C), url: 'https://www.instagram.com/'),
    SocialPlatform(name: 'Facebook', icon: Icons.facebook_rounded, color: Color(0xFF1877F2), url: 'https://www.facebook.com/'),
    SocialPlatform(name: 'TikTok', icon: Icons.music_note_rounded, color: Colors.black, url: 'https://www.tiktok.com/'),
    SocialPlatform(name: 'X / Twitter', icon: Icons.alternate_email_rounded, color: Colors.black, url: 'https://twitter.com/intent/tweet?text=CutStory'),
    SocialPlatform(name: 'Snapchat', icon: Icons.emoji_emotions_rounded, color: Color(0xFFFFFC00), url: 'https://www.snapchat.com/'),
    SocialPlatform(name: 'Telegram', icon: Icons.send_rounded, color: Color(0xFF0088CC), url: 'https://t.me/share/url?url=CutStory'),
    SocialPlatform(name: 'YouTube', icon: Icons.play_circle_fill_rounded, color: Color(0xFFFF0000), url: 'https://www.youtube.com/'),
    SocialPlatform(name: 'Threads', icon: Icons.tag_rounded, color: Colors.black, url: 'https://www.threads.net/'),
    SocialPlatform(name: 'LinkedIn', icon: Icons.work_rounded, color: Color(0xFF0A66C2), url: 'https://www.linkedin.com/sharing/share-offsite/'),
    SocialPlatform(name: 'Messenger', icon: Icons.messenger_rounded, color: Color(0xFF0084FF), url: 'https://www.messenger.com/'),
    SocialPlatform(name: 'Email', icon: Icons.mail_rounded, color: Color(0xFFEA4335), url: 'mailto:'),
    SocialPlatform(name: 'SMS', icon: Icons.sms_rounded, color: Color(0xFF34A853), url: 'sms:'),
  ];

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.shareTo)),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, mainAxisSpacing: 16, crossAxisSpacing: 16),
        itemCount: platforms.length + 1,
        itemBuilder: (_, i) {
          if (i == 0) {
            return _Tile(icon: Icons.ios_share_rounded, color: Theme.of(context).colorScheme.primary, label: l.share,
              onTap: () => Share.shareXFiles(files.map((f) => XFile(f)).toList(), subject: 'CutStory'));
          }
          final p = platforms[i - 1];
          return _Tile(icon: p.icon, color: p.color, label: p.name,
            onTap: () async {
              if (files.isNotEmpty) {
                await Share.shareXFiles([XFile(files.first)], subject: 'CutStory');
              } else {
                await launchUrl(Uri.parse(p.url), mode: LaunchMode.externalApplication);
              }
            });
        },
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  final IconData icon; final Color color; final String label; final VoidCallback onTap;
  const _Tile({required this.icon, required this.color, required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return InkWell(onTap: onTap, borderRadius: BorderRadius.circular(16),
      child: Column(children: [
        Container(width: 56, height: 56, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)),
          child: Icon(icon, color: Colors.white)),
        const SizedBox(height: 6),
        Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11)),
      ]),
    );
  }
}
