import 'package:brote/models/models.dart';
import 'package:brote/theme/theme.dart';
import 'package:brote/widgets/agenda/agenda_fecha_utils.dart';
import 'package:material_ui/material_ui.dart';

/// Abre el panel de reprogramación de una cita.
/// - [onMoverAFecha]: se llama al elegir un atajo o una fecha/hora manual.
/// - [onActivarModoColocar]: activa la barra superior para soltarla en el calendario.
Future<void> mostrarReprogramarCitaSheet({
  required BuildContext context,
  required ModelCitaCalendario cita,
  required ValueChanged<DateTime> onMoverAFecha,
  required VoidCallback onActivarModoColocar,
}) {
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    showDragHandle: true,
    builder: (ctx) => _CitaReprogramarSheet(
      cita: cita,
      onMoverAFecha: (nuevaFecha) {
        Navigator.pop(ctx);
        onMoverAFecha(nuevaFecha);
      },
      onActivarModoColocar: () {
        Navigator.pop(ctx);
        onActivarModoColocar();
      },
    ),
  );
}

class _CitaReprogramarSheet extends StatelessWidget {
  final ModelCitaCalendario cita;
  final ValueChanged<DateTime> onMoverAFecha;
  final VoidCallback onActivarModoColocar;

  const _CitaReprogramarSheet({
    required this.cita,
    required this.onMoverAFecha,
    required this.onActivarModoColocar,
  });

  DateTime _mismaHoraEnDia(DateTime diaObjetivo) {
    return DateTime(
      diaObjetivo.year,
      diaObjetivo.month,
      diaObjetivo.day,
      cita.inicio.hour,
      cita.inicio.minute,
    );
  }

  Future<void> _elegirManual(BuildContext context) async {
    final fechaBase = cita.inicio.isBefore(DateTime.now())
        ? DateTime.now()
        : cita.inicio;

    final dia = await showDatePicker(
      context: context,
      initialDate: fechaBase,
      firstDate: DateTime(2024),
      lastDate: DateTime(2035),
    );
    if (dia == null || !context.mounted) return;

    final hora = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(cita.inicio),
    );
    if (hora == null) return;

    onMoverAFecha(
      DateTime(dia.year, dia.month, dia.day, hora.hour, hora.minute),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hoy = DateTime.now();
    final manana = _mismaHoraEnDia(hoy.add(const Duration(days: 1)));
    final masUnaSemana = _mismaHoraEnDia(cita.inicio.add(const Duration(days: 7)));
    final masQuinceDias = _mismaHoraEnDia(cita.inicio.add(const Duration(days: 15)));

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(cita.icono, style: const TextStyle(fontSize: 22)),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Reprogramar cita',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${cita.clienteNombre} · ${AgendaFechaUtils.formatearHoras(cita.duracionHoras)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.textoSecundario,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'ATAJOS RÁPIDOS',
            style: theme.textTheme.labelMedium?.copyWith(
              color: AppColors.textoSecundario,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _AtajoBoton(
                  titulo: 'Mañana',
                  subtitulo: AgendaFechaUtils.diaCortoConMes(manana),
                  onTap: () => onMoverAFecha(manana),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _AtajoBoton(
                  titulo: '+1 semana',
                  subtitulo: AgendaFechaUtils.diaCortoConMes(masUnaSemana),
                  onTap: () => onMoverAFecha(masUnaSemana),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _AtajoBoton(
                  titulo: '+15 días',
                  subtitulo: AgendaFechaUtils.diaCortoConMes(masQuinceDias),
                  onTap: () => onMoverAFecha(masQuinceDias),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: onActivarModoColocar,
              icon: const Icon(AppIcons.reprogramar),
              label: const Text('Elegir hueco en el calendario'),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _elegirManual(context),
              icon: const Icon(AppIcons.calendario, size: 18),
              label: const Text('Elegir fecha y hora manual'),
            ),
          ),
        ],
      ),
    );
  }
}

class _AtajoBoton extends StatelessWidget {
  final String titulo;
  final String subtitulo;
  final VoidCallback onTap;

  const _AtajoBoton({
    required this.titulo,
    required this.subtitulo,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Column(
        children: [
          Text(
            titulo,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 2),
          Text(
            subtitulo,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textoSecundario,
            ),
          ),
        ],
      ),
    );
  }
}