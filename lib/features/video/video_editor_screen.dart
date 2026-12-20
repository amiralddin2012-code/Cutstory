import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:provider/provider.dart';
import '../../main.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/utils/ffmpeg_helper.dart';
import '../../widgets/watermark.dart';
import '../share/social_share_screen.dart';

enum EditorMode { split, trim, merge }

class VideoEditorScreen extends StatefulWidget {
  final EditorMode mode;
  const VideoEditorScreen({super.key, required this.mode});
  @override
  State<VideoEditorScreen> createState() => _VideoEditorScreenState();
}

class _VideoEditorScreenState extends State<VideoEditorScreen> {
  File? _video;
  VideoPlayerController? _controller;
  int _segments = 5;
  int _segmentSeconds = 30;
  String _quality = 'original';
  bool _busy = false;
  final List<String> _outputs = [];
  Duration _videoDuration = Duration.zero;
  Duration _trimStart = Duration.zero;
  Duration _trimEnd = Duration.zero;

  @override
  void dispose() { _controller?.dispose(); super.dispose(); }

  Future<void> _pick() async {
    final res = await FilePicker.platform.pickFiles(type: FileType.video, allowMultiple: false);
    if (res?.files.single.path != null) {
      final f = File(res!.files.single.path!);
      final c = VideoPlayerController.file(f);
      await c.initialize();
      setState(() {
        _video = f; _controller = c; _outputs.clear();
        _videoDuration = c.value.duration;
        _trimStart = Duration.zero; _trimEnd = c.value.duration;
      });
      c.play();
    }
  }

  Future<void> _run() async {
    if (_video == null) return;
    setState(() => _busy = true);
    try {
      List<String> list;
      if (widget.mode == EditorMode.trim) {
        final out = await FfmpegHelper.trim(input: _video!.path, start: _trimStart.inSeconds.toDouble(), end: _trimEnd.inSeconds.toDouble(), quality: _quality);
        list = [out];
      } else {
        list = await FfmpegHelper.split(input: _video!.path, segments: _segments, segmentSeconds: _segmentSeconds, quality: _quality);
      }
      setState(() => _outputs.addAll(list));
      if (mounted) Navigator.push(context, MaterialPageRoute(builder: (_) => SocialShareScreen(files: _outputs)));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).error)));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: Text(widget.mode == EditorMode.trim ? l.trimVideo : l.splitVideo)),
      body: _video == null
          ? Center(child: FilledButton.icon(onPressed: _pick, icon: const Icon(Icons.video_library_rounded, size: 28), label: Text(l.selectVideo, style: const TextStyle(fontSize: 16))))
          : ListView(padding: const EdgeInsets.all(16), children: [
              if (_controller != null) Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)]),
                clipBehavior: Clip.antiAlias, child: AspectRatio(aspectRatio: _controller!.value.aspectRatio, child: VideoPlayer(_controller!))),
              const SizedBox(height: 16),
              if (widget.mode == EditorMode.trim) ...[
                Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
                  Text('${l.splitByDuration}: ${_trimEnd.inSeconds - _trimStart.inSeconds}s'),
                  Row(children: [
                    const Icon(Icons.skip_previous_rounded, size: 18),
                    Expanded(child: Slider(value: _trimStart.inSeconds.toDouble(), min: 0, max: _trimEnd.inSeconds.toDouble(),
                      onChanged: (v) => setState(() { _trimStart = Duration(seconds: v.toInt()); _controller?.seekTo(_trimStart); }))),
                    Text('${_trimStart.inMinutes}:${(_trimStart.inSeconds % 60).toString().padLeft(2, '0')}'),
                  ]),
                  Row(children: [
                    const Icon(Icons.skip_next_rounded, size: 18),
                    Expanded(child: Slider(value: _trimEnd.inSeconds.toDouble(), min: _trimStart.inSeconds.toDouble(), max: _videoDuration.inSeconds.toDouble(),
                      onChanged: (v) => setState(() => _trimEnd = Duration(seconds: v.toInt())))),
                    Text('${_trimEnd.inMinutes}:${(_trimEnd.inSeconds % 60).toString().padLeft(2, '0')}'),
                  ]),
                ]))),
              ],
              if (widget.mode == EditorMode.split) ...[
                const SizedBox(height: 16),
                Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(l.splitByQuantity, style: const TextStyle(fontWeight: FontWeight.bold)), Text('$_segments', style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold, fontSize: 18))]),
                  Slider(value: _segments.toDouble(), min: 2, max: 10, divisions: 8, onChanged: (v) => setState(() => _segments = v.round())),
                  const Divider(),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(l.splitByDuration, style: const TextStyle(fontWeight: FontWeight.bold)), Text('$_segmentSeconds s', style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold))]),
                  Slider(value: _segmentSeconds.toDouble(), min: 5, max: 60, divisions: 11, onChanged: (v) => setState(() => _segmentSeconds = v.round())),
                ]))),
              ],
              const SizedBox(height: 12),
              Card(child: Padding(padding: const EdgeInsets.all(12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l.quality, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Wrap(spacing: 8, runSpacing: 8, children: ['original', '720p', '480p', '360p'].map((q) => ChoiceChip(label: Text(q == 'original' ? l.original : q.toUpperCase()), selected: _quality == q, onSelected: (_) => setState(() => _quality = q))).toList()),
              ]))),
              const SizedBox(height: 20),
              FilledButton.icon(onPressed: _busy ? null : _run,
                icon: _busy ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.play_arrow_rounded),
                label: Text(_busy ? l.processing : l.done), style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16))),
              if (state.watermarkEnabled) ...[const SizedBox(height: 20), const Center(child: Watermark())],
            ]),
    );
  }
}
