import 'package:brote/models/models.dart';
import 'package:brote/services/citas_service.dart';
import 'package:flutter/foundation.dart';

class CitasProvider extends ChangeNotifier {
  final CitasService _service;

  List<ModelCitaCalendario> _citas = [];
  List<ModelCitaCalendario> _pendientesAnteriores = [];
  DateTime _mesCargado = DateTime(DateTime.now().year, DateTime.now().month);
  bool _cargando = false;

  CitasProvider(this._service);

  List<ModelCitaCalendario> get citas => List.unmodifiable(_citas);
  List<ModelCitaCalendario> get pendientesAnteriores =>
      List.unmodifiable(_pendientesAnteriores);
  bool get cargando => _cargando;

  /// Carga el mes de [fechaReferencia] (con ±7 días de margen para Vista Semana)
  /// y actualiza el listado de pendientes anteriores.
  Future<void> cargarMes(
    DateTime fechaReferencia, {
    bool forzar = false,
  }) async {
    final mesObjetivo = DateTime(fechaReferencia.year, fechaReferencia.month);
    if (!forzar &&
        _citas.isNotEmpty &&
        mesObjetivo.year == _mesCargado.year &&
        mesObjetivo.month == _mesCargado.month) {
      return;
    }

    _mesCargado = mesObjetivo;
    _cargando = true;
    notifyListeners();

    try {
      final desde = mesObjetivo.subtract(const Duration(days: 7));
      final hasta = DateTime(mesObjetivo.year, mesObjetivo.month + 1, 1)
          .add(const Duration(days: 7));

      final resultados = await Future.wait([
        _service.obtenerEnRango(desde, hasta),
        _service.obtenerPendientesAnteriores(),
      ]);

      _citas = resultados[0];
      _pendientesAnteriores = resultados[1];
    } finally {
      _cargando = false;
      notifyListeners();
    }
  }

  /// Obtiene los datos completos de una cita para abrir el formulario en edición.
  Future<ModelNuevaCita?> obtenerCitaParaEdicion(int citaId) {
    return _service.obtenerParaEdicion(citaId);
  }

  /// Inserta una cita nueva en BD y recarga el mes visible.
  Future<int> agregarCita(ModelNuevaCita cita) async {
    final citaId = await _service.insertar(cita);
    await cargarMes(_mesCargado, forzar: true);
    return citaId;
  }

  /// Inserta varias jornadas en BD en una sola transacción y recarga el mes visible.
  Future<void> agregarCitas(List<ModelNuevaCita> citas) async {
    await _service.insertarVarias(citas);
    await cargarMes(_mesCargado, forzar: true);
  }

  /// Actualiza una cita existente en BD y recarga el mes visible.
  Future<void> editarCita(int citaId, ModelNuevaCita cita) async {
    await _service.actualizar(citaId, cita);
    await cargarMes(_mesCargado, forzar: true);
  }

  /// Mueve una cita a una nueva fecha/hora en BD y recarga el mes visible.
  Future<void> reprogramarCita(
    int citaId,
    DateTime nuevaInicio,
    DateTime nuevaFin,
  ) async {
    await _service.reprogramar(citaId, nuevaInicio, nuevaFin);
    await cargarMes(_mesCargado, forzar: true);
  }

  /// Cambia el estado en BD primero y refresca memoria.
  Future<void> cambiarEstado(
    int citaId,
    EstadoCitaCalendario nuevoEstado,
  ) async {
    if (nuevoEstado == EstadoCitaCalendario.cancelada) {
      await _service.eliminarCita(citaId);
    } else {
      await _service.actualizarEstado(citaId, nuevoEstado);
    }

    await cargarMes(_mesCargado, forzar: true);
  }

  /// Elimina una cita en BD y refresca memoria.
  Future<void> eliminarCita(int citaId) async {
    await _service.eliminarCita(citaId);
    await cargarMes(_mesCargado, forzar: true);
  }
} 