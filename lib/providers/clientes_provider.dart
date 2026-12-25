import 'package:brote/models/models.dart';
import 'package:brote/services/clientes_service.dart';
import 'package:flutter/foundation.dart';

class ClientesProvider extends ChangeNotifier {
  final ClientesService _service;

  List<ModelCliente> _clientes = [];
  bool _cargando = false;
  String _busqueda = '';

  ClientesProvider(this._service);

  List<ModelCliente> get clientes => List.unmodifiable(_clientes);
  bool get cargando => _cargando;
  String get busqueda => _busqueda;

  List<ModelCliente> get clientesFiltrados {
    final q = _busqueda.trim().toLowerCase();
    if (q.isEmpty) return List.unmodifiable(_clientes);

    return List.unmodifiable(
      _clientes.where((c) {
        return c.nombre.toLowerCase().contains(q) ||
            (c.direccion?.toLowerCase().contains(q) ?? false) ||
            (c.telefono?.toLowerCase().contains(q) ?? false) ||
            (c.notas?.toLowerCase().contains(q) ?? false);
      }),
    );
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

  Future<void> agregarCliente(ModelCliente cliente) async {
    await _service.insertar(cliente);
    await cargarClientes();
  }

  Future<void> editarCliente(ModelCliente cliente) async {
    await _service.actualizar(cliente);
    await cargarClientes();
  }

  Future<void> eliminarCliente(int id) async {
    await _service.desactivar(id);
    await cargarClientes();
  }
}