import 'package:brote/data/enums.dart';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:brote/data/app_database.dart';
import 'package:brote/models/tarea_con_herramientas.dart';
import 'package:brote/services/tareas_service.dart';

class TareasProvider extends ChangeNotifier {
  final TareasService _service;

  List<TareaConHerramientas> _tareas = [];
  bool _cargando = false;

  TareasProvider(this._service);

  List<TareaConHerramientas> get tareas => _tareas;
  bool get cargando => _cargando;

  Future<void> cargarTareas() async {
    _cargando = true;
    notifyListeners();
    try {
      _tareas = await _service.obtenerActivas();
    } finally {
      _cargando = false;
      notifyListeners();
    }
  }

  Future<void> agregarTarea({
    required String nombre,
    required String icono,
    required int color,
    required TipoCobro tipoCobro,
    required double tarifaDefecto,
    required int duracionMin,
    required bool llevarRestos,
    required double precioRestos,
    required double precioTotalDefecto,
    required List<int> herramientaIds,
  }) async {
    await _service.insertar(
      TareasCatalogoCompanion.insert(
        nombre: nombre.trim(),
        icono: Value(icono),
        color: Value(color),
        tipoCobro: Value(tipoCobro),
        tarifaDefecto: Value(tarifaDefecto),
        duracionMin: Value(duracionMin),
        llevarRestos: Value(llevarRestos),
        precioRestos: Value(precioRestos),
        precioTotalDefecto: Value(precioTotalDefecto),
      ),
      herramientaIds,
    );
    await cargarTareas();
  }

  Future<void> editarTarea({
    required int id,
    required String nombre,
    required String icono,
    required int color,
    required TipoCobro tipoCobro,
    required double tarifaDefecto,
    required int duracionMin,
    required bool llevarRestos,
    required double precioRestos,
    required double precioTotalDefecto,
    required List<int> herramientaIds,
  }) async {
    await _service.actualizar(
      TareasCatalogoCompanion(
        id: Value(id),
        nombre: Value(nombre.trim()),
        icono: Value(icono),
        color: Value(color),
        tipoCobro: Value(tipoCobro),
        tarifaDefecto: Value(tarifaDefecto),
        duracionMin: Value(duracionMin),
        llevarRestos: Value(llevarRestos),
        precioRestos: Value(precioRestos),
        precioTotalDefecto: Value(precioTotalDefecto),
        activo: const Value(true),
      ),
      herramientaIds,
    );
    await cargarTareas();
  }

  Future<void> eliminarTarea(int id) async {
    await _service.desactivar(id);
    await cargarTareas();
  }
}