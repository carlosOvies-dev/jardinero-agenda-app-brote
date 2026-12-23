import 'package:brote/data/app_database.dart';
import 'package:brote/models/cliente_con_rutinarias.dart';
import 'package:brote/services/clientes_service.dart';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';

class ClientesProvider extends ChangeNotifier {
  final ClientesService _service;

  List<ClienteConRutinarias> _clientes = [];
  bool _cargando = false;
  String _busqueda = '';

  ClientesProvider(this._service);

  List<ClienteConRutinarias> get clientes => _clientes;
  bool get cargando => _cargando;
  String get busqueda => _busqueda;

  List<ClienteConRutinarias> get clientesFiltrados {
    final q = _busqueda.trim().toLowerCase();
    if (q.isEmpty) return _clientes;

    return _clientes.where((item) {
      final c = item.cliente;
      return c.nombre.toLowerCase().contains(q) ||
          (c.direccion?.toLowerCase().contains(q) ?? false) ||
          (c.telefono?.toLowerCase().contains(q) ?? false) ||
          (c.notas?.toLowerCase().contains(q) ?? false);
    }).toList();
  }

  void actualizarBusqueda(String texto) {
    if (_busqueda == texto) return;
    _busqueda = texto;
    notifyListeners();
  }

  Future<void> cargarClientes() async {
    _cargando = true;
    notifyListeners();
    try {
      _clientes = await _service.obtenerActivos();
    } finally {
      _cargando = false;
      notifyListeners();
    }
  }

  Future<void> agregarCliente({
    required String nombre,
    String? telefono,
    String? direccion,
    double? latitud,
    double? longitud,
    String? fotoCasaPath,
    String? notas,
    required List<RutinaClienteInput> rutinarias,
  }) async {
    await _service.insertar(
      ClientesCompanion.insert(
        nombre: nombre.trim(),
        telefono: Value(_limpiarOpcional(telefono)),
        direccion: Value(_limpiarOpcional(direccion)),
        latitud: Value(latitud),
        longitud: Value(longitud),
        fotoCasaPath: Value(_limpiarOpcional(fotoCasaPath)),
        notas: Value(_limpiarOpcional(notas)),
      ),
      rutinarias,
    );
    await cargarClientes();
  }

  Future<void> editarCliente({
    required int id,
    required String nombre,
    String? telefono,
    String? direccion,
    double? latitud,
    double? longitud,
    String? fotoCasaPath,
    String? notas,
    required List<RutinaClienteInput> rutinarias,
  }) async {
    await _service.actualizar(
      id,
      ClientesCompanion(
        nombre: Value(nombre.trim()),
        telefono: Value(_limpiarOpcional(telefono)),
        direccion: Value(_limpiarOpcional(direccion)),
        latitud: Value(latitud),
        longitud: Value(longitud),
        fotoCasaPath: Value(_limpiarOpcional(fotoCasaPath)),
        notas: Value(_limpiarOpcional(notas)),
        activo: const Value(true),
      ),
      rutinarias,
    );
    await cargarClientes();
  }

  Future<void> eliminarCliente(int id) async {
    await _service.desactivar(id);
    await cargarClientes();
  }

  String? _limpiarOpcional(String? valor) {
    final limpio = valor?.trim();
    if (limpio == null || limpio.isEmpty) return null;
    return limpio;
  }
}