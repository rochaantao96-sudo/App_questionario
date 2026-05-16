import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class MediaService {
  final _picker = ImagePicker();
  final _audio = AudioRecorder();

  Future<File?> capturePhoto() async {
    final x = await _picker.pickImage(source: ImageSource.camera);
    return x == null ? null : File(x.path);
  }

  Future<String> startAudio(String fileName) async {
    final dir = await getApplicationDocumentsDirectory();
    final path = '${dir.path}/$fileName.m4a';
    await _audio.start(const RecordConfig(), path: path);
    return path;
  }

  Future<void> pauseAudio() => _audio.pause();
  Future<String?> stopAudio() => _audio.stop();
}
