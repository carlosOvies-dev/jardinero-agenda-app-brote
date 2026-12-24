import 'package:brote/models/cita_calendario.dart';
import 'package:brote/widgets/tareas/tarea_paleta.dart';
import 'package:material_ui/material_ui.dart';

class CalendarioMesView extends StatelessWidget {
  final DateTime diaSeleccionado;
  final List<CitaCalendario> citas;
  final ValueChanged<DateTime> onDiaSeleccionado;
  final ValueChanged<DateTime>? onAbrirDia;
  final ValueChanged<CitaCalendario>? onCitaTap;

  const CalendarioMesView({
    super.key,
    required this.diaSeleccionado,
    required this.citas,
    required this.onDiaSeleccionado,
    this.onAbrirDia,
    this.onCitaTap,
  });

  @override
  Widget build(BuildContext context) {
    final citasDiaSeleccionado = _citasDelDia(citas, diaSeleccionado);

    return Column(
      children: [
        const _CabeceraSemanaMes(),
        _RejillaMensual(
          mesVisible: DateTime(diaSeleccionado.year, diaSeleccionado.month),
          diaSeleccionado: diaSeleccionado,
          citas: citas,
          onDiaTap: onDiaSeleccionado,
        ),
        Divider(height: 1, color: Colors.grey.shade300),
        Expanded(
          child: _PanelResumenDia(
            dia: diaSeleccionado,
            citasDia: citasDiaSeleccionado,
            onAbrirDia:
                onAbrirDia == null ? null : () => onAbrirDia!(diaSeleccionado),
            onCitaTap: onCitaTap,
          ),
        ),
      ],
    );
  }
}

// =============================================================================
// CABECERA DE DÍAS DE LA SEMANA (L M X J V S D)
// =============================================================================

class _CabeceraSemanaMes extends StatelessWidget {
  static const _letrasDias = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];

  const _CabeceraSemanaMes();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 6, 8, 4),
      child: Row(
        children: _letrasDias.map((letra) {
          return Expanded(
            child: Text(
              letra,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade600,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// =============================================================================
// REJILLA MENSUAL (Días del mes + puntos de categoría)
// =============================================================================

class _RejillaMensual extends StatelessWidget {
  final DateTime mesVisible;
  final DateTime diaSeleccionado;
  final List<CitaCalendario> citas;
  final ValueChanged<DateTime> onDiaTap;

  const _RejillaMensual({
    required this.mesVisible,
    required this.diaSeleccionado,
    required this.citas,
    required this.onDiaTap,
  });

  List<DateTime> _generarDiasRejilla() {
    final primeroMes = DateTime(mesVisible.year, mesVisible.month, 1);
    final ultimoMes = DateTime(mesVisible.year, mesVisible.month + 1, 0);

    final offsetInicio = primeroMes.weekday - 1;
    final inicioRejilla = primeroMes.subtract(Duration(days: offsetInicio));

    final totalCeldas = ((offsetInicio + ultimoMes.day) / 7).ceil() * 7;
    return List.generate(
      totalCeldas,
      (i) => DateTime(
        inicioRejilla.year,
        inicioRejilla.month,
        inicioRejilla.day + i,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hoy = DateTime.now();
    final dias = _generarDiasRejilla();
    final numSemanas = dias.length ~/ 7;

    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
      child: Column(
        children: List.generate(numSemanas, (fila) {
          return Row(
            children: List.generate(7, (col) {
              final dia = dias[fila * 7 + col];
              final esMesActual = dia.month == mesVisible.month;
              final citasDia = _citasDelDia(citas, dia);

              return Expanded(
                child: _CeldaDiaMes(
                  dia: dia,
                  esMesActual: esMesActual,
                  esHoy: _esMismoDia(dia, hoy),
                  esSeleccionado: _esMismoDia(dia, diaSeleccionado),
                  citasDia: citasDia,
                  onTap: () => onDiaTap(dia),
                ),
              );
            }),
          );
        }),
      ),
    );
  }
}

class _CeldaDiaMes extends StatelessWidget {
  final DateTime dia;
  final bool esMesActual;
  final bool esHoy;
  final bool esSeleccionado;
  final List<CitaCalendario> citasDia;
  final VoidCallback onTap;

  const _CeldaDiaMes({
    required this.dia,
    required this.esMesActual,
    required this.esHoy,
    required this.esSeleccionado,
    required this.citasDia,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final coloresPuntos = citasDia
        .take(4)
        .map((c) => TareaPaleta.resolver(c.color).acento)
        .toList();

    Color? fondoCirculo;
    Color colorNumero = esMesActual ? Colors.black87 : Colors.grey.shade400;

    if (esSeleccionado) {
      fondoCirculo = primary;
      colorNumero = Colors.white;
    } else if (esHoy) {
      fondoCirculo = primary.withValues(alpha: 0.14);
      colorNumero = primary;
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(
        height: 44,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: fondoCirculo != null
                  ? BoxDecoration(color: fondoCirculo, shape: BoxShape.circle)
                  : null,
              child: Text(
                '${dia.day}',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight:
                      esSeleccionado || esHoy ? FontWeight.bold : FontWeight.w500,
                  color: colorNumero,
                ),
              ),
            ),
            const SizedBox(height: 3),
            SizedBox(
              height: 6,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: coloresPuntos.map((color) {
                  return Container(
                    width: 5,
                    height: 5,
                    margin: const EdgeInsets.symmetric(horizontal: 1),
                    decoration: BoxDecoration(
                      color: esMesActual ? color : color.withValues(alpha: 0.35),
                      shape: BoxShape.circle,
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

// =============================================================================
// PANEL INFERIOR: RESUMEN DEL DÍA SELECCIONADO
// =============================================================================

class _PanelResumenDia extends StatelessWidget {
  final DateTime dia;
  final List<CitaCalendario> citasDia;
  final VoidCallback? onAbrirDia;
  final ValueChanged<CitaCalendario>? onCitaTap;

  const _PanelResumenDia({
    required this.dia,
    required this.citasDia,
    this.onAbrirDia,
    this.onCitaTap,
  });

  @override
  Widget build(BuildContext context) {
    final totalHoras =
        citasDia.fold(0.0, (acc, c) => acc + c.duracionHoras);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 8, 6),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _tituloDia(dia),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    Text(
                      citasDia.isEmpty
                          ? 'Sin trabajos programados'
                          : '${citasDia.length} ${citasDia.length == 1 ? 'cita' : 'citas'} · ${_formatearHoras(totalHoras)}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey.shade700,
                          ),
                    ),
                  ],
                ),
              ),
              if (onAbrirDia != null)
                TextButton.icon(
                  onPressed: onAbrirDia,
                  icon: const Icon(Icons.view_day_outlined, size: 17),
                  label: const Text('Ver día'),
                ),
            ],
          ),
        ),
        Expanded(
          child: citasDia.isEmpty
              ? Center(
                  child: Text(
                    'Día libre',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(12, 4, 12, 20),
                  itemCount: citasDia.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, i) {
                    final cita = citasDia[i];
                    return _TarjetaCitaResumen(
                      cita: cita,
                      onTap: onCitaTap == null ? null : () => onCitaTap!(cita),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class _TarjetaCitaResumen extends StatelessWidget {
  final CitaCalendario cita;
  final VoidCallback? onTap;

  const _TarjetaCitaResumen({
    required this.cita,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final paleta = TareaPaleta.resolver(cita.color);
    final esCobrada = cita.estado == EstadoCitaCalendario.terminadaCobrada;
    final horario = '${_hora(cita.inicio)} – ${_hora(cita.fin)}';

    return Material(
      color: paleta.fondo,
      borderRadius: BorderRadius.circular(10),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(color: paleta.acento, width: 4),
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
          child: Opacity(
            opacity: esCobrada ? 0.6 : 1.0,
            child: Row(
              children: [
                Text(cita.icono, style: const TextStyle(fontSize: 20)),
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
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1F2421),
                        ),
                      ),
                      Text(
                        '${cita.tareaNombre} · $horario',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade800,
                        ),
                      ),
                    ],
                  ),
                ),
                if (cita.llevarRestos) ...[
                  const SizedBox(width: 6),
                  Icon(
                    Icons.local_shipping_outlined,
                    size: 16,
                    color: paleta.acento,
                  ),
                ],
                const SizedBox(width: 6),
                _IconoEstadoMes(estado: cita.estado, acento: paleta.acento),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _IconoEstadoMes extends StatelessWidget {
  final EstadoCitaCalendario estado;
  final Color acento;

  const _IconoEstadoMes({
    required this.estado,
    required this.acento,
  });

  @override
  Widget build(BuildContext context) {
    switch (estado) {
      case EstadoCitaCalendario.pendiente:
        return Icon(
          Icons.schedule,
          size: 16,
          color: acento.withValues(alpha: 0.9),
        );
      case EstadoCitaCalendario.terminadaSinCobrar:
        return const Icon(
          Icons.account_balance_wallet_outlined,
          size: 16,
          color: Color(0xFFD97706),
        );
      case EstadoCitaCalendario.terminadaCobrada:
        return Icon(
          Icons.done_all,
          size: 16,
          color: acento,
        );
      case EstadoCitaCalendario.cancelada:
        return Icon(
          Icons.close,
          size: 16,
          color: Colors.grey.shade600,
        );
    }
  }
}

// =============================================================================
// UTILIDADES DE FECHA Y FORMATO
// =============================================================================

const _diasSemana = [
  'Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado', 'Domingo',
];

const _meses = [
  'Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun',
  'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic',
];

bool _esMismoDia(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

List<CitaCalendario> _citasDelDia(List<CitaCalendario> citas, DateTime dia) {
  final lista = citas.where((c) => _esMismoDia(c.inicio, dia)).toList()
    ..sort((a, b) => a.inicio.compareTo(b.inicio));
  return lista;
}

String _hora(DateTime dt) =>
    '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';

String _tituloDia(DateTime d) =>
    '${_diasSemana[d.weekday - 1]}, ${d.day} ${_meses[d.month - 1]}';

String _formatearHoras(double h) =>
    '${h.toStringAsFixed(1).replaceAll('.0', '')}h';