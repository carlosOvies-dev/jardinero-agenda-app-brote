import 'package:brote/models/models.dart';
import 'package:brote/theme/theme.dart';
import 'package:brote/widgets/agenda/agenda_fecha_utils.dart';
import 'package:material_ui/material_ui.dart';

enum AccionPendiente { reprogramar, realizada, cancelar }

// =============================================================================
// BARRA DESPLEGABLE DE PENDIENTES ANTERIORES
// =============================================================================

class PendientesDesplegableBar extends StatefulWidget {
  final List<ModelCitaCalendario> pendientes;
  final void Function(ModelCitaCalendario cita, AccionPendiente accion)
      onAccion;

  const PendientesDesplegableBar({
    super.key,
    required this.pendientes,
    required this.onAccion,
  });

  @override
  State<PendientesDesplegableBar> createState() =>
      _PendientesDesplegableBarState();
}

class _PendientesDesplegableBarState extends State<PendientesDesplegableBar> {
  static const double _alturaMaximaLista = 170;
  bool _expandido = false;

  @override
  Widget build(BuildContext context) {
    if (widget.pendientes.isEmpty) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.fromLTRB(12, 4, 12, 6),
      decoration: BoxDecoration(
        color: AppColors.ambarFondoSuave,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.ambar.withValues(alpha: 0.28)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: () => setState(() => _expandido = !_expandido),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
              child: Row(
                children: [
                  const Icon(
                    AppIcons.avisoPendientes,
                    size: 18,
                    color: AppColors.ambar,
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Pendientes anteriores',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ambarTextoOscuro,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.ambar.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${widget.pendientes.length}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.ambar,
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    _expandido
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    size: 20,
                    color: AppColors.ambar,
                  ),
                ],
              ),
            ),
          ),
          if (_expandido) ...[
            Divider(height: 1, color: AppColors.ambar.withValues(alpha: 0.2)),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: _alturaMaximaLista),
              child: ListView.separated(
                shrinkWrap: true,
                padding: const EdgeInsets.all(8),
                itemCount: widget.pendientes.length,
                separatorBuilder: (_, _) => const SizedBox(height: 6),
                itemBuilder: (context, i) => _PendienteItemCard(
                  cita: widget.pendientes[i],
                  onAccion: (accion) =>
                      widget.onAccion(widget.pendientes[i], accion),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// =============================================================================
// CHIP COMPACTO PARA LA BARRA SUPERIOR
// =============================================================================

class PendientesChipBoton extends StatelessWidget {
  final int cantidad;
  final VoidCallback onTap;

  const PendientesChipBoton({
    super.key,
    required this.cantidad,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (cantidad == 0) return const SizedBox.shrink();

    return Material(
      color: AppColors.ambarChipFondo,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.ambar.withValues(alpha: 0.35)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                AppIcons.avisoPendientes,
                size: 16,
                color: AppColors.ambar,
              ),
              const SizedBox(width: 4),
              Text(
                '$cantidad',
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.bold,
                  color: AppColors.ambar,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// BOTTOM SHEET DE PENDIENTES ANTERIORES
// =============================================================================

Future<void> mostrarSheetPendientes({
  required BuildContext context,
  required List<ModelCitaCalendario> Function() obtenerPendientes,
  required void Function(ModelCitaCalendario cita, AccionPendiente accion)
      onAccion,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (sheetCtx) {
      return StatefulBuilder(
        builder: (ctx, setModalState) {
          final lista = obtenerPendientes();
          return Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      AppIcons.avisoPendientes,
                      color: AppColors.ambar,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Pendientes anteriores (${lista.length})',
                        style: Theme.of(ctx).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Trabajos de días anteriores que siguen sin cerrar.',
                  style: Theme.of(ctx).textTheme.bodySmall?.copyWith(
                        color: AppColors.textoSecundario,
                      ),
                ),
                const SizedBox(height: 12),
                if (lista.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Center(
                      child: Text(
                        'Todo al día. No quedan tareas sin cerrar.',
                        style: TextStyle(color: AppColors.textoSecundario),
                      ),
                    ),
                  )
                else
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.of(ctx).size.height * 0.5,
                    ),
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: lista.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (_, i) {
                        final cita = lista[i];
                        return _PendienteItemCard(
                          cita: cita,
                          onAccion: (accion) {
                            onAccion(cita, accion);
                            setModalState(() {});
                            if (obtenerPendientes().isEmpty && ctx.mounted) {
                              Navigator.pop(ctx);
                            }
                          },
                        );
                      },
                    ),
                  ),
              ],
            ),
          );
        },
      );
    },
  );
}

// =============================================================================
// TARJETA INDIVIDUAL DE CITA PENDIENTE
// =============================================================================

class _PendienteItemCard extends StatelessWidget {
  final ModelCitaCalendario cita;
  final ValueChanged<AccionPendiente> onAccion;

  const _PendienteItemCard({
    required this.cita,
    required this.onAccion,
  });

  @override
  Widget build(BuildContext context) {
    final paleta = TareaPaleta.resolver(cita.color);
    final fecha = AgendaFechaUtils.diaCortoConMes(cita.inicio);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.superficie,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.bordeSuave),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: paleta.fondo,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(cita.icono, style: const TextStyle(fontSize: 17)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cita.clienteNombre,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${cita.tareaNombre} · $fecha',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textoSecundario,
                  ),
                ),
              ],
            ),
          ),
          PopupMenuButton<AccionPendiente>(
            tooltip: 'Resolver tarea',
            icon: const Icon(Icons.more_vert, size: 20),
            onSelected: onAccion,
            itemBuilder: (_) => const [
              PopupMenuItem(
                value: AccionPendiente.reprogramar,
                child: ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(AppIcons.reprogramar, size: 20),
                  title: Text('Reprogramar'),
                ),
              ),
              PopupMenuItem(
                value: AccionPendiente.realizada,
                child: ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.check_circle_outline, size: 20),
                  title: Text('Marcar realizada'),
                ),
              ),
              PopupMenuItem(
                value: AccionPendiente.cancelar,
                child: ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(AppIcons.estadoCancelada, size: 20),
                  title: Text('Cancelar'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}