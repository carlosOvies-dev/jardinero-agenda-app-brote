import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';

class ClienteFotoSection extends StatelessWidget {
  final String? fotoPath;
  final bool cargando;
  final ValueChanged<ImageSource> onSeleccionarOrigen;
  final VoidCallback onQuitarFoto;

  const ClienteFotoSection({
    super.key,
    required this.fotoPath,
    required this.cargando,
    required this.onSeleccionarOrigen,
    required this.onQuitarFoto,
  });

  bool get _tieneFotoValida {
    final path = fotoPath;
    return path != null && path.isNotEmpty && File(path).existsSync();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tieneFoto = _tieneFotoValida;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('1. FOTO DE LA CASA', style: theme.textTheme.labelLarge),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Container(
            height: 175,
            width: double.infinity,
            color: Colors.grey.shade100,
            child: cargando
                ? const Center(child: CircularProgressIndicator())
                : tieneFoto
                    ? Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.file(
                            File(fotoPath!),
                            fit: BoxFit.cover,
                          ),
                          Positioned(
                            top: 8,
                            right: 8,
                            child: IconButton.filled(
                              style: IconButton.styleFrom(
                                backgroundColor: Colors.black54,
                                foregroundColor: Colors.white,
                              ),
                              tooltip: 'Quitar foto',
                              onPressed: onQuitarFoto,
                              icon: const Icon(Icons.delete_outline),
                            ),
                          ),
                        ],
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.home_outlined,
                            size: 44,
                            color: Colors.grey.shade500,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Sin foto de la fachada o entrada',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: cargando
                    ? null
                    : () => onSeleccionarOrigen(ImageSource.camera),
                icon: const Icon(Icons.photo_camera_outlined),
                label: const Text('Cámara'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: cargando
                    ? null
                    : () => onSeleccionarOrigen(ImageSource.gallery),
                icon: const Icon(Icons.photo_library_outlined),
                label: const Text('Galería'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}