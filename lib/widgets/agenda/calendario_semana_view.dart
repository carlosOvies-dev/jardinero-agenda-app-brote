import 'package:brote/models/models.dart';
import 'package:brote/theme/theme.dart';
import 'package:brote/widgets/agenda/agenda_fecha_utils.dart';
import 'package:brote/widgets/agenda/cita_estado_icono.dart';
import 'package:material_ui/material_ui.dart';

class CalendarioSemanaView extends StatelessWidget {
  static const int horaInicioDefault = 8;
  static const int horaFinDefault = 20;
  static const double altoHora = 56.0;
  static const double anchoColumnaHoras = 42.0;

  final DateTime lunesSemana;
  final bool mostrarFinDeSemana;
  final List<ModelCitaCalendario> citas;
  final ValueChanged<DateTime>? onDiaTap;
  final ValueChanged<ModelCitaCalendario>? onCitaTap;
  final ValueChanged<DateTime>? onHuecoTap;

  const CalendarioSemanaView({
    super.key,
    required this.lunesSemana,
    required this.mostrarFinDeSemana,
    required this.citas,
    this.onDiaTap,
    this.onCitaTap,
    this.onHuecoTap,
  });

  int get _numDias => mostrarFinDeSemana ? 7 : 5;

  (int, int) _calcularRangoHoras(List<DateTime> dias) {
    int inicio = horaInicioDefault;
    int fin = horaFinDefault;

    for (final dia in dias) {
      for (final cita in AgendaFechaUtils.citasDelDia(citas, dia)) {
        if (cita.inicio.hour < inicio) inicio = cita.inicio.hour;
        final horaSalida =
            cita.fin.minute > 0 ? cita.fin.hour + 1 : cita.fin.hour;
        if (horaSalida > fin) fin = horaSalida;
      }
    }

    inicio = inicio.clamp(0, 23);
    fin = fin.clamp(inicio + 1, 24);
    return (inicio, fin);
  }

  @override
  Widget build(BuildContext context) {
    final dias = List.generate(
      _numDias,
      (i) => DateTime(
        lunesSemana.year,
        lunesSemana.month,
        lunesSemana.day + i,
      ),
    );
    final (horaInicio, horaFin) = _calcularRangoHoras(dias);

    return Column(
      children: [
        _CabeceraDias(
          dias: dias,
          citas: citas,
          anchoColumnaHoras: anchoColumnaHoras,
          onDiaTap: onDiaTap,
        ),
        Expanded(
          child: _RejillaSemanal(
            dias: dias,
            citas: citas,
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
// CABECERA FIJA DE DÍAS
// =============================================================================

class _CabeceraDias extends StatelessWidget {
  final List<DateTime> dias;
  final List<ModelCitaCalendario> citas;
  final double anchoColumnaHoras;
  final ValueChanged<DateTime>? onDiaTap;

  const _CabeceraDias({
    required this.dias,
    required this.citas,
    required this.anchoColumnaHoras,
    this.onDiaTap,
  });

  @override
  Widget build(BuildContext context) {
    final hoy = DateTime.now();

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: const Border(
          bottom: BorderSide(color: AppColors.bordeSuave),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(width: anchoColumnaHoras),
          ...List.generate(dias.length, (i) {
            final dia = dias[i];
            final citasDia = AgendaFechaUtils.citasDelDia(citas, dia);
            return Expanded(
              child: _CeldaCabeceraDia(
                dia: dia,
                etiquetaDia: AgendaFechaUtils.diasCortos[i],
                esHoy: AgendaFechaUtils.esMismoDia(dia, hoy),
                horasDia: AgendaFechaUtils.horasTotales(citasDia),
                onTap: onDiaTap == null ? null : () => onDiaTap!(dia),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _CeldaCabeceraDia extends StatelessWidget {
  final DateTime dia;
  final String etiquetaDia;
  final bool esHoy;
  final double horasDia;
  final VoidCallback? onTap;

  const _CeldaCabeceraDia({
    required this.dia,
    required this.etiquetaDia,
    required this.esHoy,
    required this.horasDia,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Column(
        children: [
          Text(
            etiquetaDia,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: esHoy ? primary : AppColors.textoSecundario,
            ),
          ),
          const SizedBox(height: 3),
          Container(
            width: 26,
            height: 26,
            alignment: Alignment.center,
            decoration: esHoy
                ? BoxDecoration(color: primary, shape: BoxShape.circle)
                : null,
            child: Text(
              '${dia.day}',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.bold,
                color: esHoy ? AppColors.superficie : AppColors.textoPrincipal,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            AgendaFechaUtils.formatearHoras(horasDia, vacioSiCero: true),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: horasDia > 0 ? primary : Colors.transparent,
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// REJILLA HORARIA SEMANAL
// =============================================================================

class _RejillaSemanal extends StatelessWidget {
  final List<DateTime> dias;
  final List<ModelCitaCalendario> citas;
  final int horaInicio;
  final int horaFin;
  final double altoHora;
  final double anchoColumnaHoras;
  final ValueChanged<ModelCitaCalendario>? onCitaTap;
  final ValueChanged<DateTime>? onHuecoTap;

  const _RejillaSemanal({
    required this.dias,
    required this.citas,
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
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      child: SizedBox(
        height: altoTotal,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ColumnaHoras(
              horaInicio: horaInicio,
              totalHoras: totalHoras,
              altoHora: altoHora,
              ancho: anchoColumnaHoras,
            ),
            Expanded(
              child: Row(
                children: dias.map((dia) {
                  return Expanded(
                    child: _ColumnaDia(
                      dia: dia,
                      citasDia: AgendaFechaUtils.citasDelDia(citas, dia),
                      horaInicio: horaInicio,
                      totalHoras: totalHoras,
                      altoHora: altoHora,
                      onCitaTap: onCitaTap,
                      onHuecoTap: onHuecoTap,
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ColumnaHoras extends StatelessWidget {
  final int horaInicio;
  final int totalHoras;
  final double altoHora;
  final double ancho;

  const _ColumnaHoras({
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
            left: 2,
            right: 6,
            child: Text(
              '${hora.toString().padLeft(2, '0')}h',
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

class _ColumnaDia extends StatelessWidget {
  final DateTime dia;
  final List<ModelCitaCalendario> citasDia;
  final int horaInicio;
  final int totalHoras;
  final double altoHora;
  final ValueChanged<ModelCitaCalendario>? onCitaTap;
  final ValueChanged<DateTime>? onHuecoTap;

  const _ColumnaDia({
    required this.dia,
    required this.citasDia,
    required this.horaInicio,
    required this.totalHoras,
    required this.altoHora,
    this.onCitaTap,
    this.onHuecoTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(left: BorderSide(color: AppColors.bordeSuave)),
      ),
      child: Stack(
        children: [
          ...List.generate(totalHoras, (i) {
            final fechaHora =
                DateTime(dia.year, dia.month, dia.day, horaInicio + i);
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
          ...citasDia.map((cita) {
            return _BloqueCita(
              cita: cita,
              horaInicio: horaInicio,
              altoHora: altoHora,
              onTap: onCitaTap == null ? null : () => onCitaTap!(cita),
            );
          }),
        ],
      ),
    );
  }
}

// =============================================================================
// BLOQUE DE CITA SEMANAL
// =============================================================================

class _BloqueCita extends StatelessWidget {
  final ModelCitaCalendario cita;
  final int horaInicio;
  final double altoHora;
  final VoidCallback? onTap;

  const _BloqueCita({
    required this.cita,
    required this.horaInicio,
    required this.altoHora,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final inicioMin =
        (cita.inicio.hour - horaInicio) * 60 + cita.inicio.minute;
    final duracionMin = cita.fin.difference(cita.inicio).inMinutes;

    final top = (inicioMin / 60.0) * altoHora;
    final height = ((duracionMin / 60.0) * altoHora).clamp(32.0, 900.0);

    final paleta = TareaPaleta.resolver(cita.color);
    final esCobrada = cita.estado == EstadoCitaCalendario.terminadaCobrada;

    return Positioned(
      top: top + 1,
      left: 2,
      right: 2,
      height: height - 2,
      child: Material(
        color: paleta.fondo,
        borderRadius: BorderRadius.circular(8),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(color: paleta.acento, width: 3),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 3),
            child: Opacity(
              opacity: esCobrada ? 0.55 : 1.0,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxHeight < 50) {
                    return _ContenidoCitaCompacta(
                      cita: cita,
                      acento: paleta.acento,
                    );
                  }
                  return _ContenidoCitaExtendida(
                    cita: cita,
                    acento: paleta.acento,
                    mostrarRemolque: constraints.maxHeight >= 76,
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ContenidoCitaCompacta extends StatelessWidget {
  final ModelCitaCalendario cita;
  final Color acento;

  const _ContenidoCitaCompacta({
    required this.cita,
    required this.acento,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(cita.icono, style: const TextStyle(fontSize: 12)),
        const SizedBox(width: 2),
        Expanded(
          child: Text(
            cita.nombreCorto,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textoPrincipal,
            ),
          ),
        ),
        CitaEstadoIcono(estado: cita.estado, acento: acento, size: 12),
      ],
    );
  }
}

class _ContenidoCitaExtendida extends StatelessWidget {
  final ModelCitaCalendario cita;
  final Color acento;
  final bool mostrarRemolque;

  const _ContenidoCitaExtendida({
    required this.cita,
    required this.acento,
    required this.mostrarRemolque,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Text(cita.icono, style: const TextStyle(fontSize: 13)),
            const Spacer(),
            CitaEstadoIcono(estado: cita.estado, acento: acento, size: 13),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          cita.nombreCorto,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: AppColors.textoPrincipal,
          ),
        ),
        if (mostrarRemolque && cita.llevarRestos) ...[
          const SizedBox(height: 2),
          Icon(AppIcons.remolque, size: 13, color: acento),
        ],
      ],
    );
  }
}