import 'dart:io';
import 'package:image_picker/image_picker.dart';
class CameraService {
  final ImagePicker _picker = ImagePicker();
  Future<File?> tirarFoto() async {
    final image = await _picker.pickImage(source: ImageSource.camera);
    return image == null ? null : File(image.path);
  }
}
