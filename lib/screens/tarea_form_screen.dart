import 'package:brote/data/enums.dart';
import 'package:brote/models/tarea_con_herramientas.dart';
import 'package:brote/providers/herramientas_provider.dart';
import 'package:brote/providers/tareas_provider.dart';
import 'package:brote/widgets/tareas/tarea_cobro_section.dart';
import 'package:brote/widgets/tareas/tarea_herramientas_section.dart';
import 'package:brote/widgets/tareas/tarea_identidad_section.dart';
import 'package:brote/widgets/tareas/tarea_preview_chip.dart';
import 'package:brote/widgets/tareas/tarea_total_bar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class TareaFormScreen extends StatefulWidget {
  final TareaConHerramientas? tareaExistente;

  const TareaFormScreen({super.key, this.tareaExistente});

  @override
  State<TareaFormScreen> createState() => _TareaFormScreenState();
}

class _TareaFormScreenState extends State<TareaFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nombreCtrl;
  late final TextEditingController _tarifaCtrl;
  late final TextEditingController _duracionHorasCtrl;
  late final TextEditingController _unidadesCtrl;
  late final TextEditingController _restosCtrl;
  late final TextEditingController _totalCtrl;

  late String _icono;
  late int _color;
  late TipoCobro _tipoCobro;
  late bool _llevarRestos;
  late Set<int> _herramientasSeleccionadas;

  bool _herramientasEditadasManualmente = false;
  bool _totalEditadoManualmente = false;

  bool get _esEdicion => widget.tareaExistente != null;

  @override
  void initState() {
    super.initState();
    final t = widget.tareaExistente?.tarea;

    _nombreCtrl = TextEditingController(text: t?.nombre ?? '');
    _icono = t?.icono ?? TareaIdentidadSection.iconos.first;
    _color = t?.color ?? TareaIdentidadSection.colores.first;
    _tipoCobro = t?.tipoCobro ?? TipoCobro.horas;
    _llevarRestos = t?.llevarRestos ?? false;

    final tarifaInicial = t?.tarifaDefecto ?? 25;
    final restosInicial = t?.precioRestos ?? 15;
    final totalInicial = t?.precioTotalDefecto ?? 50;

    int unidadesIniciales = 1;
    if (t != null && t.tipoCobro == TipoCobro.unidad && tarifaInicial > 0) {
      final base = totalInicial - (t.llevarRestos ? restosInicial : 0);
      final calculadas = (base / tarifaInicial).round();
      if (calculadas >= 1) unidadesIniciales = calculadas;
    }

    _tarifaCtrl = TextEditingController(text: _fmt(tarifaInicial));
    _duracionHorasCtrl = TextEditingController(
      text: _fmt((t?.duracionMin ?? 120) / 60),
    );
    _unidadesCtrl = TextEditingController(text: '$unidadesIniciales');
    _restosCtrl = TextEditingController(text: _fmt(restosInicial));
    _totalCtrl = TextEditingController(text: _fmt(totalInicial));

    _herramientasSeleccionadas = {
      ...?widget.tareaExistente?.herramientaIds,
    };

    if (_esEdicion) {
      _herramientasEditadasManualmente = true;
      _totalEditadoManualmente = true;
    } else {
      _recalcularTotal();
    }
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _tarifaCtrl.dispose();
    _duracionHorasCtrl.dispose();
    _unidadesCtrl.dispose();
    _restosCtrl.dispose();
    _totalCtrl.dispose();
    super.dispose();
  }

  String _fmt(double v) =>
      v % 1 == 0 ? v.toStringAsFixed(0) : v.toStringAsFixed(2);

  double _leerNum(TextEditingController ctrl, [double fallback = 0]) {
    return double.tryParse(ctrl.text.trim().replaceAll(',', '.')) ?? fallback;
  }

  void _recalcularTotal() {
    if (_totalEditadoManualmente) return;

    final tarifa = _leerNum(_tarifaCtrl);
    final horas = _leerNum(_duracionHorasCtrl, 1);
    final unidades = _leerNum(_unidadesCtrl, 1);
    final restos = _llevarRestos ? _leerNum(_restosCtrl) : 0.0;

    final double base;
    switch (_tipoCobro) {
      case TipoCobro.horas:
        base = tarifa * horas;
      case TipoCobro.cerrado:
        base = tarifa;
      case TipoCobro.unidad:
        base = tarifa * unidades;
    }

    _totalCtrl.text = _fmt(base + restos);
  }

  String get _resumenCobro {
    if (_totalEditadoManualmente) return 'Editado manualmente';

    final tarifa = _leerNum(_tarifaCtrl);
    final horas = _leerNum(_duracionHorasCtrl, 1);
    final unidades = _leerNum(_unidadesCtrl, 1);
    final restos = _llevarRestos ? _leerNum(_restosCtrl) : 0.0;
    final textoRestos = restos > 0 ? ' + ${_fmt(restos)} € restos' : '';

    switch (_tipoCobro) {
      case TipoCobro.horas:
        return '${_fmt(horas)}h × ${_fmt(tarifa)} €/h$textoRestos';
      case TipoCobro.cerrado:
        return 'Precio cerrado$textoRestos';
      case TipoCobro.unidad:
        final sufijo = unidades == 1 ? 'ud' : 'uds';
        return '${_fmt(unidades)} $sufijo × ${_fmt(tarifa)} €/$sufijo$textoRestos';
    }
  }

  void _sugerirHerramientasPorNombre(String texto) {
    if (_herramientasEditadasManualmente) return;
    final lower = texto.toLowerCase();
    final todas = context.read<HerramientasProvider>().herramientas;
    final sugeridas = <int>{};

    bool contiene(List<String> palabras) => palabras.any(lower.contains);

    for (final h in todas) {
      final hLower = h.nombre.toLowerCase();
      if (contiene(['césped', 'cesped', 'hierba', 'desbroce', 'desbrozar'])) {
        if (hLower.contains('cortacésped') ||
            hLower.contains('cortacesped') ||
            hLower.contains('desbrozadora') ||
            hLower.contains('sopladora')) {
          sugeridas.add(h.id);
        }
      }
      if (contiene(['poda', 'podar', 'seto', 'parra', 'árbol', 'arbol'])) {
        if (hLower.contains('tijera') ||
            hLower.contains('cortasetos') ||
            hLower.contains('motosierra') ||
            hLower.contains('escalera')) {
          sugeridas.add(h.id);
        }
      }
      if (_llevarRestos && hLower.contains('remolque')) {
        sugeridas.add(h.id);
      }
    }

    setState(() => _herramientasSeleccionadas = sugeridas);
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;

    final tarifa = _leerNum(_tarifaCtrl);
    final horas = _leerNum(_duracionHorasCtrl, 1);
    final restos = _leerNum(_restosCtrl);
    final total = _leerNum(_totalCtrl);

    final provider = context.read<TareasProvider>();

    if (_esEdicion) {
      await provider.editarTarea(
        id: widget.tareaExistente!.tarea.id,
        nombre: _nombreCtrl.text,
        icono: _icono,
        color: _color,
        tipoCobro: _tipoCobro,
        tarifaDefecto: tarifa,
        duracionMin: (horas * 60).round(),
        llevarRestos: _llevarRestos,
        precioRestos: _llevarRestos ? restos : 0,
        precioTotalDefecto: total,
        herramientaIds: _herramientasSeleccionadas.toList(),
      );
    } else {
      await provider.agregarTarea(
        nombre: _nombreCtrl.text,
        icono: _icono,
        color: _color,
        tipoCobro: _tipoCobro,
        tarifaDefecto: tarifa,
        duracionMin: (horas * 60).round(),
        llevarRestos: _llevarRestos,
        precioRestos: _llevarRestos ? restos : 0,
        precioTotalDefecto: total,
        herramientaIds: _herramientasSeleccionadas.toList(),
      );
    }

    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final secciones = <Widget>[
      TareaPreviewChip(
        icono: _icono,
        color: _color,
        nombre: _nombreCtrl.text,
      ),
      const SizedBox(height: 20),
      TareaIdentidadSection(
        nombreCtrl: _nombreCtrl,
        onNombreChanged: (v) {
          setState(() {});
          _sugerirHerramientasPorNombre(v);
        },
        iconoSeleccionado: _icono,
        onIconoChanged: (ic) => setState(() => _icono = ic),
        colorSeleccionado: _color,
        onColorChanged: (c) => setState(() => _color = c),
      ),
      const Divider(height: 32),
      TareaCobroSection(
        tipoCobro: _tipoCobro,
        onTipoCobroChanged: (nuevo) {
          setState(() {
            _tipoCobro = nuevo;
            _totalEditadoManualmente = false;
            _recalcularTotal();
          });
        },
        duracionHorasCtrl: _duracionHorasCtrl,
        tarifaCtrl: _tarifaCtrl,
        unidadesCtrl: _unidadesCtrl,
        llevarRestos: _llevarRestos,
        onLlevarRestosChanged: (v) {
          setState(() {
            _llevarRestos = v;
            _totalEditadoManualmente = false;
            _recalcularTotal();
          });
          _sugerirHerramientasPorNombre(_nombreCtrl.text);
        },
        restosCtrl: _restosCtrl,
        onValoresChanged: () {
          _totalEditadoManualmente = false;
          setState(_recalcularTotal);
        },
      ),
      const Divider(height: 32),
      TareaHerramientasSection(
        seleccionadas: _herramientasSeleccionadas,
        onSelectionChanged: (nuevas) {
          setState(() {
            _herramientasEditadasManualmente = true;
            _herramientasSeleccionadas = nuevas;
          });
        },
      ),
    ];

    return Form(
      key: _formKey,
      child: Scaffold(
        appBar: AppBar(
          title: Text(_esEdicion ? 'Editar tarea' : 'Nueva tarea'),
          actions: [
            if (_esEdicion)
              IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.red),
                onPressed: () async {
                  await context
                      .read<TareasProvider>()
                      .eliminarTarea(widget.tareaExistente!.tarea.id);
                  if (context.mounted) Navigator.pop(context);
                },
              ),
            FilledButton(
              onPressed: _guardar,
              child: const Text('Guardar'),
            ),
            const SizedBox(width: 12),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: secciones,
        ),
        bottomNavigationBar: TareaTotalBar(
          totalCtrl: _totalCtrl,
          resumenCobro: _resumenCobro,
          onTotalChanged: () =>
              setState(() => _totalEditadoManualmente = true),
        ),
      ),
    );
  }
}