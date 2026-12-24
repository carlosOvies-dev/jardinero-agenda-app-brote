import 'package:brote/data/enums.dart';
import 'package:brote/models/cita_calendario.dart';
import 'package:brote/services/citas_service.dart';
import 'package:flutter/foundation.dart';

class CitasProvider extends ChangeNotifier {
  final CitasService _service;

  List<CitaCalendario> _citas = [];
  List<CitaCalendario> _pendientesAnteriores = [];
  DateTime _mesCargado = DateTime(DateTime.now().year, DateTime.now().month);
  bool _cargando = false;

  CitasProvider(this._service);

  List<CitaCalendario> get citas => _citas;
  List<CitaCalendario> get pendientesAnteriores => _pendientesAnteriores;
  bool get cargando => _cargando;

  /// Carga el mes de [fechaReferencia] (con ±7 días de margen para Vista Semana)
  /// y actualiza el listado de pendientes anteriores.
  Future<void> cargarMes(DateTime fechaReferencia, {bool forzar = false}) async {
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

  /// Cambia el estado en BD primero y refresca memoria.
  Future<void> cambiarEstado(
    int citaId,
    EstadoCitaCalendario nuevoEstado,
  ) async {
    if (nuevoEstado == EstadoCitaCalendario.cancelada) {
      await _service.eliminarCita(citaId);
    } else {
      final estadoDb = switch (nuevoEstado) {
        EstadoCitaCalendario.pendiente => EstadoCita.pendiente,
        EstadoCitaCalendario.terminadaSinCobrar => EstadoCita.terminadaSinCobrar,
        EstadoCitaCalendario.terminadaCobrada => EstadoCita.terminadaCobrada,
        EstadoCitaCalendario.cancelada => EstadoCita.pendiente,
      };
      await _service.actualizarEstado(citaId, estadoDb);
    }

    await cargarMes(_mesCargado, forzar: true);
  }
}