import 'package:brote/models/models.dart';
import 'package:brote/providers/citas_provider.dart';
import 'package:brote/providers/clientes_provider.dart';
import 'package:brote/providers/herramientas_provider.dart';
import 'package:brote/providers/tareas_provider.dart';
import 'package:brote/theme/theme.dart';
import 'package:brote/widgets/agenda/agenda_fecha_utils.dart';
import 'package:brote/widgets/citas/cita_ayudantes_section.dart';
import 'package:brote/widgets/citas/cita_cliente_tareas_section.dart';
import 'package:brote/widgets/citas/cita_herramientas_section.dart';
import 'package:brote/widgets/citas/cita_horario_section.dart';
import 'package:brote/widgets/citas/cita_total_bar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class CitaFormScreen extends StatefulWidget {
  const CitaFormScreen({super.key});

  @override
  State<CitaFormScreen> createState() => _CitaFormScreenState();
}

class _CitaFormScreenState extends State<CitaFormScreen> {
  final _notasCtrl = TextEditingController();
  final _precioRestosCtrl = TextEditingController();
  final _totalCtrl = TextEditingController();

  bool _inicializado = false;
  bool _cargandoEdicion = false;
  bool _guardando = false;
  bool _totalEditadoManual = false;

  int? _citaIdEdicion;
  ModelCliente? _clienteSeleccionado;
  final Set<int> _tareasIds = {};
  final Set<int> _herramientaIds = {};

  final List<CitaJornada> _jornadas = [];
  bool _llevarRestos = false;
  bool _llevaAyudantes = false;

  bool get _esEdicion => _citaIdEdicion != null;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_inicializado) return;
    _inicializado = true;

    final arg = ModalRoute.of(context)?.settings.arguments;
    if (arg is int) {
      _citaIdEdicion = arg;
      _cargandoEdicion = true;
      _cargarDatosEdicion(arg);
      return;
    }

    final inicio = arg is DateTime
        ? arg
        : DateTime(
            DateTime.now().year,
            DateTime.now().month,
            DateTime.now().day,
            9,
            0,
          );
    _jornadas.add(CitaJornada(fechaInicio: inicio, duracionMin: 60));
  }

  Future<void> _cargarDatosEdicion(int citaId) async {
    final citasProv = Provider.of<CitasProvider>(context, listen: false);
    final clientesProv = Provider.of<ClientesProvider>(context, listen: false);

    final datos = await citasProv.obtenerCitaParaEdicion(citaId);
    if (!mounted) return;

    if (datos == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se encontró la cita a editar.')),
      );
      Navigator.of(context).pop();
      return;
    }

    final duracionMin = datos.fechaFin.difference(datos.fechaInicio).inMinutes;

    setState(() {
      _clienteSeleccionado = _buscarCliente(
        clientesProv.clientes,
        datos.clienteId,
      );
      _tareasIds
        ..clear()
        ..addAll(datos.tareas.map((t) => t.tareaId));
      _herramientaIds
        ..clear()
        ..addAll(datos.herramientaIds);
      _jornadas
        ..clear()
        ..add(
          CitaJornada(
            fechaInicio: datos.fechaInicio,
            duracionMin: duracionMin >= 15 ? duracionMin : 60,
          ),
        );
      _llevarRestos = datos.llevarRestos;
      _precioRestosCtrl.text =
          datos.precioRestos != null && datos.precioRestos! > 0
              ? AgendaFechaUtils.formatearNumero(datos.precioRestos!)
              : '';
      _notasCtrl.text = datos.notas ?? '';
      if (datos.importeFinal != null && datos.importeFinal! > 0) {
        _totalCtrl.text = AgendaFechaUtils.formatearNumero(datos.importeFinal!);
        _totalEditadoManual = true;
      }
      _cargandoEdicion = false;
    });
  }

  ModelCliente? _buscarCliente(List<ModelCliente> clientes, int clienteId) {
    for (final c in clientes) {
      if (c.id == clienteId) return c;
    }
    return null;
  }

  @override
  void dispose() {
    _notasCtrl.dispose();
    _precioRestosCtrl.dispose();
    _totalCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final clientes = context.watch<ClientesProvider>().clientes;
    final tareas = context.watch<TareasProvider>().tareas;
    final herramientas = context.watch<HerramientasProvider>().herramientas;

    return Scaffold(
      appBar: AppBar(
        title: Text(_esEdicion ? 'Editar cita' : 'Nueva cita'),
        actions: [
          if (_esEdicion && !_cargandoEdicion)
            IconButton(
              tooltip: 'Eliminar cita',
              onPressed: _guardando ? null : _confirmarEliminar,
              icon: const Icon(
                Icons.delete_outline,
                color: AppColors.estadoPeligro,
              ),
            ),
        ],
      ),
      body: _cargandoEdicion
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
              children: [
                CitaClienteTareasSection(
                  clientes: clientes,
                  catalogoTareas: tareas,
                  clienteSeleccionado: _clienteSeleccionado,
                  tareasSeleccionadasIds: _tareasIds,
                  onClienteChanged: (cliente) =>
                      _seleccionarCliente(cliente, tareas),
                  onToggleTarea: (tareaId) => _toggleTarea(tareaId, tareas),
                ),
                const Divider(height: 28),
                CitaHorarioSection(
                  jornadas: _jornadas,
                  onJornadaChanged: (index, nueva) {
                    setState(() => _jornadas[index] = nueva);
                  },
                  onAgregarJornada: _agregarJornada,
                  onEliminarJornada: (index) {
                    if (_jornadas.length <= 1) return;
                    setState(() => _jornadas.removeAt(index));
                  },
                ),
                const Divider(height: 28),
                CitaHerramientasSection(
                  herramientas: herramientas,
                  herramientaIdsSeleccionadas: _herramientaIds,
                  llevarRestos: _llevarRestos,
                  precioRestosCtrl: _precioRestosCtrl,
                  onToggleHerramienta: _toggleHerramienta,
                  onLlevarRestosChanged: (activo) {
                    setState(() => _llevarRestos = activo);
                    _recalcularTotalSiAuto(tareas);
                  },
                  onPrecioRestosChanged: () => _recalcularTotalSiAuto(tareas),
                ),
                const Divider(height: 28),
                CitaAyudantesSection(
                  llevaAyudantes: _llevaAyudantes,
                  onChanged: (v) => setState(() => _llevaAyudantes = v),
                ),
                const Divider(height: 28),
                Text(
                  '5. NOTAS DE LA VISITA',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _notasCtrl,
                  maxLines: 3,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    hintText: 'Ej. Traer bolsas grandes, avisar 10 min antes...',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
      bottomNavigationBar: _cargandoEdicion
          ? null
          : CitaTotalBar(
              totalCtrl: _totalCtrl,
              resumenCobro: _construirResumenCobro(),
              onTotalChanged: () => _totalEditadoManual = true,
              guardando: _guardando,
              onGuardar: () => _guardarCita(tareas),
            ),
    );
  }

  // ===========================================================================
  // LÓGICA DE SELECCIÓN, JORNADAS, CÁLCULO, GUARDADO Y BORRADO
  // ===========================================================================

  Future<void> _confirmarEliminar() async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar cita'),
        content: Text(
          '¿Seguro que quieres eliminar esta cita'
          '${_clienteSeleccionado != null ? ' de ${_clienteSeleccionado!.nombre}' : ''}?',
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

    if (confirmar != true || !mounted) return;

    setState(() => _guardando = true);
    try {
      await Provider.of<CitasProvider>(context, listen: false)
          .eliminarCita(_citaIdEdicion!);
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } finally {
      if (mounted) {
        setState(() => _guardando = false);
      }
    }
  }

  void _agregarJornada() {
    final ultima = _jornadas.last;
    setState(() {
      _jornadas.add(
        CitaJornada(
          fechaInicio: ultima.fechaInicio.add(const Duration(days: 1)),
          duracionMin: ultima.duracionMin,
        ),
      );
    });
  }

  void _seleccionarCliente(ModelCliente cliente, List<ModelTarea> catalogo) {
    setState(() {
      _clienteSeleccionado = cliente;
      _tareasIds.clear();
      _herramientaIds.clear();
      _llevarRestos = false;
      _precioRestosCtrl.clear();
      _totalEditadoManual = false;

      if (cliente.rutinarias.length == 1) {
        final tareaId = cliente.rutinarias.first.tareaId;
        _tareasIds.add(tareaId);
        _aplicarDatosDeTareas(catalogo);
      }
    });
    _recalcularTotalSiAuto(catalogo);
  }

  void _toggleTarea(int tareaId, List<ModelTarea> catalogo) {
    setState(() {
      if (_tareasIds.contains(tareaId)) {
        _tareasIds.remove(tareaId);
      } else {
        _tareasIds.add(tareaId);
        _aplicarDatosDeTareas(catalogo);
      }
    });
    _recalcularTotalSiAuto(catalogo);
  }

  void _aplicarDatosDeTareas(List<ModelTarea> catalogo) {
    final mapa = {for (final t in catalogo) t.id: t};
    int duracionTotal = 0;
    bool requiereRestos = _llevarRestos;
    double? precioRestosSugerido;

    for (final id in _tareasIds) {
      final t = mapa[id];
      if (t == null) continue;

      final rutina = _buscarRutina(id);
      duracionTotal += rutina?.duracionMin ?? t.duracionMin;
      _herramientaIds.addAll(t.herramientaIds);

      if (t.llevarRestos) {
        requiereRestos = true;
        if (t.precioRestos != null && t.precioRestos! > 0) {
          precioRestosSugerido ??= t.precioRestos;
        }
      }
    }

    if (duracionTotal > 0 && _jornadas.length == 1) {
      _jornadas[0] = _jornadas[0].copyWith(duracionMin: duracionTotal);
    }
    _llevarRestos = requiereRestos;
    if (_llevarRestos &&
        _precioRestosCtrl.text.trim().isEmpty &&
        precioRestosSugerido != null) {
      _precioRestosCtrl.text =
          AgendaFechaUtils.formatearNumero(precioRestosSugerido);
    }
  }

  void _toggleHerramienta(int herramientaId) {
    setState(() {
      if (_herramientaIds.contains(herramientaId)) {
        _herramientaIds.remove(herramientaId);
      } else {
        _herramientaIds.add(herramientaId);
      }
    });
  }

  ModelRutinaCliente? _buscarRutina(int tareaId) {
    final rutinarias = _clienteSeleccionado?.rutinarias;
    if (rutinarias == null) return null;
    for (final r in rutinarias) {
      if (r.tareaId == tareaId) return r;
    }
    return null;
  }

  double? _parsearDouble(String texto) {
    final limpio = texto.trim().replaceAll(',', '.');
    if (limpio.isEmpty) return null;
    return double.tryParse(limpio);
  }

  double _precioTarea(ModelTarea tarea) {
    final rutina = _buscarRutina(tarea.id);
    return rutina?.precioAcordado ??
        tarea.precioTotalDefecto ??
        tarea.tarifaDefecto ??
        0.0;
  }

  void _recalcularTotalSiAuto(List<ModelTarea> catalogo) {
    if (_totalEditadoManual) return;

    final mapa = {for (final t in catalogo) t.id: t};
    double suma = 0.0;
    for (final id in _tareasIds) {
      final t = mapa[id];
      if (t != null) suma += _precioTarea(t);
    }
    if (_llevarRestos) {
      suma += _parsearDouble(_precioRestosCtrl.text) ?? 0.0;
    }

    _totalCtrl.text =
        suma > 0 ? AgendaFechaUtils.formatearNumero(suma) : '';
  }

  String _construirResumenCobro() {
    final partes = <String>[];
    if (_tareasIds.isEmpty) {
      partes.add('Sin tareas');
    } else {
      partes.add(
        _tareasIds.length == 1 ? '1 tarea' : '${_tareasIds.length} tareas',
      );
    }
    if (_jornadas.length > 1) {
      final horasTotales =
          _jornadas.fold<int>(0, (acc, j) => acc + j.duracionMin) / 60.0;
      partes.add(
        '${_jornadas.length} jornadas (${AgendaFechaUtils.formatearHoras(horasTotales)})',
      );
    } else if (_llevarRestos) {
      partes.add('restos');
    }
    return partes.join(' · ');
  }

  Future<void> _guardarCita(List<ModelTarea> catalogo) async {
    if (_clienteSeleccionado == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecciona un cliente antes de guardar.')),
      );
      return;
    }

    setState(() => _guardando = true);

    try {
      final mapa = {for (final t in catalogo) t.id: t};
      final tareasConPrecio = _tareasIds
          .map((id) => mapa[id])
          .whereType<ModelTarea>()
          .map(
            (t) => ModelCitaTareaInput(
              tareaId: t.id,
              nombreGuardado: t.nombre,
              precioGuardado: _precioTarea(t) > 0 ? _precioTarea(t) : null,
            ),
          )
          .toList();

      final tareasSinPrecio = tareasConPrecio
          .map((t) => t.copyWith(precioGuardado: 0))
          .toList();

      final notasBase = _notasCtrl.text.trim();
      final totalJornadas = _jornadas.length;
      final citasAGuardar = <ModelNuevaCita>[];

      for (int i = 0; i < totalJornadas; i++) {
        final j = _jornadas[i];
        final esUltima = i == totalJornadas - 1;

        String? notaFinal = notasBase.isEmpty ? null : notasBase;
        if (totalJornadas > 1) {
          final etiqueta = esUltima
              ? 'Jornada ${i + 1}/$totalJornadas'
              : 'Jornada ${i + 1}/$totalJornadas (cobro al finalizar)';
          notaFinal = notaFinal == null ? etiqueta : '$etiqueta · $notaFinal';
        }

        citasAGuardar.add(
          ModelNuevaCita(
            clienteId: _clienteSeleccionado!.id,
            fechaInicio: j.fechaInicio,
            fechaFin: j.fechaFin,
            llevarRestos: _llevarRestos,
            precioRestos: esUltima && _llevarRestos
                ? _parsearDouble(_precioRestosCtrl.text)
                : null,
            importeFinal: esUltima ? _parsearDouble(_totalCtrl.text) : 0,
            notas: notaFinal,
            tareas: esUltima ? tareasConPrecio : tareasSinPrecio,
            herramientaIds: _herramientaIds.toList(),
          ),
        );
      }

      final citasProv = Provider.of<CitasProvider>(context, listen: false);
      if (_esEdicion) {
        await citasProv.editarCita(_citaIdEdicion!, citasAGuardar.first);
        if (citasAGuardar.length > 1) {
          await citasProv.agregarCitas(citasAGuardar.sublist(1));
        }
      } else {
        await citasProv.agregarCitas(citasAGuardar);
      }

      if (!mounted) return;
      Navigator.of(context).pop(true);
    } finally {
      if (mounted) {
        setState(() => _guardando = false);
      }
    }
  }
}