import 'package:drift/drift.dart';
import 'package:brote/data/app_database.dart';
import 'package:brote/models/tarea_con_herramientas.dart';

class TareasService {
  final AppDatabase _db;

  TareasService(this._db);

  Future<List<TareaConHerramientas>> obtenerActivas() async {
    final tareas = await (_db.select(_db.tareasCatalogo)
          ..where((t) => t.activo.equals(true))
          ..orderBy([(t) => OrderingTerm.asc(t.nombre)]))
        .get();

    final relaciones = await _db.select(_db.tareaHerramientas).get();

    return tareas.map((t) {
      final ids = relaciones
          .where((r) => r.tareaId == t.id)
          .map((r) => r.herramientaId)
          .toList();
      return TareaConHerramientas(tarea: t, herramientaIds: ids);
    }).toList();
  }

  Future<int> insertar(
    TareasCatalogoCompanion tarea,
    List<int> herramientaIds,
  ) {
    return _db.transaction(() async {
      final tareaId = await _db.into(_db.tareasCatalogo).insert(tarea);
      for (final hId in herramientaIds) {
        await _db.into(_db.tareaHerramientas).insert(
              TareaHerramientasCompanion.insert(
                tareaId: tareaId,
                herramientaId: hId,
              ),
            );
      }
      return tareaId;
    });
  }

  Future<void> actualizar(
    TareasCatalogoCompanion tarea,
    List<int> herramientaIds,
  ) {
    return _db.transaction(() async {
      await _db.update(_db.tareasCatalogo).replace(tarea);
      final tareaId = tarea.id.value;

      await (_db.delete(_db.tareaHerramientas)
            ..where((r) => r.tareaId.equals(tareaId)))
          .go();

      for (final hId in herramientaIds) {
        await _db.into(_db.tareaHerramientas).insert(
              TareaHerramientasCompanion.insert(
                tareaId: tareaId,
                herramientaId: hId,
              ),
            );
      }
    });
  }

  Future<void> desactivar(int id) async {
    await (_db.update(_db.tareasCatalogo)..where((t) => t.id.equals(id))).write(
      const TareasCatalogoCompanion(activo: Value(false)),
    );
  }
}