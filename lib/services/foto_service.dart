import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class FotoService {
  final ImagePicker _picker = ImagePicker();

  Future<String?> seleccionarFoto(ImageSource origen) async {
    final XFile? archivo = await _picker.pickImage(
      source: origen,
      maxWidth: 1080,
      maxHeight: 1080,
      imageQuality: 75,
    );

    if (archivo == null) return null;

    final dirApp = await getApplicationDocumentsDirectory();
    final carpetaFotos = Directory(p.join(dirApp.path, 'fotos_clientes'));

    if (!await carpetaFotos.exists()) {
      await carpetaFotos.create(recursive: true);
    }

    final extension = p.extension(archivo.path).isNotEmpty
        ? p.extension(archivo.path)
        : '.jpg';
    final nombreArchivo =
        'casa_${DateTime.now().millisecondsSinceEpoch}$extension';
    final rutaDestino = p.join(carpetaFotos.path, nombreArchivo);

    await File(archivo.path).copy(rutaDestino);
    return rutaDestino;
  }

  Future<void> eliminarFotoLocal(String? ruta) async {
    if (ruta == null || ruta.isEmpty) return;
    final archivo = File(ruta);
    if (await archivo.exists()) {
      await archivo.delete();
    }
  }
}