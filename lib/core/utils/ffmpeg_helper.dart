import 'dart:io';
import 'package:ffmpeg_kit_flutter/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter/return_code.dart';
import 'package:path_provider/path_provider.dart';
import '../constants/app_constants.dart';

class FfmpegHelper {
  static Future<Directory> _outputDir() async {
    final ext = await getExternalStorageDirectory();
    final dir = Directory('${ext!.path}/${AppConstants.outputFolderName}');
    if (!await dir.exists()) await dir.create(recursive: true);
    return dir;
  }

  static String _scale(String q) {
    switch (q) {
      case '720p': return "-vf scale=-2:720 ";
      case '480p': return "-vf scale=-2:480 ";
      case '360p': return "-vf scale=-2:360 ";
      default: return "";
    }
  }

  static Future<List<String>> split({
    required String input, required int segments,
    required int segmentSeconds, required String quality,
  }) async {
    final dir = await _outputDir();
    final out = '${dir.path}/segment_%03d.mp4';
    final cmd = '-y -i "$input" -c:v libx264 ${_scale(quality)}-c:a aac -f segment -segment_time $segmentSeconds -reset_timestamps 1 "$out"';
    final session = await FFmpegKit.execute(cmd);
    final rc = await session.getReturnCode();
    if (!ReturnCode.isSuccess(rc)) {
      throw Exception('FFmpeg failed');
    }
    return dir.listSync().whereType<File>().map((f) => f.path).toList();
  }

  static Future<String> trim({
    required String input, required double start,
    required double end, required String quality,
  }) async {
    final dir = await _outputDir();
    final out = '${dir.path}/trimmed_${DateTime.now().millisecondsSinceEpoch}.mp4';
    final cmd = '-y -ss $start -i "$input" -to ${end - start} -c:v libx264 ${_scale(quality)}-c:a aac "$out"';
    final session = await FFmpegKit.execute(cmd);
    if (!ReturnCode.isSuccess(await session.getReturnCode())) {
      throw Exception('Trim failed');
    }
    return out;
  }
}
