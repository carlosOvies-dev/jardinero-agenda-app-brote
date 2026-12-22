import 'package:brote/widgets/tareas/tarea_paleta.dart';
import 'package:material_ui/material_ui.dart';

class TareaIdentidadSection extends StatelessWidget {
  static const iconos = ['🌿', '✂️', '🌳', '🚜', '💧', '🪓', '⚙️', '🧹', '🌱'];
  static const colores = TareaPaleta.codigos;

  final TextEditingController nombreCtrl;
  final ValueChanged<String> onNombreChanged;
  final String iconoSeleccionado;
  final ValueChanged<String> onIconoChanged;
  final int colorSeleccionado;
  final ValueChanged<int> onColorChanged;

  const TareaIdentidadSection({
    super.key,
    required this.nombreCtrl,
    required this.onNombreChanged,
    required this.iconoSeleccionado,
    required this.onIconoChanged,
    required this.colorSeleccionado,
    required this.onColorChanged,
  });

  @override
  Widget build(BuildContext context) {
    final codigoActivo = TareaPaleta.resolver(colorSeleccionado).codigo;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('1. IDENTIDAD', style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        TextFormField(
          controller: nombreCtrl,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(
            labelText: 'Nombre *',
            hintText: 'Ej. Cortar césped y bordes',
            border: OutlineInputBorder(),
          ),
          validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'Introduce un nombre' : null,
          onChanged: onNombreChanged,
        ),
        const SizedBox(height: 12),
        const Text('Icono'),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: iconos.map((ic) {
            return ChoiceChip(
              label: Text(ic, style: const TextStyle(fontSize: 18)),
              selected: ic == iconoSeleccionado,
              onSelected: (_) => onIconoChanged(ic),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
        const Text('Color'),
        const SizedBox(height: 8),
        Wrap(
          spacing: 12,
          runSpacing: 10,
          children: TareaPaleta.opciones.map((paleta) {
            final activo = paleta.codigo == codigoActivo;
            final checkColor = paleta.acento.computeLuminance() > 0.40
                ? const Color(0xFF2B2B2B)
                : Colors.white;

            return Tooltip(
              message: paleta.nombre,
              child: GestureDetector(
                onTap: () => onColorChanged(paleta.codigo),
                child: Container(
                  width: 34,
                  height: 34,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: paleta.acento,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: paleta.textoAcento
                          .withValues(alpha: activo ? 0.65 : 0.25),
                      width: activo ? 2 : 1,
                    ),
                  ),
                  child: activo
                      ? Icon(Icons.check, color: checkColor, size: 18)
                      : null,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}