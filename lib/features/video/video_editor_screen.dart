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
  List<File> _videos = [];
  VideoPlayerController? _controller;
  int _segments = 5;
  int _segmentSeconds = 30;
  bool _splitByQuantity = true;
  String _quality = 'original';
  bool _busy = false;
  final List<String> _outputs = [];
  Duration _videoDuration = Duration.zero;
  Duration _trimStart = Duration.zero;
  Duration _trimEnd = Duration.zero;

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _pick() async {
    try {
      // FilePicker uses Android's system document picker (Storage Access
      // Framework), so it can grant access to the selected video without
      // requiring broad storage permission.
      final res = await FilePicker.platform.pickFiles(
        // Use the plugin's custom-extension route instead of its dedicated
        // "video" method, which is not implemented by some Android builds.
        type: FileType.custom,
        allowedExtensions: const [
          'mp4', 'm4v', 'mov', 'mkv', 'webm', '3gp', 'avi', 'mpeg', 'mpg',
        ],
        allowMultiple: widget.mode == EditorMode.merge,
        withData: false,
      );
      if (res == null) return;
      final selected = res.files
          .where((f) => f.path != null)
          .map((f) => File(f.path!))
          .toList();
      if (selected.isEmpty) {
        _showPickerMessage('The selected video could not be accessed. Please choose another file.');
        return;
      }
      if (widget.mode == EditorMode.merge && selected.length < 2) {
        _showPickerMessage('Select at least two videos to merge');
        return;
      }

      final controller = VideoPlayerController.file(selected.first);
      try {
        await controller.initialize();
      } catch (error) {
        await controller.dispose();
        _showPickerMessage('Unable to preview the selected video: $error');
        return;
      }
      if (!mounted) {
        await controller.dispose();
        return;
      }
      await _controller?.dispose();
      setState(() {
        _videos = selected;
        _video = selected.first;
        _controller = controller;
        _outputs.clear();
        _videoDuration = controller.value.duration;
        _trimStart = Duration.zero;
        _trimEnd = controller.value.duration;
      });
    } catch (error, stackTrace) {
      debugPrint('CutStory video picker failed: $error');
      debugPrintStack(stackTrace: stackTrace);
      _showPickerMessage('Could not open the video picker. Please try again. Details: $error');
    }
  }

  void _showPickerMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 5)),
    );
  }

  Future<void> _run() async {
    if (_video == null || _busy) return;
    if (widget.mode == EditorMode.merge && _videos.length < 2) {
      await _pick();
      return;
    }
    setState(() => _busy = true);
    try {
      late final List<String> list;
      if (widget.mode == EditorMode.trim) {
        final out = await FfmpegHelper.trim(
          input: _video!.path,
          start: _trimStart.inMilliseconds / 1000,
          end: _trimEnd.inMilliseconds / 1000,
          quality: _quality,
        );
        list = [out];
      } else if (widget.mode == EditorMode.merge) {
        list = [await FfmpegHelper.merge(
          inputs: _videos.map((f) => f.path).toList(),
        )];
      } else {
        list = await FfmpegHelper.split(
          input: _video!.path,
          segments: _segments,
          segmentSeconds: _splitByQuantity ? 0 : _segmentSeconds,
          durationSeconds: _videoDuration.inMilliseconds / 1000,
          quality: _quality,
        );
      }
      if (!mounted) return;
      setState(() => _outputs
        ..clear()
        ..addAll(list));
      await Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => SocialShareScreen(files: list)),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${AppLocalizations.of(context).error}: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = context.watch<AppState>();
    final durationMs = _videoDuration.inMilliseconds.toDouble().clamp(1.0, double.infinity).toDouble();
    final trimStartMax = (_trimEnd.inMilliseconds - 1).toDouble().clamp(1.0, durationMs).toDouble();
    final trimEndMin = (_trimStart.inMilliseconds + 1).toDouble().clamp(0.0, durationMs).toDouble();
    final isMerge = widget.mode == EditorMode.merge;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.mode == EditorMode.trim
            ? l.trimVideo
            : isMerge
                ? l.mergeVideo
                : l.splitVideo),
      ),
      body: _video == null
          ? Center(
              child: FilledButton.icon(
                onPressed: _pick,
                icon: const Icon(Icons.video_library_rounded, size: 28),
                label: Text(isMerge ? 'Select at least two videos' : l.selectVideo,
                    style: const TextStyle(fontSize: 16)),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (_controller != null)
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [
                        BoxShadow(color: Colors.black26, blurRadius: 10),
                      ],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: AspectRatio(
                      aspectRatio: _controller!.value.aspectRatio > 0
                          ? _controller!.value.aspectRatio
                          : 16 / 9,
                      child: VideoPlayer(_controller!),
                    ),
                  ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: _busy ? null : _pick,
                  icon: const Icon(Icons.video_library_outlined),
                  label: Text(isMerge
                      ? 'Selected videos: ${_videos.length} — change selection'
                      : 'Change video'),
                ),
                if (widget.mode == EditorMode.trim) ...[
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Text('${l.splitByDuration}: ${(_trimEnd.inMilliseconds - _trimStart.inMilliseconds) / 1000}s'),
                          Row(
                            children: [
                              const Icon(Icons.skip_previous_rounded, size: 18),
                              Expanded(
                                child: Slider(
                                  value: _trimStart.inMilliseconds.toDouble(),
                                  min: 0,
                                  max: trimStartMax,
                                  onChanged: (v) => setState(() {
                                    _trimStart = Duration(milliseconds: v.round());
                                    _controller?.seekTo(_trimStart);
                                  }),
                                ),
                              ),
                              Text('${_trimStart.inMinutes}:${(_trimStart.inSeconds % 60).toString().padLeft(2, '0')}'),
                            ],
                          ),
                          Row(
                            children: [
                              const Icon(Icons.skip_next_rounded, size: 18),
                              Expanded(
                                child: Slider(
                                  value: _trimEnd.inMilliseconds.toDouble().clamp(trimEndMin, durationMs).toDouble(),
                                  min: trimEndMin,
                                  max: durationMs,
                                  onChanged: (v) => setState(() =>
                                      _trimEnd = Duration(milliseconds: v.round())),
                                ),
                              ),
                              Text('${_trimEnd.inMinutes}:${(_trimEnd.inSeconds % 60).toString().padLeft(2, '0')}'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                if (widget.mode == EditorMode.split) ...[
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: [
                      ChoiceChip(
                        label: Text(l.splitByQuantity),
                        selected: _splitByQuantity,
                        onSelected: (_) => setState(() => _splitByQuantity = true),
                      ),
                      ChoiceChip(
                        label: Text(l.splitByDuration),
                        selected: !_splitByQuantity,
                        onSelected: (_) => setState(() => _splitByQuantity = false),
                      ),
                    ],
                  ),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: _splitByQuantity
                          ? Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(l.splitByQuantity,
                                        style: const TextStyle(fontWeight: FontWeight.bold)),
                                    Text('$_segments'),
                                  ],
                                ),
                                Slider(
                                  value: _segments.toDouble(),
                                  min: 2,
                                  max: 10,
                                  divisions: 8,
                                  onChanged: (v) => setState(() => _segments = v.round()),
                                ),
                                Text('Approx. ${(_videoDuration.inSeconds / _segments).ceil()} seconds per part'),
                              ],
                            )
                          : Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(l.splitByDuration,
                                        style: const TextStyle(fontWeight: FontWeight.bold)),
                                    Text('$_segmentSeconds s'),
                                  ],
                                ),
                                Slider(
                                  value: _segmentSeconds.toDouble(),
                                  min: 5,
                                  max: 60,
                                  divisions: 11,
                                  onChanged: (v) => setState(() => _segmentSeconds = v.round()),
                                ),
                              ],
                            ),
                    ),
                  ),
                ],
                if (!isMerge) ...[
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l.quality, style: const TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: ['original', '720p', '480p', '360p']
                                .map((q) => ChoiceChip(
                                      label: Text(q == 'original' ? l.original : q.toUpperCase()),
                                      selected: _quality == q,
                                      onSelected: (_) => setState(() => _quality = q),
                                    ))
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: _busy ? null : _run,
                  icon: _busy
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.play_arrow_rounded),
                  label: Text(_busy ? l.processing : isMerge ? l.mergeVideo : l.done),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
                if (state.watermarkEnabled) ...[
                  const SizedBox(height: 20),
                  const Center(child: Watermark()),
                ],
              ],
            ),
    );
  }
}
