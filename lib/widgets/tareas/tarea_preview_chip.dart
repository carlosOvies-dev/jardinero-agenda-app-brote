import 'package:material_ui/material_ui.dart';

class TareaPreviewChip extends StatelessWidget {
  final String icono;
  final int color;
  final String nombre;

  const TareaPreviewChip({
    super.key,
    required this.icono,
    required this.color,
    required this.nombre,
  });

  @override
  Widget build(BuildContext context) {
    final colorSeleccionado = Color(color);
    final texto = nombre.trim().isEmpty ? 'Vista previa de tarea' : nombre.trim();

    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: colorSeleccionado.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: colorSeleccionado),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(icono, style: const TextStyle(fontSize: 20)),
            const SizedBox(width: 8),
            Text(
              texto,
              style: TextStyle(
                color: colorSeleccionado,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}