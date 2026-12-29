import 'dart:typed_data';
import 'package:image_picker/image_picker.dart';

class MediaManager {
  final ImagePicker _picker = ImagePicker();

  Future<Uint8List?> camera() async {
    final XFile? file = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
      maxWidth: 1600,
    );
    if (file == null) return null;
    return file.readAsBytes();
  }

  Future<Uint8List?> gallery() async {
    final XFile? file = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
      maxWidth: 1600,
    );
    if (file == null) return null;
    return file.readAsBytes();
  }
}
