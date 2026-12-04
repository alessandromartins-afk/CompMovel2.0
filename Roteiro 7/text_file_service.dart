import 'dart:convert';
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
class TextFileService {
  Future<String?> abrir() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.custom, allowedExtensions: ['txt'], withData: true);
    if (result == null) return null;
    final bytes = result.files.single.bytes;
    if (bytes == null) throw StateError('Não foi possível ler o arquivo.');
    return utf8.decode(bytes);
  }
  Future<String?> salvar(String texto) => FilePicker.platform.saveFile(
    dialogTitle: 'Salvar texto', fileName: 'texto.txt',
    type: FileType.custom, allowedExtensions: ['txt'],
    bytes: Uint8List.fromList(utf8.encode(texto)),
  );
}
