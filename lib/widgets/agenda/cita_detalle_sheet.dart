import 'dart:io';

import 'package:brote/models/cita_calendario.dart';
import 'package:brote/services/ubicacion_service.dart';
import 'package:brote/widgets/tareas/tarea_paleta.dart';
import 'package:material_ui/material_ui.dart';

Future<void> mostrarDetalleCitaSheet({
  required BuildContext context,
  required CitaCalendario cita,
  required ValueChanged<EstadoCitaCalendario> onCambiarEstado,
  required VoidCallback onReprogramar,
  VoidCallback? onEditar,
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
    ),
  );
}

class _CitaDetalleSheet extends StatelessWidget {
  static const _diasSemana = [
    'Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado', 'Domingo',
  ];
  static const _meses = [
    'Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun',
    'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic',
  ];

  final CitaCalendario cita;
  final ValueChanged<EstadoCitaCalendario> onCambiarEstado;
  final VoidCallback onReprogramar;
  final VoidCallback? onEditar;

  const _CitaDetalleSheet({
    required this.cita,
    required this.onCambiarEstado,
    required this.onReprogramar,
    this.onEditar,
  });

  String _hora(DateTime dt) =>
      '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';

  String _fmtNum(double v) =>
      v % 1 == 0 ? v.toStringAsFixed(0) : v.toStringAsFixed(2).replaceAll('.', ',');

  String _textoFechaHorario() {
    final diaSem = _diasSemana[cita.inicio.weekday - 1];
    final mes = _meses[cita.inicio.month - 1];
    final dur = _fmtNum(cita.duracionHoras);
    return '$diaSem ${cita.inicio.day} $mes · ${_hora(cita.inicio)} – ${_hora(cita.fin)} (${dur}h)';
  }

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

  Widget _buildEstadoChip(Color acento) {
    final (IconData icono, String texto, Color color, Color fondo) =
        switch (cita.estado) {
      EstadoCitaCalendario.pendiente => (
          Icons.schedule,
          cita.esPendienteAnterior ? 'Pendiente (día anterior)' : 'Pendiente de realizar',
          cita.esPendienteAnterior ? const Color(0xFFB45309) : acento,
          cita.esPendienteAnterior
              ? const Color(0xFFFFF4DC)
              : acento.withValues(alpha: 0.12),
        ),
      EstadoCitaCalendario.terminadaSinCobrar => (
          Icons.account_balance_wallet_outlined,
          'Realizada · Sin cobrar',
          const Color(0xFFB45309),
          const Color(0xFFFFF4DC),
        ),
      EstadoCitaCalendario.terminadaCobrada => (
          Icons.done_all,
          'Realizada y cobrada',
          const Color(0xFF2E7D32),
          const Color(0xFFE5F3E8),
        ),
      EstadoCitaCalendario.cancelada => (
          Icons.cancel_outlined,
          'Cancelada',
          Colors.grey.shade700,
          Colors.grey.shade200,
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
    final tieneDireccion =
        cita.clienteDireccion != null && cita.clienteDireccion!.trim().isNotEmpty;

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
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              icon: const Icon(Icons.directions, size: 18),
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
              Icons.account_balance_wallet_outlined,
              size: 18,
              color: Color(0xFFD97706),
            ),
            label: const Text('Sin cobrar'),
          ),
          FilledButton.icon(
            onPressed: () =>
                Navigator.pop(ctx, EstadoCitaCalendario.terminadaCobrada),
            icon: const Icon(Icons.done_all, size: 18),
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
            // Barra superior: título + Editar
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
              ],
            ),
            const SizedBox(height: 8),

            // Banner de foto de casa / tarea + botón Maps
            _buildCabeceraFoto(context, paleta),
            const SizedBox(height: 14),

            // Estado actual
            _buildEstadoChip(paleta.acento),
            const SizedBox(height: 10),

            // Cliente y horario
            Text(
              cita.clienteNombre,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.calendar_today_outlined,
                    size: 15, color: Colors.grey.shade700),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    _textoFechaHorario(),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.grey.shade800,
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
                  Icon(Icons.place_outlined,
                      size: 16, color: Colors.grey.shade700),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      cita.clienteDireccion!,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.grey.shade700,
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
                  Icon(Icons.phone_outlined,
                      size: 15, color: Colors.grey.shade700),
                  const SizedBox(width: 6),
                  Text(
                    cita.clienteTelefono!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
            ],

            const Divider(height: 24),

            // Tarea principal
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

            // Herramientas y carga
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
                    Chip(
                      avatar: const Icon(Icons.local_shipping_outlined, size: 17),
                      label: const Text('Remolque (restos)'),
                      visualDensity: VisualDensity.compact,
                      backgroundColor: const Color(0xFFFFF4DC),
                      side: const BorderSide(color: Color(0xFFE5B567)),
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

            // Cobro estimado (solo visible en el detalle, no en el calendario)
            if (cita.importeEstimado != null) ...[
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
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
                                color: Colors.grey.shade700,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    Text(
                      '${_fmtNum(cita.importeEstimado!)} €',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: paleta.textoAcento,
                      ),
                    ),
                  ],
                ),
              ),
            ],

            // Notas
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
                  color: Colors.grey.shade800,
                ),
              ),
            ],

            const SizedBox(height: 20),

            // Acciones principales según estado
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
                      icon: const Icon(Icons.calendar_month_outlined, size: 18),
                      label: const Text('Reprogramar'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () =>
                          onCambiarEstado(EstadoCitaCalendario.cancelada),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red.shade700,
                      ),
                      icon: const Icon(Icons.cancel_outlined, size: 18),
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
                  icon: const Icon(Icons.done_all),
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