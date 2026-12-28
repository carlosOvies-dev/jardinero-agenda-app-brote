import 'dart:io';

import 'package:brote/models/models.dart';
import 'package:brote/services/ubicacion_service.dart';
import 'package:brote/theme/theme.dart';
import 'package:brote/widgets/agenda/agenda_fecha_utils.dart';
import 'package:brote/widgets/agenda/cita_estado_icono.dart';
import 'package:material_ui/material_ui.dart';

class CalendarioDiaView extends StatelessWidget {
  static const int horaInicioDefault = 8;
  static const int horaFinDefault = 20;
  static const double altoHora = 100.0;
  static const double anchoColumnaHoras = 50.0;

  final DateTime dia;
  final List<ModelCitaCalendario> citas;
  final ValueChanged<ModelCitaCalendario>? onCitaTap;
  final ValueChanged<DateTime>? onHuecoTap;

  const CalendarioDiaView({
    super.key,
    required this.dia,
    required this.citas,
    this.onCitaTap,
    this.onHuecoTap,
  });

  (int, int) _calcularRangoHoras(List<ModelCitaCalendario> citasDia) {
    int inicio = horaInicioDefault;
    int fin = horaFinDefault;

    for (final cita in citasDia) {
      if (cita.inicio.hour < inicio) {
        inicio = cita.inicio.hour;
      }
      final horaSalida =
          cita.fin.minute > 0 ? cita.fin.hour + 1 : cita.fin.hour;
      if (horaSalida > fin) {
        fin = horaSalida;
      }
    }

    inicio = inicio.clamp(0, 23);
    fin = fin.clamp(inicio + 1, 24);
    return (inicio, fin);
  }

  @override
  Widget build(BuildContext context) {
    final citasDia = AgendaFechaUtils.citasDelDia(citas, dia);
    final (horaInicio, horaFin) = _calcularRangoHoras(citasDia);

    return Column(
      children: [
        _ResumenDiaBar(dia: dia, citasDia: citasDia),
        Expanded(
          child: _LineaHorariaDia(
            dia: dia,
            citasDia: citasDia,
            horaInicio: horaInicio,
            horaFin: horaFin,
            altoHora: altoHora,
            anchoColumnaHoras: anchoColumnaHoras,
            onCitaTap: onCitaTap,
            onHuecoTap: onHuecoTap,
          ),
        ),
      ],
    );
  }
}

// =============================================================================
// RESUMEN DEL DÍA
// =============================================================================

class _ResumenDiaBar extends StatelessWidget {
  final DateTime dia;
  final List<ModelCitaCalendario> citasDia;

  const _ResumenDiaBar({
    required this.dia,
    required this.citasDia,
  });

  @override
  Widget build(BuildContext context) {
    final totalHoras = AgendaFechaUtils.horasTotales(citasDia);
    final totalCasas = citasDia.length;
    final textoResumen = totalCasas == 0
        ? 'Día libre'
        : '${AgendaFechaUtils.formatearHoras(totalHoras)} · $totalCasas${totalCasas == 1 ? 'casa' : 'casas'}';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: const Border(
          bottom: BorderSide(color: AppColors.bordeSuave),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              AgendaFechaUtils.esMismoDia(dia, DateTime.now())
                  ? 'Hoy'
                  : AgendaFechaUtils.nombreDiaLargo(dia),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
          Text(
            textoResumen,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// LÍNEA HORARIA VERTICAL
// =============================================================================

class _LineaHorariaDia extends StatelessWidget {
  final DateTime dia;
  final List<ModelCitaCalendario> citasDia;
  final int horaInicio;
  final int horaFin;
  final double altoHora;
  final double anchoColumnaHoras;
  final ValueChanged<ModelCitaCalendario>? onCitaTap;
  final ValueChanged<DateTime>? onHuecoTap;

  const _LineaHorariaDia({
    required this.dia,
    required this.citasDia,
    required this.horaInicio,
    required this.horaFin,
    required this.altoHora,
    required this.anchoColumnaHoras,
    this.onCitaTap,
    this.onHuecoTap,
  });

  @override
  Widget build(BuildContext context) {
    final totalHoras = horaFin - horaInicio;
    final altoTotal = totalHoras * altoHora;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(4, 12, 12, 24),
      child: SizedBox(
        height: altoTotal,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ColumnaHorasDia(
              horaInicio: horaInicio,
              totalHoras: totalHoras,
              altoHora: altoHora,
              ancho: anchoColumnaHoras,
            ),
            Expanded(
              child: Stack(
                children: [
                  _LineasHorariasDia(
                    dia: dia,
                    horaInicio: horaInicio,
                    totalHoras: totalHoras,
                    altoHora: altoHora,
                    onHuecoTap: onHuecoTap,
                  ),
                  ...citasDia.map((cita) {
                    return _BloqueCitaDia(
                      cita: cita,
                      horaInicio: horaInicio,
                      altoHora: altoHora,
                      onTap: onCitaTap == null ? null : () => onCitaTap!(cita),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ColumnaHorasDia extends StatelessWidget {
  final int horaInicio;
  final int totalHoras;
  final double altoHora;
  final double ancho;

  const _ColumnaHorasDia({
    required this.horaInicio,
    required this.totalHoras,
    required this.altoHora,
    required this.ancho,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: ancho,
      child: Stack(
        children: List.generate(totalHoras, (i) {
          final hora = horaInicio + i;
          return Positioned(
            top: i * altoHora - 7,
            left: 0,
            right: 8,
            child: Text(
              '${hora.toString().padLeft(2, '0')}:00',
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 11,
                color: AppColors.textoTerciario,
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _LineasHorariasDia extends StatelessWidget {
  final DateTime dia;
  final int horaInicio;
  final int totalHoras;
  final double altoHora;
  final ValueChanged<DateTime>? onHuecoTap;

  const _LineasHorariasDia({
    required this.dia,
    required this.horaInicio,
    required this.totalHoras,
    required this.altoHora,
    this.onHuecoTap,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: List.generate(totalHoras, (i) {
        final fechaHora = DateTime(dia.year, dia.month, dia.day, horaInicio + i);
        return Positioned(
          top: i * altoHora,
          left: 0,
          right: 0,
          height: altoHora,
          child: InkWell(
            onTap: onHuecoTap == null ? null : () => onHuecoTap!(fechaHora),
            child: Container(
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: AppColors.bordeSuave, width: 1),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}

// =============================================================================
// TARJETA DE CITA EN VISTA DÍA
// =============================================================================

class _BloqueCitaDia extends StatelessWidget {
  final ModelCitaCalendario cita;
  final int horaInicio;
  final double altoHora;
  final VoidCallback? onTap;

  const _BloqueCitaDia({
    required this.cita,
    required this.horaInicio,
    required this.altoHora,
    this.onTap,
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

  @override
  Widget build(BuildContext context) {
    final inicioMin =
        (cita.inicio.hour - horaInicio) * 60 + cita.inicio.minute;
    final duracionMin = cita.fin.difference(cita.inicio).inMinutes;

    final top = (inicioMin / 60.0) * altoHora;
    final height = ((duracionMin / 60.0) * altoHora).clamp(74.0, 1200.0);

    final paleta = TareaPaleta.resolver(cita.color);
    final esCobrada = cita.estado == EstadoCitaCalendario.terminadaCobrada;
    final tieneDireccion = cita.clienteDireccion != null &&
        cita.clienteDireccion!.trim().isNotEmpty;

    return Positioned(
      top: top + 2,
      left: 4,
      right: 0,
      height: height - 4,
      child: Material(
        color: paleta.fondo,
        borderRadius: BorderRadius.circular(12),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(color: paleta.acento, width: 4.5),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Opacity(
              opacity: esCobrada ? 0.6 : 1.0,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _MiniaturaCasaDia(
                    fotoPath: cita.fotoCasaPath,
                    icono: cita.icono,
                    acento: paleta.acento,
                    compacta: height < 96,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _InfoCitaDia(
                      cita: cita,
                      acento: paleta.acento,
                      altoDisponible: height - 16,
                    ),
                  ),
                  if (tieneDireccion) ...[
                    const SizedBox(width: 6),
                    IconButton.filledTonal(
                      onPressed: () => _abrirMaps(context),
                      visualDensity: VisualDensity.compact,
                      tooltip: 'Cómo llegar en Google Maps',
                      icon: const Icon(AppIcons.rutaMaps, size: 18),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MiniaturaCasaDia extends StatelessWidget {
  final String? fotoPath;
  final String icono;
  final Color acento;
  final bool compacta;

  const _MiniaturaCasaDia({
    required this.fotoPath,
    required this.icono,
    required this.acento,
    required this.compacta,
  });

  @override
  Widget build(BuildContext context) {
    final lado = compacta ? 40.0 : 48.0;
    final tieneFoto =
        fotoPath != null && fotoPath!.isNotEmpty && File(fotoPath!).existsSync();

    if (tieneFoto) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.file(
          File(fotoPath!),
          width: lado,
          height: lado,
          fit: BoxFit.cover,
        ),
      );
    }

    return Container(
      width: lado,
      height: lado,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.superficie.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: acento.withValues(alpha: 0.25)),
      ),
      child: Text(
        icono,
        style: TextStyle(fontSize: compacta ? 20 : 24),
      ),
    );
  }
}

class _InfoCitaDia extends StatelessWidget {
  final ModelCitaCalendario cita;
  final Color acento;
  final double altoDisponible;

  const _InfoCitaDia({
    required this.cita,
    required this.acento,
    required this.altoDisponible,
  });

  @override
  Widget build(BuildContext context) {
    final horario =
        '${AgendaFechaUtils.hora(cita.inicio)} –${AgendaFechaUtils.hora(cita.fin)}';
    final mostrarExtras = altoDisponible >= 74;
    final mostrarHerramientas =
        altoDisponible >= 104 && cita.herramientas.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                cita.clienteNombre,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textoPrincipal,
                ),
              ),
            ),
            const SizedBox(width: 6),
            CitaEstadoIcono(estado: cita.estado, acento: acento),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          '${cita.tareaNombre} ·$horario',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w500,
            color: AppColors.textoSecundario,
          ),
        ),
        if (mostrarExtras && cita.llevarRestos) ...[
          const SizedBox(height: 5),
          Row(
            children: [
              Icon(AppIcons.remolque, size: 14, color: acento),
              const SizedBox(width: 4),
              Text(
                'Remolque (restos)',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: acento,
                ),
              ),
            ],
          ),
        ],
        if (mostrarHerramientas) ...[
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(
                AppIcons.mantenimiento,
                size: 13,
                color: AppColors.textoSecundario,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  cita.herramientas.join(' · '),
                  maxLines: altoDisponible >= 145 ? 2 : 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: AppColors.textoSecundario,
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}