import 'package:brote/models/models.dart';
import 'package:brote/theme/theme.dart';
import 'package:brote/widgets/agenda/agenda_fecha_utils.dart';
import 'package:material_ui/material_ui.dart';

class ModoColocarBanner extends StatelessWidget {
  final ModelCitaCalendario cita;
  final bool enVistaMes;
  final VoidCallback onCancelar;

  const ModoColocarBanner({
    super.key,
    required this.cita,
    required this.enVistaMes,
    required this.onCancelar,
  });

  @override
  Widget build(BuildContext context) {
    final duracion = AgendaFechaUtils.formatearHoras(cita.duracionHoras);
    final instruccion = enVistaMes
        ? 'Toca un día del mes para elegir la hora'
        : 'Toca cualquier hora libre para soltarla aquí';

    return Container(
      margin: const EdgeInsets.fromLTRB(12, 4, 12, 6),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.ambarChipFondo,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.ambar.withValues(alpha: 0.45)),
      ),
      child: Row(
        children: [
          Text(cita.icono, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Moviendo: ${cita.nombreCorto} ($duracion)',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ambarTextoOscuro,
                  ),
                ),
                Text(
                  instruccion,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: AppColors.ambar,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: onCancelar,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.ambar,
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: 8),
            ),
            child: const Text('Cancelar'),
          ),
        ],
      ),
    );
  }
}