import 'package:brote/models/cita_calendario.dart';
import 'package:brote/providers/citas_provider.dart';
import 'package:brote/widgets/agenda/calendario_dia_view.dart';
import 'package:brote/widgets/agenda/calendario_mes_view.dart';
import 'package:brote/widgets/agenda/calendario_semana_view.dart';
import 'package:brote/widgets/agenda/cita_detalle_sheet.dart';
import 'package:brote/widgets/agenda/pendientes_panel.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

enum _ModoPendientes { panel, botonArriba }

enum _VistaCalendario { mes, semana, dia }

class AgendaScreen extends StatefulWidget {
  const AgendaScreen({super.key});

  @override
  State<AgendaScreen> createState() => _AgendaScreenState();
}

class _AgendaScreenState extends State<AgendaScreen> {
  static const _mesesCortos = [
    'Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun',
    'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic',
  ];

  static const _mesesLargos = [
    'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
    'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre',
  ];

  late DateTime _fechaActiva;
  late List<CitaCalendario> _citasRespaldo;
  _VistaCalendario _vista = _VistaCalendario.semana;
  _ModoPendientes _modoAviso = _ModoPendientes.panel;
  bool _incluirFinde = false;

  @override
  void initState() {
    super.initState();
    final ahora = DateTime.now();
    _fechaActiva = DateTime(ahora.year, ahora.month, ahora.day);
    _citasRespaldo = CitaCalendario.generarCitasPrueba();
  }

  // ===========================================================================
  // COMPOSICIÓN PRINCIPAL
  // ===========================================================================

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CitasProvider>();
    final enRespaldo = _estaEnRespaldo(provider);
    final pendientes = _listarPendientes(provider);
    final citasVisibles = (enRespaldo ? _citasRespaldo : provider.citas)
        .where((c) => c.estado != EstadoCitaCalendario.cancelada)
        .toList();

    return Scaffold(
      body: Column(
        children: [
          _buildSelectorModoAviso(),
          _buildCabeceraFecha(pendientes),
          _buildSelectorEscala(),
          if (_modoAviso == _ModoPendientes.panel)
            PendientesDesplegableBar(
              pendientes: pendientes,
              onAccion: _aplicarAccionPendiente,
            ),
          Expanded(
            child: _buildCalendario(citasVisibles),
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // BLOQUES VISUALES DE LA PANTALLA
  // ===========================================================================

  Widget _buildSelectorModoAviso() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 6, 12, 2),
      child: SizedBox(
        width: double.infinity,
        child: SegmentedButton<_ModoPendientes>(
          showSelectedIcon: false,
          style: const ButtonStyle(
            visualDensity: VisualDensity.compact,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          segments: const [
            ButtonSegment(
              value: _ModoPendientes.panel,
              label: Text('Panel desplegable'),
            ),
            ButtonSegment(
              value: _ModoPendientes.botonArriba,
              label: Text('Botón arriba'),
            ),
          ],
          selected: {_modoAviso},
          onSelectionChanged: (sel) => setState(() => _modoAviso = sel.first),
        ),
      ),
    );
  }

  Widget _buildCabeceraFecha(List<CitaCalendario> pendientes) {
    final mostrarBotonPendientes =
        _modoAviso == _ModoPendientes.botonArriba && pendientes.isNotEmpty;

    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 2, 12, 2),
      child: Row(
        children: [
          IconButton(
            onPressed: () => _desplazarPeriodo(-1),
            icon: const Icon(Icons.chevron_left),
            visualDensity: VisualDensity.compact,
            tooltip: 'Anterior',
          ),
          Expanded(
            child: GestureDetector(
              onTap: _volverAHoy,
              child: Text(
                _etiquetaPeriodo(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          ),
          IconButton(
            onPressed: () => _desplazarPeriodo(1),
            icon: const Icon(Icons.chevron_right),
            visualDensity: VisualDensity.compact,
            tooltip: 'Siguiente',
          ),
          if (mostrarBotonPendientes) ...[
            PendientesChipBoton(
              cantidad: pendientes.length,
              onTap: () => mostrarSheetPendientes(
                context: context,
                obtenerPendientes: () =>
                    _listarPendientes(context.read<CitasProvider>()),
                onAccion: _aplicarAccionPendiente,
              ),
            ),
            const SizedBox(width: 6),
          ],
          TextButton(
            onPressed: _volverAHoy,
            style: TextButton.styleFrom(
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Text('Hoy'),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectorEscala() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 2, 12, 6),
      child: Row(
        children: [
          Expanded(
            child: SegmentedButton<_VistaCalendario>(
              showSelectedIcon: false,
              style: const ButtonStyle(
                visualDensity: VisualDensity.compact,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              segments: const [
                ButtonSegment(value: _VistaCalendario.mes, label: Text('Mes')),
                ButtonSegment(
                  value: _VistaCalendario.semana,
                  label: Text('Semana'),
                ),
                ButtonSegment(value: _VistaCalendario.dia, label: Text('Día')),
              ],
              selected: {_vista},
              onSelectionChanged: (sel) => setState(() => _vista = sel.first),
            ),
          ),
          if (_vista == _VistaCalendario.semana) ...[
            const SizedBox(width: 8),
            SegmentedButton<bool>(
              showSelectedIcon: false,
              style: const ButtonStyle(
                visualDensity: VisualDensity.compact,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              segments: const [
                ButtonSegment(value: false, label: Text('L-V')),
                ButtonSegment(value: true, label: Text('L-D')),
              ],
              selected: {_incluirFinde},
              onSelectionChanged: (sel) =>
                  setState(() => _incluirFinde = sel.first),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCalendario(List<CitaCalendario> citasVisibles) {
    return switch (_vista) {
      _VistaCalendario.mes => CalendarioMesView(
          diaSeleccionado: _fechaActiva,
          citas: citasVisibles,
          onDiaSeleccionado: (dia) => setState(() => _fechaActiva = dia),
          onAbrirDia: _saltarADia,
          onCitaTap: _mostrarDetalle,
        ),
      _VistaCalendario.semana => CalendarioSemanaView(
          lunesSemana: _inicioSemana,
          mostrarFinDeSemana: _incluirFinde,
          citas: citasVisibles,
          onDiaTap: _saltarADia,
          onCitaTap: _mostrarDetalle,
        ),
      _VistaCalendario.dia => CalendarioDiaView(
          dia: _fechaActiva,
          citas: citasVisibles,
          onCitaTap: _mostrarDetalle,
        ),
    };
  }

  // ===========================================================================
  // LÓGICA DE FECHAS, PROVIDER Y ACCIONES
  // ===========================================================================

  DateTime get _inicioSemana =>
      _fechaActiva.subtract(Duration(days: _fechaActiva.weekday - 1));

  bool _estaEnRespaldo(CitasProvider provider) =>
      provider.citas.isEmpty && provider.pendientesAnteriores.isEmpty;

  List<CitaCalendario> _listarPendientes(CitasProvider provider) {
    final lista = _estaEnRespaldo(provider)
        ? _citasRespaldo.where((c) => c.esPendienteAnterior).toList()
        : [...provider.pendientesAnteriores];
    lista.sort((a, b) => a.inicio.compareTo(b.inicio));
    return lista;
  }

  void _desplazarPeriodo(int paso) {
    setState(() {
      switch (_vista) {
        case _VistaCalendario.mes:
          _fechaActiva =
              DateTime(_fechaActiva.year, _fechaActiva.month + paso, 1);
        case _VistaCalendario.semana:
          _fechaActiva = _fechaActiva.add(Duration(days: paso * 7));
        case _VistaCalendario.dia:
          _fechaActiva = _fechaActiva.add(Duration(days: paso));
      }
    });
    context.read<CitasProvider>().cargarMes(_fechaActiva);
  }

  void _volverAHoy() {
    final ahora = DateTime.now();
    setState(() {
      _fechaActiva = DateTime(ahora.year, ahora.month, ahora.day);
    });
    context.read<CitasProvider>().cargarMes(_fechaActiva);
  }

  void _saltarADia(DateTime dia) {
    setState(() {
      _fechaActiva = DateTime(dia.year, dia.month, dia.day);
      _vista = _VistaCalendario.dia;
    });
    context.read<CitasProvider>().cargarMes(_fechaActiva);
  }

  Future<void> _guardarEstado(
    int citaId,
    EstadoCitaCalendario nuevoEstado,
  ) async {
    final provider = context.read<CitasProvider>();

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

  void _mostrarDetalle(CitaCalendario cita) {
    mostrarDetalleCitaSheet(
      context: context,
      cita: cita,
      onCambiarEstado: (estado) => _guardarEstado(cita.id, estado),
      onReprogramar: () => _avisarPendienteDeIssue('Reprogramar ${cita.clienteNombre}'),
      onEditar: () => _avisarPendienteDeIssue('Editar cita'),
    );
  }

  void _aplicarAccionPendiente(CitaCalendario cita, AccionPendiente accion) {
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
    if (_vista == _VistaCalendario.mes) {
      return '${_mesesLargos[_fechaActiva.month - 1]} ${_fechaActiva.year}';
    }
    if (_vista == _VistaCalendario.dia) {
      return '${_fechaActiva.day} ${_mesesCortos[_fechaActiva.month - 1]} ${_fechaActiva.year}';
    }

    final lunes = _inicioSemana;
    final cierre = lunes.add(Duration(days: _incluirFinde ? 6 : 4));
    final mesLunes = _mesesCortos[lunes.month - 1];
    final mesCierre = _mesesCortos[cierre.month - 1];

    return lunes.month == cierre.month
        ? '${lunes.day} – ${cierre.day} $mesLunes'
        : '${lunes.day} $mesLunes – ${cierre.day} $mesCierre';
  }
}