import 'package:brote/models/models.dart';
import 'package:brote/theme/theme.dart';
import 'package:brote/widgets/agenda/agenda_fecha_utils.dart';
import 'package:brote/widgets/agenda/cita_estado_icono.dart';
import 'package:material_ui/material_ui.dart';

class CalendarioMesView extends StatelessWidget {
  final DateTime diaSeleccionado;
  final List<ModelCitaCalendario> citas;
  final ValueChanged<DateTime> onDiaSeleccionado;
  final ValueChanged<DateTime>? onAbrirDia;
  final ValueChanged<ModelCitaCalendario>? onCitaTap;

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
    final citasDiaSeleccionado =
        AgendaFechaUtils.citasDelDia(citas, diaSeleccionado);

    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(child: _CabeceraSemanaMes()),
        SliverToBoxAdapter(
          child: _RejillaMensual(
            mesVisible: DateTime(diaSeleccionado.year, diaSeleccionado.month),
            diaSeleccionado: diaSeleccionado,
            citas: citas,
            onDiaTap: onDiaSeleccionado,
          ),
        ),
        const SliverToBoxAdapter(
          child: Divider(height: 1, color: AppColors.bordeSuave),
        ),
        SliverToBoxAdapter(
          child: _CabeceraResumenDia(
            dia: diaSeleccionado,
            citasDia: citasDiaSeleccionado,
            onAbrirDia:
                onAbrirDia == null ? null : () => onAbrirDia!(diaSeleccionado),
          ),
        ),
        if (citasDiaSeleccionado.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(
                child: Text(
                  'Día libre',
                  style: TextStyle(color: AppColors.textoSecundario),
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 20),
            sliver: SliverList.separated(
              itemCount: citasDiaSeleccionado.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, i) {
                final cita = citasDiaSeleccionado[i];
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

// =============================================================================
// CABECERA DE DÍAS DE LA SEMANA (L M X J V S D)
// =============================================================================

class _CabeceraSemanaMes extends StatelessWidget {
  const _CabeceraSemanaMes();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 6, 8, 4),
      child: Row(
        children: AgendaFechaUtils.letrasDias.map((letra) {
          return Expanded(
            child: Text(
              letra,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textoSecundario,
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
  final List<ModelCitaCalendario> citas;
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
              final citasDia = AgendaFechaUtils.citasDelDia(citas, dia);

              return Expanded(
                child: _CeldaDiaMes(
                  dia: dia,
                  esMesActual: esMesActual,
                  esHoy: AgendaFechaUtils.esMismoDia(dia, hoy),
                  esSeleccionado:
                      AgendaFechaUtils.esMismoDia(dia, diaSeleccionado),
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
  final List<ModelCitaCalendario> citasDia;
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
    Color colorNumero = esMesActual
        ? AppColors.textoPrincipal
        : AppColors.textoTerciario.withValues(alpha: 0.45);

    if (esSeleccionado) {
      fondoCirculo = primary;
      colorNumero = AppColors.superficie;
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
                  fontWeight: esSeleccionado || esHoy
                      ? FontWeight.bold
                      : FontWeight.w500,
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
                      color:
                          esMesActual ? color : color.withValues(alpha: 0.35),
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
// CABECERA Y TARJETAS DEL DÍA SELECCIONADO
// =============================================================================

class _CabeceraResumenDia extends StatelessWidget {
  final DateTime dia;
  final List<ModelCitaCalendario> citasDia;
  final VoidCallback? onAbrirDia;

  const _CabeceraResumenDia({
    required this.dia,
    required this.citasDia,
    this.onAbrirDia,
  });

  @override
  Widget build(BuildContext context) {
    final totalHoras = AgendaFechaUtils.horasTotales(citasDia);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 8, 6),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AgendaFechaUtils.tituloDia(dia),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                Text(
                  citasDia.isEmpty
                      ? 'Sin trabajos programados'
                      : '${citasDia.length} ${citasDia.length == 1 ? 'cita' : 'citas'} · ${AgendaFechaUtils.formatearHoras(totalHoras)}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textoSecundario,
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
    );
  }
}

class _TarjetaCitaResumen extends StatelessWidget {
  final ModelCitaCalendario cita;
  final VoidCallback? onTap;

  const _TarjetaCitaResumen({
    required this.cita,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final paleta = TareaPaleta.resolver(cita.color);
    final esCobrada = cita.estado == EstadoCitaCalendario.terminadaCobrada;
    final horario =
        '${AgendaFechaUtils.hora(cita.inicio)} – ${AgendaFechaUtils.hora(cita.fin)}';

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
                          color: AppColors.textoPrincipal,
                        ),
                      ),
                      Text(
                        '${cita.tareaNombre} · $horario',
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
                if (cita.llevarRestos) ...[
                  const SizedBox(width: 6),
                  Icon(
                    AppIcons.remolque,
                    size: 16,
                    color: paleta.acento,
                  ),
                ],
                const SizedBox(width: 6),
                CitaEstadoIcono(estado: cita.estado, acento: paleta.acento),
              ],
            ),
          ),
        ),
      ),
    );
  }
}