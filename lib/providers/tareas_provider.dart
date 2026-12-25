import 'package:brote/models/models.dart';
import 'package:brote/services/tareas_service.dart';
import 'package:flutter/foundation.dart';

class TareasProvider extends ChangeNotifier {
  final TareasService _service;

  List<ModelTarea> _tareas = [];
  bool _cargando = false;

  TareasProvider(this._service);

  List<ModelTarea> get tareas => List.unmodifiable(_tareas);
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

  Future<void> agregarTarea(ModelTarea tarea) async {
    await _service.insertar(tarea);
    await cargarTareas();
  }

  Future<void> editarTarea(ModelTarea tarea) async {
    await _service.actualizar(tarea);
    await cargarTareas();
  }

  Future<void> eliminarTarea(int id) async {
    await _service.desactivar(id);
    await cargarTareas();
  }
}