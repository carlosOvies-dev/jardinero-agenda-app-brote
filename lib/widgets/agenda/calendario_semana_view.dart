import 'package:brote/models/cita_calendario.dart';
import 'package:brote/widgets/tareas/tarea_paleta.dart';
import 'package:material_ui/material_ui.dart';

class CalendarioSemanaView extends StatelessWidget {
  static const int horaInicioDefault = 8;
  static const int horaFinDefault = 20;
  static const double altoHora = 64.0;
  static const double anchoColumnaHoras = 44.0;

  final DateTime lunesSemana;
  final bool mostrarFinDeSemana;
  final List<CitaCalendario> citas;
  final ValueChanged<DateTime>? onDiaTap;
  final ValueChanged<CitaCalendario>? onCitaTap;

  const CalendarioSemanaView({
    super.key,
    required this.lunesSemana,
    required this.mostrarFinDeSemana,
    required this.citas,
    this.onDiaTap,
    this.onCitaTap,
  });

  int get _numDias => mostrarFinDeSemana ? 7 : 5;

  /// Calcula el rango dinámico (08:00-20:00 por defecto, extensible si hay citas fuera)
  (int, int) _calcularRangoHoras(List<DateTime> diasVisibles) {
    int inicio = horaInicioDefault;
    int fin = horaFinDefault;

    for (final cita in citas) {
      final enSemana = diasVisibles.any((d) => _esMismoDia(cita.inicio, d));
      if (!enSemana) continue;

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
    final dias = List.generate(
      _numDias,
      (i) => DateTime(lunesSemana.year, lunesSemana.month, lunesSemana.day + i),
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
            mostrarFinDeSemana: mostrarFinDeSemana,
            onCitaTap: onCitaTap,
          ),
        ),
      ],
    );
  }
}

// =============================================================================
//  CABECERA DE DÍAS (Lun, Mar, Mié...)
// =============================================================================

class _CabeceraDias extends StatelessWidget {
  static const _diasCortos = ['Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb', 'Dom'];

  final List<DateTime> dias;
  final List<CitaCalendario> citas;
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
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade300),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(width: anchoColumnaHoras),
          ...List.generate(dias.length, (i) {
            final dia = dias[i];
            final horasDia = _horasTotales(_citasDelDia(citas, dia));

            return Expanded(
              child: _CeldaCabeceraDia(
                etiquetaDia: _diasCortos[i],
                numeroDia: dia.day,
                esHoy: _esMismoDia(dia, hoy),
                horasDia: horasDia,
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
  final String etiquetaDia;
  final int numeroDia;
  final bool esHoy;
  final double horasDia;
  final VoidCallback? onTap;

  const _CeldaCabeceraDia({
    required this.etiquetaDia,
    required this.numeroDia,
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
              color: esHoy ? primary : Colors.black54,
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
              '$numeroDia',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.bold,
                color: esHoy ? Colors.white : Colors.black87,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            _formatearHoras(horasDia),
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
//  REJILLA SEMANAL (Horas a la izquierda + líneas + columnas de días)
// =============================================================================

class _RejillaSemanal extends StatelessWidget {
  final List<DateTime> dias;
  final List<CitaCalendario> citas;
  final int horaInicio;
  final int horaFin;
  final double altoHora;
  final double anchoColumnaHoras;
  final bool mostrarFinDeSemana;
  final ValueChanged<CitaCalendario>? onCitaTap;

  const _RejillaSemanal({
    required this.dias,
    required this.citas,
    required this.horaInicio,
    required this.horaFin,
    required this.altoHora,
    required this.anchoColumnaHoras,
    required this.mostrarFinDeSemana,
    this.onCitaTap,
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
              child: Stack(
                children: [
                  _LineasHorarias(
                    totalHoras: totalHoras,
                    altoHora: altoHora,
                  ),
                  Row(
                    children: dias.map((dia) {
                      return Expanded(
                        child: _ColumnaDia(
                          citasDia: _citasDelDia(citas, dia),
                          horaInicio: horaInicio,
                          altoHora: altoHora,
                          mostrarRemolque: !mostrarFinDeSemana,
                          onCitaTap: onCitaTap,
                        ),
                      );
                    }).toList(),
                  ),
                ],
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
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey.shade600,
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _LineasHorarias extends StatelessWidget {
  final int totalHoras;
  final double altoHora;

  const _LineasHorarias({
    required this.totalHoras,
    required this.altoHora,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: List.generate(totalHoras, (i) {
        return Positioned(
          top: i * altoHora,
          left: 0,
          right: 0,
          child: Divider(
            height: 1,
            thickness: 1,
            color: Colors.grey.shade200,
          ),
        );
      }),
    );
  }
}

class _ColumnaDia extends StatelessWidget {
  final List<CitaCalendario> citasDia;
  final int horaInicio;
  final double altoHora;
  final bool mostrarRemolque;
  final ValueChanged<CitaCalendario>? onCitaTap;

  const _ColumnaDia({
    required this.citasDia,
    required this.horaInicio,
    required this.altoHora,
    required this.mostrarRemolque,
    this.onCitaTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          left: BorderSide(color: Colors.grey.shade200),
        ),
      ),
      child: Stack(
        children: citasDia.map((cita) {
          return _BloqueCita(
            cita: cita,
            horaInicio: horaInicio,
            altoHora: altoHora,
            mostrarRemolque: mostrarRemolque,
            onTap: onCitaTap == null ? null : () => onCitaTap!(cita),
          );
        }).toList(),
      ),
    );
  }
}

// =============================================================================
// BLOQUE DE CITA (Posición, estilo, modo compacto/extendido e icono estado)
// =============================================================================

class _BloqueCita extends StatelessWidget {
  final CitaCalendario cita;
  final int horaInicio;
  final double altoHora;
  final bool mostrarRemolque;
  final VoidCallback? onTap;

  const _BloqueCita({
    required this.cita,
    required this.horaInicio,
    required this.altoHora,
    required this.mostrarRemolque,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final inicioMin =
        (cita.inicio.hour - horaInicio) * 60 + cita.inicio.minute;
    final duracionMin = cita.fin.difference(cita.inicio).inMinutes;

    final top = (inicioMin / 60.0) * altoHora;
    final height = ((duracionMin / 60.0) * altoHora).clamp(36.0, 900.0);

    final paleta = TareaPaleta.resolver(cita.color);
    final esCobrada = cita.estado == EstadoCitaCalendario.terminadaCobrada;
    final esCompacta = height < 68;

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
                left: BorderSide(color: paleta.acento, width: 3.5),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 3),
            child: Opacity(
              opacity: esCobrada ? 0.6 : 1.0,
              child: esCompacta
                  ? _ContenidoCitaCompacta(
                      cita: cita,
                      acento: paleta.acento,
                    )
                  : _ContenidoCitaExtendida(
                      cita: cita,
                      acento: paleta.acento,
                      altoDisponible: height,
                      mostrarRemolque: mostrarRemolque,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ContenidoCitaCompacta extends StatelessWidget {
  final CitaCalendario cita;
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
              color: Color(0xFF1F2421),
            ),
          ),
        ),
        const SizedBox(width: 2),
        _IconoEstadoCita(estado: cita.estado, acento: acento),
      ],
    );
  }
}

class _ContenidoCitaExtendida extends StatelessWidget {
  final CitaCalendario cita;
  final Color acento;
  final double altoDisponible;
  final bool mostrarRemolque;

  const _ContenidoCitaExtendida({
    required this.cita,
    required this.acento,
    required this.altoDisponible,
    required this.mostrarRemolque,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(cita.icono, style: const TextStyle(fontSize: 13.5)),
            const Spacer(),
            if (cita.llevarRestos && mostrarRemolque) ...[
              Icon(
                Icons.local_shipping_outlined,
                size: 12,
                color: acento,
              ),
              const SizedBox(width: 2),
            ],
            _IconoEstadoCita(estado: cita.estado, acento: acento),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          cita.nombreCorto,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1F2421),
          ),
        ),
        if (altoDisponible >= 85) ...[
          const SizedBox(height: 2),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                const fontSize = 10.0;
                const lineHeight = 1.2;
                final maxLineas =
                    (constraints.maxHeight / (fontSize * lineHeight)).floor();
                if (maxLineas <= 0) return const SizedBox.shrink();

                return Text(
                  cita.tareaNombre,
                  maxLines: maxLineas,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: fontSize,
                    height: lineHeight,
                    color: Colors.grey.shade800,
                  ),
                );
              },
            ),
          ),
        ],
      ],
    );
  }
}

class _IconoEstadoCita extends StatelessWidget {
  final EstadoCitaCalendario estado;
  final Color acento;

  const _IconoEstadoCita({
    required this.estado,
    required this.acento,
  });

  @override
  Widget build(BuildContext context) {
    switch (estado) {
      case EstadoCitaCalendario.pendiente:
        return Icon(
          Icons.schedule,
          size: 13,
          color: acento.withValues(alpha: 0.85),
        );
      case EstadoCitaCalendario.terminadaSinCobrar:
        return const Icon(
          Icons.account_balance_wallet_outlined,
          size: 13,
          color: Color(0xFFD97706),
        );
      case EstadoCitaCalendario.terminadaCobrada:
        return Icon(
          Icons.done_all,
          size: 13,
          color: acento,
        );
      case EstadoCitaCalendario.cancelada:
        return Icon(
          Icons.close,
          size: 13,
          color: Colors.grey.shade600,
        );
    }
  }
}

// =============================================================================
//  UTILIDADES PRIVADAS DE FECHA Y HORAS
// =============================================================================

bool _esMismoDia(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

List<CitaCalendario> _citasDelDia(List<CitaCalendario> citas, DateTime dia) =>
    citas.where((c) => _esMismoDia(c.inicio, dia)).toList();

double _horasTotales(List<CitaCalendario> lista) =>
    lista.fold(0.0, (acc, c) => acc + c.duracionHoras);

String _formatearHoras(double h) {
  if (h == 0) return '';
  return '${h.toStringAsFixed(1).replaceAll('.0', '')}h';
}