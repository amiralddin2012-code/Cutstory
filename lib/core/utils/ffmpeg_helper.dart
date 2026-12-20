import 'dart:io';
import 'package:ffmpeg_kit_flutter/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter/return_code.dart';
import 'package:path_provider/path_provider.dart';
import '../constants/app_constants.dart';

class FfmpegHelper {
  static Future<Directory> _outputDir() async {
    final ext = await getExternalStorageDirectory();
    if (ext == null) {
      throw Exception('External storage is unavailable');
    }
    final dir = Directory('${ext.path}/${AppConstants.outputFolderName}');
    if (!await dir.exists()) await dir.create(recursive: true);
    return dir;
  }

  static String _scale(String q) {
    switch (q) {
      case '720p': return '-vf scale=-2:720 ';
      case '480p': return '-vf scale=-2:480 ';
      case '360p': return '-vf scale=-2:360 ';
      default: return '';
    }
  }

  static Future<List<String>> split({
    required String input,
    required int segments,
    required int segmentSeconds,
    required double durationSeconds,
    required String quality,
  }) async {
    if (segments < 2 || segmentSeconds < 1 || durationSeconds <= 0) {
      throw ArgumentError('Invalid split settings');
    }
    final dir = await _outputDir();
    final prefix = 'segment_${DateTime.now().millisecondsSinceEpoch}_';
    final out = '${dir.path}/$prefix%03d.mp4';
    final splitDuration = segmentSeconds > 0
        ? segmentSeconds.toDouble()
        : (durationSeconds / segments);
    final safeDuration = splitDuration.clamp(1.0, durationSeconds);
    final cmd = '-y -i "$input" -c:v libx264 ${_scale(quality)}'
        '-c:a aac -force_key_frames "expr:gte(t,n_forced*$safeDuration)" '
        '-f segment -segment_time $safeDuration -reset_timestamps 1 "$out"';
    final session = await FFmpegKit.execute(cmd);
    final rc = await session.getReturnCode();
    if (!ReturnCode.isSuccess(rc)) {
      throw Exception('FFmpeg split failed: ${await session.getFailStackTrace()}');
    }
    final files = dir
        .listSync()
        .whereType<File>()
        .where((f) => f.uri.pathSegments.last.startsWith(prefix))
        .map((f) => f.path)
        .toList()
      ..sort();
    if (files.isEmpty) throw Exception('FFmpeg produced no segments');
    return files;
  }

  static Future<String> trim({
    required String input,
    required double start,
    required double end,
    required String quality,
  }) async {
    if (start < 0 || end <= start) {
      throw ArgumentError('Invalid trim range');
    }
    final dir = await _outputDir();
    final out = '${dir.path}/trimmed_${DateTime.now().millisecondsSinceEpoch}.mp4';
    final duration = end - start;
    final cmd = '-y -ss $start -i "$input" -t $duration '
        '-c:v libx264 ${_scale(quality)}-c:a aac "$out"';
    final session = await FFmpegKit.execute(cmd);
    if (!ReturnCode.isSuccess(await session.getReturnCode())) {
      throw Exception('FFmpeg trim failed: ${await session.getFailStackTrace()}');
    }
    return out;
  }

  static Future<String> merge({
    required List<String> inputs,
  }) async {
    if (inputs.length < 2) {
      throw ArgumentError('Select at least two videos');
    }
    final dir = await _outputDir();
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final listFile = File('${dir.path}/merge_list_$stamp.txt');
    final output = '${dir.path}/merged_$stamp.mp4';
    String quote(String path) =>
        path.replaceAll("'", "'\\''");
    await listFile.writeAsString(
      inputs.map((path) => "file '${quote(path)}'").join('\n'),
    );
    try {
      var session = await FFmpegKit.execute(
        '-y -f concat -safe 0 -i "${listFile.path}" -c copy "$output"',
      );
      if (!ReturnCode.isSuccess(await session.getReturnCode())) {
        session = await FFmpegKit.execute(
          '-y -f concat -safe 0 -i "${listFile.path}" '
          '-c:v libx264 -c:a aac "$output"',
        );
      }
      if (!ReturnCode.isSuccess(await session.getReturnCode())) {
        throw Exception('FFmpeg merge failed: ${await session.getFailStackTrace()}');
      }
      return output;
    } finally {
      if (await listFile.exists()) await listFile.delete();
    }
  }
}
