import 'package:brote/models/models.dart';
import 'package:brote/providers/citas_provider.dart';
import 'package:brote/widgets/agenda/agenda_controles.dart';
import 'package:brote/widgets/agenda/agenda_fecha_utils.dart';
import 'package:brote/widgets/agenda/calendario_dia_view.dart';
import 'package:brote/widgets/agenda/calendario_mes_view.dart';
import 'package:brote/widgets/agenda/calendario_semana_view.dart';
import 'package:brote/widgets/agenda/cita_detalle_sheet.dart';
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
  late List<ModelCitaCalendario> _citasRespaldo;
  AgendaVistaCalendario _vista = AgendaVistaCalendario.semana;
  AgendaModoPendientes _modoAviso = AgendaModoPendientes.panel;
  bool _incluirFinde = false;

  @override
  void initState() {
    super.initState();
    final ahora = DateTime.now();
    _fechaActiva = DateTime(ahora.year, ahora.month, ahora.day);
    _citasRespaldo = ModelCitaCalendario.generarCitasPrueba();
  }

  // ===========================================================================
  // COMPOSICIÓN PRINCIPAL (haz Ctrl + Clic en cada widget para abrir su archivo)
  // ===========================================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AgendaSelectorModoAvisoBar(
            modo: _modoAviso,
            onChanged: (modo) => setState(() => _modoAviso = modo),
          ),
          AgendaCabeceraFechaBar(
            titulo: _etiquetaPeriodo(),
            onAnterior: () => _desplazarPeriodo(-1),
            onSiguiente: () => _desplazarPeriodo(1),
            onVolverAHoy: _volverAHoy,
            badgePendientes: _modoAviso == AgendaModoPendientes.botonArriba
                ? Consumer<CitasProvider>(
                    builder: (context, provider, _) {
                      final pendientes = _listarPendientes(provider);
                      if (pendientes.isEmpty) return const SizedBox.shrink();
                      return Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: PendientesChipBoton(
                          cantidad: pendientes.length,
                          onTap: () => mostrarSheetPendientes(
                            context: context,
                            obtenerPendientes: () => _listarPendientes(
                              Provider.of<CitasProvider>(
                                context,
                                listen: false,
                              ),
                            ),
                            onAccion: _aplicarAccionPendiente,
                          ),
                        ),
                      );
                    },
                  )
                : null,
          ),
          AgendaSelectorEscalaBar(
            vista: _vista,
            incluirFinde: _incluirFinde,
            onVistaChanged: (vista) => setState(() => _vista = vista),
            onIncluirFindeChanged: (valor) =>
                setState(() => _incluirFinde = valor),
          ),
          if (_modoAviso == AgendaModoPendientes.panel)
            Consumer<CitasProvider>(
              builder: (_, provider, _) => PendientesDesplegableBar(
                pendientes: _listarPendientes(provider),
                onAccion: _aplicarAccionPendiente,
              ),
            ),
          Expanded(
            child: Consumer<CitasProvider>(
              builder: (_, provider, _) {
                final citasVisibles = _listarCitasVisibles(provider);
                return switch (_vista) {
                  AgendaVistaCalendario.mes => CalendarioMesView(
                      diaSeleccionado: _fechaActiva,
                      citas: citasVisibles,
                      onDiaSeleccionado: (dia) =>
                          setState(() => _fechaActiva = dia),
                      onAbrirDia: _saltarADia,
                      onCitaTap: _mostrarDetalle,
                    ),
                  AgendaVistaCalendario.semana => CalendarioSemanaView(
                      lunesSemana: AgendaFechaUtils.inicioSemana(_fechaActiva),
                      mostrarFinDeSemana: _incluirFinde,
                      citas: citasVisibles,
                      onDiaTap: _saltarADia,
                      onCitaTap: _mostrarDetalle,
                    ),
                  AgendaVistaCalendario.dia => CalendarioDiaView(
                      dia: _fechaActiva,
                      citas: citasVisibles,
                      onCitaTap: _mostrarDetalle,
                    ),
                };
              },
            ),
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // LÓGICA DE FECHAS, PROVIDER Y ACCIONES
  // ===========================================================================

  bool _estaEnRespaldo(CitasProvider provider) =>
      provider.citas.isEmpty && provider.pendientesAnteriores.isEmpty;

  List<ModelCitaCalendario> _listarCitasVisibles(CitasProvider provider) {
    final fuente = _estaEnRespaldo(provider) ? _citasRespaldo : provider.citas;
    return fuente
        .where((c) => c.estado != EstadoCitaCalendario.cancelada)
        .toList();
  }

  List<ModelCitaCalendario> _listarPendientes(CitasProvider provider) {
    final lista = _estaEnRespaldo(provider)
        ? _citasRespaldo.where((c) => c.esPendienteAnterior).toList()
        : [...provider.pendientesAnteriores];
    lista.sort((a, b) => a.inicio.compareTo(b.inicio));
    return lista;
  }

  void _desplazarPeriodo(int paso) {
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
    Provider.of<CitasProvider>(context, listen: false).cargarMes(_fechaActiva);
  }

  void _volverAHoy() {
    final ahora = DateTime.now();
    setState(() {
      _fechaActiva = DateTime(ahora.year, ahora.month, ahora.day);
    });
    Provider.of<CitasProvider>(context, listen: false).cargarMes(_fechaActiva);
  }

  void _saltarADia(DateTime dia) {
    setState(() {
      _fechaActiva = DateTime(dia.year, dia.month, dia.day);
      _vista = AgendaVistaCalendario.dia;
    });
    Provider.of<CitasProvider>(context, listen: false).cargarMes(_fechaActiva);
  }

  Future<void> _guardarEstado(
    int citaId,
    EstadoCitaCalendario nuevoEstado,
  ) async {
    final provider = Provider.of<CitasProvider>(context, listen: false);

    if (_estaEnRespaldo(provider)) {
      setState(() {
        final i = _citasRespaldo.indexWhere((c) => c.id == citaId);
        if (i != -1) {
          _citasRespaldo[i] = _citasRespaldo[i].copyWith(estado: nuevoEstado);
        }
      });
      return;
    }

    await provider.cambiarEstado(citaId, nuevoEstado);
  }

  void _mostrarDetalle(ModelCitaCalendario cita) {
    mostrarDetalleCitaSheet(
      context: context,
      cita: cita,
      onCambiarEstado: (estado) => _guardarEstado(cita.id, estado),
      onReprogramar: () =>
          _avisarPendienteDeIssue('Reprogramar ${cita.clienteNombre}'),
      onEditar: () => _avisarPendienteDeIssue('Editar cita'),
    );
  }

  void _aplicarAccionPendiente(
    ModelCitaCalendario cita,
    AccionPendiente accion,
  ) {
    switch (accion) {
      case AccionPendiente.reprogramar:
        _avisarPendienteDeIssue('Reprogramar ${cita.clienteNombre}');
      case AccionPendiente.realizada:
        _guardarEstado(cita.id, EstadoCitaCalendario.terminadaSinCobrar);
      case AccionPendiente.cancelar:
        _guardarEstado(cita.id, EstadoCitaCalendario.cancelada);
    }
  }

  void _avisarPendienteDeIssue(String texto) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$texto (Issue #9)'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  String _etiquetaPeriodo() {
    if (_vista == AgendaVistaCalendario.mes) {
      return '${AgendaFechaUtils.mesesLargos[_fechaActiva.month - 1]} ${_fechaActiva.year}';
    }
    if (_vista == AgendaVistaCalendario.dia) {
      return '${AgendaFechaUtils.diaCortoConMes(_fechaActiva)} ${_fechaActiva.year}';
    }

    final lunes = AgendaFechaUtils.inicioSemana(_fechaActiva);
    final cierre = lunes.add(Duration(days: _incluirFinde ? 6 : 4));
    final mesLunes = AgendaFechaUtils.mesesCortos[lunes.month - 1];
    final mesCierre = AgendaFechaUtils.mesesCortos[cierre.month - 1];

    return lunes.month == cierre.month
        ? '${lunes.day} – ${cierre.day} $mesLunes'
        : '${lunes.day} $mesLunes – ${cierre.day} $mesCierre';
  }
}