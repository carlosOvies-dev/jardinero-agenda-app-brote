import 'package:brote/data/app_database.dart';
import 'package:brote/models/cliente_con_rutinarias.dart';
import 'package:drift/drift.dart';

class ClientesService {
  final AppDatabase _db;

  ClientesService(this._db);

  Future<List<ClienteConRutinarias>> obtenerActivos() async {
    final clientes = await (_db.select(_db.clientes)
          ..where((c) => c.activo.equals(true))
          ..orderBy([(c) => OrderingTerm.asc(c.nombre)]))
        .get();

    if (clientes.isEmpty) return [];

    final idsClientes = clientes.map((c) => c.id).toList();
    final todasRutinarias = await (_db.select(_db.clienteTareasRutinarias)
          ..where((r) => r.clienteId.isIn(idsClientes)))
        .get();

    final mapaRutinarias = <int, List<ClienteTareasRutinaria>>{};
    for (final rutina in todasRutinarias) {
      mapaRutinarias.putIfAbsent(rutina.clienteId, () => []).add(rutina);
    }

    return clientes
        .map(
          (c) => ClienteConRutinarias(
            cliente: c,
            rutinarias: mapaRutinarias[c.id] ?? const [],
          ),
        )
        .toList();
  }

  Future<int> insertar(
    ClientesCompanion cliente,
    List<RutinaClienteInput> rutinarias,
  ) {
    return _db.transaction(() async {
      final clienteId = await _db.into(_db.clientes).insert(cliente);
      await _reemplazarRutinarias(clienteId, rutinarias);
      return clienteId;
    });
  }

  Future<void> actualizar(
    int clienteId,
    ClientesCompanion cliente,
    List<RutinaClienteInput> rutinarias,
  ) {
    return _db.transaction(() async {
      await (_db.update(_db.clientes)..where((c) => c.id.equals(clienteId)))
          .write(cliente);
      await _reemplazarRutinarias(clienteId, rutinarias);
    });
  }

  Future<void> desactivar(int id) async {
    await (_db.update(_db.clientes)..where((c) => c.id.equals(id))).write(
      const ClientesCompanion(activo: Value(false)),
    );
  }

  Future<void> _reemplazarRutinarias(
    int clienteId,
    List<RutinaClienteInput> rutinarias,
  ) async {
    await (_db.delete(_db.clienteTareasRutinarias)
          ..where((r) => r.clienteId.equals(clienteId)))
        .go();

    if (rutinarias.isEmpty) return;

    await _db.batch((batch) {
      batch.insertAll(
        _db.clienteTareasRutinarias,
        rutinarias
            .map(
              (r) => ClienteTareasRutinariasCompanion.insert(
                clienteId: clienteId,
                tareaId: r.tareaId,
                frecuenciaDias: Value(r.frecuenciaDias),
                duracionMin: Value(r.duracionMin),
                precioAcordado: Value(r.precioAcordado),
              ),
            )
            .toList(),
      );
    });
  }
}