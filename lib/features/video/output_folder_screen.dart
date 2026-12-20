import 'dart:io';

import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/localization/app_localizations.dart';
import '../../core/utils/ffmpeg_helper.dart';

class OutputFolderScreen extends StatefulWidget {
  const OutputFolderScreen({super.key});

  @override
  State<OutputFolderScreen> createState() => _OutputFolderScreenState();
}

class _OutputFolderScreenState extends State<OutputFolderScreen> {
  Directory? _directory;
  List<File> _files = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final directory = await FfmpegHelper.outputDirectory();
      final files = directory
          .listSync()
          .whereType<File>()
          .where((file) => file.path.toLowerCase().endsWith('.mp4'))
          .toList()
        ..sort((a, b) => b.statSync().modified.compareTo(a.statSync().modified));
      if (!mounted) return;
      setState(() {
        _directory = directory;
        _files = files;
        _loading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error.toString();
        _loading = false;
      });
    }
  }

  Future<void> _share(File file) async {
    try {
      await Share.shareXFiles([XFile(file.path)]);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to share file: $error')),
      );
    }
  }

  Future<void> _delete(File file) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppLocalizations.of(context).deleteFile),
        content: Text(file.uri.pathSegments.last),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(AppLocalizations.of(context).cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(AppLocalizations.of(context).delete),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await file.delete();
      await _refresh();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to delete file: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l.outputFolder),
        actions: [
          IconButton(
            onPressed: _loading ? null : _refresh,
            tooltip: l.refresh,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.error_outline, size: 42),
                        const SizedBox(height: 12),
                        Text(_error!, textAlign: TextAlign.center),
                        const SizedBox(height: 12),
                        FilledButton(onPressed: _refresh, child: Text(l.refresh)),
                      ],
                    ),
                  ),
                )
              : _files.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.video_library_outlined, size: 52),
                            const SizedBox(height: 12),
                            Text(l.noOutputFiles),
                            const SizedBox(height: 8),
                            Text(
                              _directory?.path ?? '',
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    )
                  : Column(
                      children: [
                        if (_directory != null)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                            child: SelectableText(
                              _directory!.path,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                        Expanded(
                          child: ListView.builder(
                            padding: const EdgeInsets.all(12),
                            itemCount: _files.length,
                            itemBuilder: (context, index) {
                              final file = _files[index];
                              final stat = file.statSync();
                              final sizeMb = stat.size / (1024 * 1024);
                              return Card(
                                child: ListTile(
                                  leading: const Icon(Icons.video_file_rounded),
                                  title: Text(
                                    file.uri.pathSegments.last,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  subtitle: Text(
                                    '${sizeMb.toStringAsFixed(1)} MB',
                                  ),
                                  trailing: PopupMenuButton<String>(
                                    onSelected: (value) {
                                      if (value == 'share') _share(file);
                                      if (value == 'delete') _delete(file);
                                    },
                                    itemBuilder: (_) => [
                                      PopupMenuItem(
                                        value: 'share',
                                        child: Text(l.share),
                                      ),
                                      PopupMenuItem(
                                        value: 'delete',
                                        child: Text(l.delete),
                                      ),
                                    ],
                                  ),
                                  onTap: () => _share(file),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
    );
  }
}
