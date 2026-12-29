import 'package:record/record.dart';

class AudioRecorderManager {
  final AudioRecorder _recorder = AudioRecorder();
  bool _recording = false;
  bool get recording => _recording;

  Future<bool> start() async {
    final bool allowed = await _recorder.hasPermission();
    if (!allowed) return false;
    await _recorder.start(
      const RecordConfig(encoder: AudioEncoder.aacLc),
      path: 'karlink_voice_${DateTime.now().millisecondsSinceEpoch}.m4a',
    );
    _recording = true;
    return true;
  }

  Future<String?> stop() async {
    final String? path = await _recorder.stop();
    _recording = false;
    return path;
  }

  Future<void> dispose() => _recorder.dispose();
}
