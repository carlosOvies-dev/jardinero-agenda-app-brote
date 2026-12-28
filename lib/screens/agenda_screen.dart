import 'package:brote/core/routes.dart';
import 'package:brote/models/models.dart';
import 'package:brote/providers/citas_provider.dart';
import 'package:brote/widgets/agenda/agenda_controles.dart';
import 'package:brote/widgets/agenda/agenda_fecha_utils.dart';
import 'package:brote/widgets/agenda/calendario_dia_view.dart';
import 'package:brote/widgets/agenda/calendario_mes_view.dart';
import 'package:brote/widgets/agenda/calendario_semana_view.dart';
import 'package:brote/widgets/agenda/cita_detalle_sheet.dart';
import 'package:brote/widgets/agenda/cita_reprogramar_sheet.dart';
import 'package:brote/widgets/agenda/modo_colocar_banner.dart';
import 'package:brote/widgets/agenda/pendientes_panel.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class AgendaScreen extends StatefulWidget {
  const AgendaScreen({super.key});

  @override
  State<AgendaScreen> createState() => _AgendaScreenState();
}

class _AgendaScreenState extends State<AgendaScreen> {
  late DateTime _fechaActiva;
  AgendaVistaCalendario _vista = AgendaVistaCalendario.semana;
  AgendaModoPendientes _modoAviso = AgendaModoPendientes.panel;
  bool _incluirFinde = false;
  ModelCitaCalendario? _citaEnMovimiento;

  @override
  void initState() {
    super.initState();
    final ahora = DateTime.now();
    _fechaActiva = DateTime(ahora.year, ahora.month, ahora.day);
  }

  void _ocultarAviso() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
  }

  // ===========================================================================
  // COMPOSICIÓN PRINCIPAL
  // ===========================================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          if (_citaEnMovimiento != null)
            ModoColocarBanner(
              cita: _citaEnMovimiento!,
              enVistaMes: _vista == AgendaVistaCalendario.mes,
              onCancelar: () {
                _ocultarAviso();
                setState(() => _citaEnMovimiento = null);
              },
            )
          else
            AgendaSelectorModoAvisoBar(
              modo: _modoAviso,
              onChanged: (m) {
                _ocultarAviso();
                setState(() => _modoAviso = m);
              },
            ),
          AgendaCabeceraFechaBar(
            titulo: _etiquetaPeriodo(),
            onAnterior: () => _desplazarPeriodo(-1),
            onSiguiente: () => _desplazarPeriodo(1),
            onVolverAHoy: _volverAHoy,
            badgePendientes: _modoAviso == AgendaModoPendientes.botonArriba &&
                    _citaEnMovimiento == null
                ? Consumer<CitasProvider>(
                    builder: (context, provider, _) {
                      final pendientes = _listarPendientes(provider);
                      if (pendientes.isEmpty) return const SizedBox.shrink();
                      return Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: PendientesChipBoton(
                          cantidad: pendientes.length,
                          onTap: () {
                            _ocultarAviso();
                            mostrarSheetPendientes(
                              context: context,
                              obtenerPendientes: () => _listarPendientes(
                                context.read<CitasProvider>(),
                              ),
                              onAccion: _aplicarAccionPendiente,
                            );
                          },
                        ),
                      );
                    },
                  )
                : null,
          ),
          AgendaSelectorEscalaBar(
            vista: _vista,
            incluirFinde: _incluirFinde,
            onVistaChanged: (v) {
              _ocultarAviso();
              setState(() => _vista = v);
            },
            onIncluirFindeChanged: (v) {
              _ocultarAviso();
              setState(() => _incluirFinde = v);
            },
          ),
          if (_modoAviso == AgendaModoPendientes.panel &&
              _citaEnMovimiento == null)
            Consumer<CitasProvider>(
              builder: (context, provider, _) => PendientesDesplegableBar(
                pendientes: _listarPendientes(provider),
                onAccion: _aplicarAccionPendiente,
              ),
            ),
          Expanded(
            child: Consumer<CitasProvider>(
              builder: (context, provider, _) {
                final citasVisibles = provider.citas
                    .where((c) => c.estado != EstadoCitaCalendario.cancelada)
                    .toList();
                return _buildCalendario(citasVisibles);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendario(List<ModelCitaCalendario> citasVisibles) {
    return switch (_vista) {
      AgendaVistaCalendario.mes => CalendarioMesView(
          diaSeleccionado: _fechaActiva,
          citas: citasVisibles,
          onDiaSeleccionado: (dia) {
            _ocultarAviso();
            if (_citaEnMovimiento != null) {
              _saltarADia(dia);
            } else {
              setState(() => _fechaActiva = dia);
            }
          },
          onAbrirDia: _saltarADia,
          onCitaTap: _mostrarDetalle,
        ),
      AgendaVistaCalendario.semana => CalendarioSemanaView(
          lunesSemana: _inicioSemana,
          mostrarFinDeSemana: _incluirFinde,
          citas: citasVisibles,
          onDiaTap: _saltarADia,
          onCitaTap: _mostrarDetalle,
          onHuecoTap: _manejarToqueHueco,
        ),
      AgendaVistaCalendario.dia => CalendarioDiaView(
          dia: _fechaActiva,
          citas: citasVisibles,
          onCitaTap: _mostrarDetalle,
          onHuecoTap: _manejarToqueHueco,
        ),
    };
  }

  // ===========================================================================
  // NAVEGACIÓN DE FECHAS
  // ===========================================================================

  DateTime get _inicioSemana => AgendaFechaUtils.inicioSemana(_fechaActiva);

  List<ModelCitaCalendario> _listarPendientes(CitasProvider provider) {
    final lista = [...provider.pendientesAnteriores];
    lista.sort((a, b) => a.inicio.compareTo(b.inicio));
    return lista;
  }

  void _desplazarPeriodo(int paso) {
    _ocultarAviso();
    setState(() {
      switch (_vista) {
        case AgendaVistaCalendario.mes:
          _fechaActiva =
              DateTime(_fechaActiva.year, _fechaActiva.month + paso, 1);
        case AgendaVistaCalendario.semana:
          _fechaActiva = _fechaActiva.add(Duration(days: paso * 7));
        case AgendaVistaCalendario.dia:
          _fechaActiva = _fechaActiva.add(Duration(days: paso));
      }
    });
    context.read<CitasProvider>().cargarMes(_fechaActiva);
  }

  void _volverAHoy() {
    _ocultarAviso();
    final ahora = DateTime.now();
    setState(() {
      _fechaActiva = DateTime(ahora.year, ahora.month, ahora.day);
    });
    context.read<CitasProvider>().cargarMes(_fechaActiva);
  }

  void _saltarADia(DateTime dia) {
    _ocultarAviso();
    setState(() {
      _fechaActiva = DateTime(dia.year, dia.month, dia.day);
      _vista = AgendaVistaCalendario.dia;
    });
    context.read<CitasProvider>().cargarMes(_fechaActiva);
  }

  String _etiquetaPeriodo() {
    if (_vista == AgendaVistaCalendario.mes) {
      return '${AgendaFechaUtils.mesesLargos[_fechaActiva.month - 1]} ${_fechaActiva.year}';
    }
    if (_vista == AgendaVistaCalendario.dia) {
      return '${AgendaFechaUtils.diaCortoConMes(_fechaActiva)} ${_fechaActiva.year}';
    }

    final lunes = _inicioSemana;
    final cierre = lunes.add(Duration(days: _incluirFinde ? 6 : 4));
    final mesLunes = AgendaFechaUtils.mesesCortos[lunes.month - 1];
    final mesCierre = AgendaFechaUtils.mesesCortos[cierre.month - 1];

    return lunes.month == cierre.month
        ? '${lunes.day} – ${cierre.day} $mesLunes'
        : '${lunes.day} $mesLunes – ${cierre.day} $mesCierre';
  }

  // ===========================================================================
  // ACCIONES SOBRE CITAS (DETALLE, EDICIÓN, BORRADO Y REPROGRAMACIÓN)
  // ===========================================================================

  void _manejarToqueHueco(DateTime fechaHora) {
    _ocultarAviso();
    if (_citaEnMovimiento != null) {
      final cita = _citaEnMovimiento!;
      setState(() => _citaEnMovimiento = null);
      _moverCitaA(cita, fechaHora);
      return;
    }

    Navigator.of(context).pushNamed(
      AppRoutes.citaForm,
      arguments: fechaHora,
    );
  }

  void _mostrarDetalle(ModelCitaCalendario cita) {
    if (_citaEnMovimiento != null) return;
    _ocultarAviso();

    mostrarDetalleCitaSheet(
      context: context,
      cita: cita,
      onCambiarEstado: (estado) =>
          context.read<CitasProvider>().cambiarEstado(cita.id, estado),
      onReprogramar: () => _abrirReprogramar(cita),
      onEditar: () {
        Navigator.of(context).pushNamed(
          AppRoutes.citaForm,
          arguments: cita.id,
        );
      },
      onEliminar: () async {
        await context.read<CitasProvider>().eliminarCita(cita.id);
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Cita de ${cita.clienteNombre} eliminada.'),
            duration: const Duration(seconds: 2),
          ),
        );
      },
    );
  }

  void _abrirReprogramar(ModelCitaCalendario cita) {
    _ocultarAviso();
    mostrarReprogramarCitaSheet(
      context: context,
      cita: cita,
      onMoverAFecha: (nuevaInicio) => _moverCitaA(cita, nuevaInicio),
      onActivarModoColocar: () {
        setState(() => _citaEnMovimiento = cita);
      },
    );
  }

  Future<void> _moverCitaA(
    ModelCitaCalendario cita,
    DateTime nuevaInicio,
  ) async {
    final provider = context.read<CitasProvider>();
    final inicioAnterior = cita.inicio;
    final finAnterior = cita.fin;
    final duracion = finAnterior.difference(inicioAnterior);
    final nuevaFin = nuevaInicio.add(duracion);

    await provider.reprogramarCita(cita.id, nuevaInicio, nuevaFin);
    if (!mounted) return;

    final nuevoDia =
        DateTime(nuevaInicio.year, nuevaInicio.month, nuevaInicio.day);
    setState(() => _fechaActiva = nuevoDia);
    await provider.cargarMes(nuevoDia, forzar: true);

    if (!mounted) return;
    final textoDestino =
        '${AgendaFechaUtils.diaCortoConMes(nuevaInicio)} · ${AgendaFechaUtils.hora(nuevaInicio)}';

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          persist: false,
          duration: const Duration(seconds: 5),
          content: Text('Cita movida al $textoDestino'),
          action: SnackBarAction(
            label: 'Deshacer',
            onPressed: () => _confirmarDeshacerMovimiento(
              cita: cita,
              inicioAnterior: inicioAnterior,
              finAnterior: finAnterior,
            ),
          ),
        ),
      );
  }

  Future<void> _confirmarDeshacerMovimiento({
    required ModelCitaCalendario cita,
    required DateTime inicioAnterior,
    required DateTime finAnterior,
  }) async {
    if (!mounted) return;
    final textoAnterior =
        '${AgendaFechaUtils.diaCortoConMes(inicioAnterior)} · ${AgendaFechaUtils.hora(inicioAnterior)}';

    final confirmar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Deshacer movimiento'),
        content: Text(
          '¿Devolver la cita de ${cita.clienteNombre} al $textoAnterior?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('No'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Sí, devolver'),
          ),
        ],
      ),
    );

    if (confirmar != true || !mounted) return;

    final provider = context.read<CitasProvider>();
    await provider.reprogramarCita(cita.id, inicioAnterior, finAnterior);
    if (!mounted) return;

    final diaAnterior = DateTime(
      inicioAnterior.year,
      inicioAnterior.month,
      inicioAnterior.day,
    );
    setState(() => _fechaActiva = diaAnterior);
    await provider.cargarMes(diaAnterior, forzar: true);
  }

  void _aplicarAccionPendiente(
    ModelCitaCalendario cita,
    AccionPendiente accion,
  ) {
    _ocultarAviso();
    switch (accion) {
      case AccionPendiente.reprogramar:
        _abrirReprogramar(cita);
      case AccionPendiente.realizada:
        context.read<CitasProvider>().cambiarEstado(
              cita.id,
              EstadoCitaCalendario.terminadaSinCobrar,
            );
      case AccionPendiente.cancelar:
        context.read<CitasProvider>().eliminarCita(cita.id);
    }
  }
}