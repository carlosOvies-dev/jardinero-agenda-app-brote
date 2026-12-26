import 'package:brote/data/app_database.dart';
import 'package:brote/models/models.dart';
import 'package:drift/drift.dart';

class ClientesService {
  final AppDatabase _db;

  ClientesService(this._db);

  ModelCliente _toModel(
    Cliente row,
    List<ClienteTareasRutinaria> rutinarias,
  ) {
    return ModelCliente(
      id: row.id,
      nombre: row.nombre,
      telefono: row.telefono,
      direccion: row.direccion,
      latitud: row.latitud,
      longitud: row.longitud,
      fotoCasaPath: row.fotoCasaPath,
      notas: row.notas,
      activo: row.activo,
      rutinarias: rutinarias
          .map(
            (r) => ModelRutinaCliente(
              id: r.id,
              clienteId: r.clienteId,
              tareaId: r.tareaId,
              frecuenciaDias: r.frecuenciaDias,
              duracionMin: r.duracionMin,
              precioAcordado: r.precioAcordado,
            ),
          )
          .toList(),
    );
  }

  String? _limpiarOpcional(String? valor) {
    final limpio = valor?.trim();
    if (limpio == null || limpio.isEmpty) return null;
    return limpio;
  }

  Future<List<ModelCliente>> obtenerActivos() async {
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
        .map((c) => _toModel(c, mapaRutinarias[c.id] ?? const []))
        .toList();
  }

  Future<int> insertar(ModelCliente cliente) {
    return _db.transaction(() async {
      final clienteId = await _db.into(_db.clientes).insert(
            ClientesCompanion.insert(
              nombre: cliente.nombre.trim(),
              telefono: Value(_limpiarOpcional(cliente.telefono)),
              direccion: Value(_limpiarOpcional(cliente.direccion)),
              latitud: Value(cliente.latitud),
              longitud: Value(cliente.longitud),
              fotoCasaPath: Value(_limpiarOpcional(cliente.fotoCasaPath)),
              notas: Value(_limpiarOpcional(cliente.notas)),
            ),
          );
      await _reemplazarRutinarias(clienteId, cliente.rutinarias);
      return clienteId;
    });
  }

  Future<void> actualizar(ModelCliente cliente) {
    return _db.transaction(() async {
      await (_db.update(_db.clientes)..where((c) => c.id.equals(cliente.id)))
          .write(
        ClientesCompanion(
          nombre: Value(cliente.nombre.trim()),
          telefono: Value(_limpiarOpcional(cliente.telefono)),
          direccion: Value(_limpiarOpcional(cliente.direccion)),
          latitud: Value(cliente.latitud),
          longitud: Value(cliente.longitud),
          fotoCasaPath: Value(_limpiarOpcional(cliente.fotoCasaPath)),
          notas: Value(_limpiarOpcional(cliente.notas)),
          activo: Value(cliente.activo),
        ),
      );
      await _reemplazarRutinarias(cliente.id, cliente.rutinarias);
    });
  }

  Future<void> desactivar(int id) async {
    await (_db.update(_db.clientes)..where((c) => c.id.equals(id))).write(
      const ClientesCompanion(activo: Value(false)),
    );
  }

  Future<void> _reemplazarRutinarias(
    int clienteId,
    List<ModelRutinaCliente> rutinarias,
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