import 'package:brote/models/models.dart';
import 'package:brote/services/herramientas_service.dart';
import 'package:flutter/foundation.dart';

class HerramientasProvider extends ChangeNotifier {
  final HerramientasService _service;

  List<ModelHerramienta> _herramientas = [];
  bool _cargando = false;

  HerramientasProvider(this._service);

  List<ModelHerramienta> get herramientas => List.unmodifiable(_herramientas);
  bool get cargando => _cargando;

  List<ModelHerramienta> get maquinasConMantenimiento {
    final lista = _herramientas.where((h) => h.requiereMantenimiento).toList()
      ..sort((a, b) => _ratioUso(b).compareTo(_ratioUso(a)));
    return List.unmodifiable(lista);
  }

  List<ModelHerramienta> get herramientasManuales {
    return List.unmodifiable(
      _herramientas.where((h) => !h.requiereMantenimiento),
    );
  }

  double _ratioUso(ModelHerramienta h) {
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

  Future<void> agregarHerramienta(ModelHerramienta herramienta) async {
    await _service.insertar(herramienta);
    await cargarHerramientas();
  }

  Future<void> editarHerramienta(ModelHerramienta herramienta) async {
    await _service.actualizar(herramienta);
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