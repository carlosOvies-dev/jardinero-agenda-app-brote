import 'package:drift/drift.dart';
import 'package:brote/data/app_database.dart';

class HerramientasService {
  final AppDatabase _db;

  HerramientasService(this._db);

  Future<List<Herramienta>> obtenerActivas() {
    return (_db.select(_db.herramientas)
          ..where((t) => t.activo.equals(true))
          ..orderBy([(t) => OrderingTerm.asc(t.nombre)]))
        .get();
  }

  Future<int> insertar(HerramientasCompanion herramienta) {
    return _db.into(_db.herramientas).insert(herramienta);
  }

  Future<bool> actualizar(HerramientasCompanion herramienta) {
    return _db.update(_db.herramientas).replace(herramienta);
  }

  Future<void> registrarRevision(int id) async {
    await (_db.update(_db.herramientas)..where((t) => t.id.equals(id))).write(
      HerramientasCompanion(
        horasDesdeRevision: const Value(0.0),
        ultimaRevision: Value(DateTime.now()),
      ),
    );
  }

  Future<void> desactivar(int id) async {
    await (_db.update(_db.herramientas)..where((t) => t.id.equals(id))).write(
      const HerramientasCompanion(activo: Value(false)),
    );
  }
}