import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:brote/data/app_database.dart';
import 'package:brote/services/herramientas_service.dart';

class HerramientasProvider extends ChangeNotifier {
  final HerramientasService _service;

  List<Herramienta> _herramientas = [];
  bool _cargando = false;

  HerramientasProvider(this._service);

  List<Herramienta> get herramientas => _herramientas;
  bool get cargando => _cargando;

  List<Herramienta> get maquinasConMantenimiento {
    final lista = _herramientas.where((h) => h.requiereMantenimiento).toList();
    lista.sort((a, b) => _ratioUso(b).compareTo(_ratioUso(a)));
    return lista;
  }

  List<Herramienta> get herramientasManuales {
    return _herramientas.where((h) => !h.requiereMantenimiento).toList();
  }

  double _ratioUso(Herramienta h) {
    final intervalo = h.intervaloHoras;
    if (intervalo == null || intervalo <= 0) return 0;
    return h.horasDesdeRevision / intervalo;
  }

  Future<void> cargarHerramientas() async {
    _cargando = true;
    notifyListeners();
    try {
      _herramientas = await _service.obtenerActivas();
    } finally {
      _cargando = false;
      notifyListeners();
    }
  }

  Future<void> agregarHerramienta({
    required String nombre,
    bool requiereMantenimiento = false,
    double horasTotales = 0,
    double horasDesdeRevision = 0,
    int? intervaloHoras,
    String? notasTecnicas,
  }) async {
    await _service.insertar(
      HerramientasCompanion.insert(
        nombre: nombre.trim(),
        requiereMantenimiento: Value(requiereMantenimiento),
        horasTotales: Value(horasTotales),
        horasDesdeRevision: Value(horasDesdeRevision),
        intervaloHoras: Value(intervaloHoras),
        notasTecnicas: Value(
          notasTecnicas?.trim().isEmpty == true ? null : notasTecnicas?.trim(),
        ),
      ),
    );
    await cargarHerramientas();
  }

  Future<void> editarHerramienta(Herramienta actual, {
    required String nombre,
    required bool requiereMantenimiento,
    required double horasTotales,
    required double horasDesdeRevision,
    int? intervaloHoras,
    String? notasTecnicas,
  }) async {
    await _service.actualizar(
      HerramientasCompanion(
        id: Value(actual.id),
        nombre: Value(nombre.trim()),
        requiereMantenimiento: Value(requiereMantenimiento),
        horasTotales: Value(horasTotales),
        horasDesdeRevision: Value(horasDesdeRevision),
        intervaloHoras: Value(intervaloHoras),
        ultimaRevision: Value(actual.ultimaRevision),
        notasTecnicas: Value(
          notasTecnicas?.trim().isEmpty == true ? null : notasTecnicas?.trim(),
        ),
        activo: const Value(true),
      ),
    );
    await cargarHerramientas();
  }

  Future<void> marcarRevisionHecha(int id) async {
    await _service.registrarRevision(id);
    await cargarHerramientas();
  }

  Future<void> eliminarHerramienta(int id) async {
    await _service.desactivar(id);
    await cargarHerramientas();
  }
}