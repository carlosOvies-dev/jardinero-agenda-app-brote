import 'dart:io';

import 'package:brote/models/models.dart';
import 'package:brote/services/ubicacion_service.dart';
import 'package:brote/theme/theme.dart';
import 'package:brote/widgets/agenda/agenda_fecha_utils.dart';
import 'package:material_ui/material_ui.dart';

Future<void> mostrarDetalleCitaSheet({
  required BuildContext context,
  required ModelCitaCalendario cita,
  required ValueChanged<EstadoCitaCalendario> onCambiarEstado,
  required VoidCallback onReprogramar,
  VoidCallback? onEditar,
  VoidCallback? onEliminar,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (ctx) => _CitaDetalleSheet(
      cita: cita,
      onCambiarEstado: (nuevoEstado) {
        Navigator.pop(ctx);
        onCambiarEstado(nuevoEstado);
      },
      onReprogramar: () {
        Navigator.pop(ctx);
        onReprogramar();
      },
      onEditar: onEditar == null
          ? null
          : () {
              Navigator.pop(ctx);
              onEditar();
            },
      onEliminar: onEliminar == null
          ? null
          : () {
              Navigator.pop(ctx);
              onEliminar();
            },
    ),
  );
}

class _CitaDetalleSheet extends StatelessWidget {
  final ModelCitaCalendario cita;
  final ValueChanged<EstadoCitaCalendario> onCambiarEstado;
  final VoidCallback onReprogramar;
  final VoidCallback? onEditar;
  final VoidCallback? onEliminar;

  const _CitaDetalleSheet({
    required this.cita,
    required this.onCambiarEstado,
    required this.onReprogramar,
    this.onEditar,
    this.onEliminar,
  });

  Future<void> _abrirMaps(BuildContext context) async {
    final ok = await UbicacionService().abrirEnGoogleMaps(
      direccion: cita.clienteDireccion,
    );
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo abrir Google Maps.')),
      );
    }
  }

  Future<void> _confirmarEliminar(BuildContext context) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar cita'),
        content: Text(
          '¿Seguro que quieres eliminar la cita de ${cita.clienteNombre}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.estadoPeligro,
            ),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirmar == true) {
      if (onEliminar != null) {
        onEliminar!();
      } else {
        onCambiarEstado(EstadoCitaCalendario.cancelada);
      }
    }
  }

  Widget _buildEstadoChip(Color acento) {
    final (IconData icono, String texto, Color color, Color fondo) =
        switch (cita.estado) {
      EstadoCitaCalendario.pendiente => (
          AppIcons.estadoPendiente,
          cita.esPendienteAnterior
              ? 'Pendiente (día anterior)'
              : 'Pendiente de realizar',
          cita.esPendienteAnterior ? AppColors.ambar : acento,
          cita.esPendienteAnterior
              ? AppColors.ambarChipFondo
              : acento.withValues(alpha: 0.12),
        ),
      EstadoCitaCalendario.terminadaSinCobrar => (
          AppIcons.estadoSinCobrar,
          'Realizada · Sin cobrar',
          AppColors.ambar,
          AppColors.ambarChipFondo,
        ),
      EstadoCitaCalendario.terminadaCobrada => (
          AppIcons.estadoCobrada,
          'Realizada y cobrada',
          AppColors.cobrada,
          AppColors.cobradaFondo,
        ),
      EstadoCitaCalendario.cancelada => (
          AppIcons.estadoCancelada,
          'Cancelada',
          AppColors.cancelada,
          AppColors.canceladaFondo,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: fondo,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icono, size: 15, color: color),
          const SizedBox(width: 6),
          Text(
            texto,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCabeceraFoto(BuildContext context, TareaPaleta paleta) {
    final ruta = cita.fotoCasaPath;
    final tieneFoto =
        ruta != null && ruta.isNotEmpty && File(ruta).existsSync();
    final tieneDireccion = cita.clienteDireccion != null &&
        cita.clienteDireccion!.trim().isNotEmpty;

    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: tieneFoto
              ? Image.file(
                  File(ruta),
                  width: double.infinity,
                  height: 140,
                  fit: BoxFit.cover,
                )
              : Container(
                  width: double.infinity,
                  height: 110,
                  decoration: BoxDecoration(
                    color: paleta.fondo,
                    border: Border.all(
                      color: paleta.acento.withValues(alpha: 0.25),
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(cita.icono, style: const TextStyle(fontSize: 34)),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Text(
                          cita.tareaNombre,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: paleta.textoAcento,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
        ),
        if (tieneDireccion)
          Positioned(
            right: 10,
            bottom: 10,
            child: FilledButton.icon(
              onPressed: () => _abrirMaps(context),
              style: FilledButton.styleFrom(
                visualDensity: VisualDensity.compact,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              icon: const Icon(AppIcons.rutaMaps, size: 18),
              label: const Text('Maps'),
            ),
          ),
      ],
    );
  }

  Future<void> _confirmarCierreTrabajo(BuildContext context) async {
    final resultado = await showDialog<EstadoCitaCalendario>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cerrar trabajo'),
        content: Text('¿El trabajo de ${cita.clienteNombre} ya está cobrado?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          OutlinedButton.icon(
            onPressed: () =>
                Navigator.pop(ctx, EstadoCitaCalendario.terminadaSinCobrar),
            icon: const Icon(
              AppIcons.estadoSinCobrar,
              size: 18,
              color: AppColors.ambarIcono,
            ),
            label: const Text('Sin cobrar'),
          ),
          FilledButton.icon(
            onPressed: () =>
                Navigator.pop(ctx, EstadoCitaCalendario.terminadaCobrada),
            icon: const Icon(AppIcons.estadoCobrada, size: 18),
            label: const Text('Sí, cobrado'),
          ),
        ],
      ),
    );

    if (resultado != null) {
      onCambiarEstado(resultado);
    }
  }

  @override
  Widget build(BuildContext context) {
    final paleta = TareaPaleta.resolver(cita.color);
    final theme = Theme.of(context);
    final tieneHerramientas = cita.llevarRestos || cita.herramientas.isNotEmpty;
    final tieneNotas = cita.notas != null && cita.notas!.trim().isNotEmpty;

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.88,
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Detalle de la cita',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (onEditar != null)
                  TextButton.icon(
                    onPressed: onEditar,
                    icon: const Icon(Icons.edit_outlined, size: 18),
                    label: const Text('Editar'),
                  ),
                IconButton(
                  tooltip: 'Eliminar cita',
                  onPressed: () => _confirmarEliminar(context),
                  icon: const Icon(
                    Icons.delete_outline,
                    size: 20,
                    color: AppColors.estadoPeligro,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _buildCabeceraFoto(context, paleta),
            const SizedBox(height: 14),
            _buildEstadoChip(paleta.acento),
            const SizedBox(height: 10),
            Text(
              cita.clienteNombre,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(
                  AppIcons.calendario,
                  size: 15,
                  color: AppColors.textoSecundario,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    AgendaFechaUtils.rangoHorarioDetalle(
                      cita.inicio,
                      cita.fin,
                      cita.duracionHoras,
                    ),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.textoPrincipal,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            if (cita.clienteDireccion != null &&
                cita.clienteDireccion!.trim().isNotEmpty) ...[
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(
                    AppIcons.ubicacion,
                    size: 16,
                    color: AppColors.textoSecundario,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      cita.clienteDireccion!,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.textoSecundario,
                      ),
                    ),
                  ),
                ],
              ),
            ],
            if (cita.clienteTelefono != null &&
                cita.clienteTelefono!.trim().isNotEmpty) ...[
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(
                    AppIcons.telefono,
                    size: 15,
                    color: AppColors.textoSecundario,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    cita.clienteTelefono!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppColors.textoSecundario,
                    ),
                  ),
                ],
              ),
            ],
            const Divider(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: paleta.fondo,
                borderRadius: BorderRadius.circular(12),
                border: Border(
                  left: BorderSide(color: paleta.acento, width: 4),
                ),
              ),
              child: Row(
                children: [
                  Text(cita.icono, style: const TextStyle(fontSize: 22)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      cita.tareaNombre,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: paleta.textoAcento,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (tieneHerramientas) ...[
              const SizedBox(height: 16),
              Text(
                'Herramientas y carga',
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (cita.llevarRestos)
                    const Chip(
                      avatar: Icon(AppIcons.remolque, size: 17),
                      label: Text('Remolque (restos)'),
                      visualDensity: VisualDensity.compact,
                      backgroundColor: AppColors.ambarChipFondo,
                      side: BorderSide(color: AppColors.ambarBorde),
                    ),
                  ...cita.herramientas.map(
                    (h) => Chip(
                      label: Text(h),
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ],
              ),
            ],
            if (cita.importeEstimado != null) ...[
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.superficieSuave,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Cobro estimado',
                            style: theme.textTheme.labelMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (cita.desgloseCobro != null) ...[
                            const SizedBox(height: 2),
                            Text(
                              cita.desgloseCobro!,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: AppColors.textoSecundario,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    Text(
                      '${AgendaFechaUtils.formatearNumero(cita.importeEstimado!)} €',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: paleta.textoAcento,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            if (tieneNotas) ...[
              const SizedBox(height: 16),
              Text(
                'Notas',
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                cita.notas!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: AppColors.textoPrincipal,
                ),
              ),
            ],
            const SizedBox(height: 20),
            if (cita.estado == EstadoCitaCalendario.pendiente) ...[
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => _confirmarCierreTrabajo(context),
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Marcar como terminada'),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: onReprogramar,
                      icon: const Icon(AppIcons.reprogramar, size: 18),
                      label: const Text('Reprogramar'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _confirmarEliminar(context),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.estadoPeligro,
                      ),
                      icon: const Icon(AppIcons.estadoCancelada, size: 18),
                      label: const Text('Cancelar'),
                    ),
                  ),
                ],
              ),
            ] else if (cita.estado ==
                EstadoCitaCalendario.terminadaSinCobrar) ...[
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () =>
                      onCambiarEstado(EstadoCitaCalendario.terminadaCobrada),
                  icon: const Icon(AppIcons.estadoCobrada),
                  label: const Text('Marcar como cobrada'),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () =>
                      onCambiarEstado(EstadoCitaCalendario.pendiente),
                  child: const Text('Volver a marcar como pendiente'),
                ),
              ),
            ] else ...[
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () =>
                      onCambiarEstado(EstadoCitaCalendario.pendiente),
                  icon: const Icon(Icons.undo, size: 18),
                  label: const Text('Volver a marcar como pendiente'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}