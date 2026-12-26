import 'package:brote/data/app_database.dart';
import 'package:brote/models/models.dart';
import 'package:drift/drift.dart';

class TareasService {
  final AppDatabase _db;

  TareasService(this._db);

  ModelTarea _toModel(TareasCatalogoData row, List<int> herramientaIds) {
    return ModelTarea(
      id: row.id,
      nombre: row.nombre,
      icono: row.icono,
      color: row.color,
      tipoCobro: row.tipoCobro,
      tarifaDefecto: row.tarifaDefecto,
      duracionMin: row.duracionMin,
      llevarRestos: row.llevarRestos,
      precioRestos: row.precioRestos,
      precioTotalDefecto: row.precioTotalDefecto,
      activo: row.activo,
      herramientaIds: herramientaIds,
    );
  }

  Future<List<ModelTarea>> obtenerActivas() async {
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
      return _toModel(t, ids);
    }).toList();
  }

  Future<int> insertar(ModelTarea tarea) {
    return _db.transaction(() async {
      final tareaId = await _db.into(_db.tareasCatalogo).insert(
            TareasCatalogoCompanion.insert(
              nombre: tarea.nombre.trim(),
              icono: Value(tarea.icono),
              color: Value(tarea.color),
              tipoCobro: Value(tarea.tipoCobro),
              tarifaDefecto: Value(tarea.tarifaDefecto),
              duracionMin: Value(tarea.duracionMin),
              llevarRestos: Value(tarea.llevarRestos),
              precioRestos: Value(tarea.precioRestos),
              precioTotalDefecto: Value(tarea.precioTotalDefecto),
            ),
          );

      for (final hId in tarea.herramientaIds) {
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

  Future<void> actualizar(ModelTarea tarea) {
    return _db.transaction(() async {
      await _db.update(_db.tareasCatalogo).replace(
            TareasCatalogoCompanion(
              id: Value(tarea.id),
              nombre: Value(tarea.nombre.trim()),
              icono: Value(tarea.icono),
              color: Value(tarea.color),
              tipoCobro: Value(tarea.tipoCobro),
              tarifaDefecto: Value(tarea.tarifaDefecto),
              duracionMin: Value(tarea.duracionMin),
              llevarRestos: Value(tarea.llevarRestos),
              precioRestos: Value(tarea.precioRestos),
              precioTotalDefecto: Value(tarea.precioTotalDefecto),
              activo: Value(tarea.activo),
            ),
          );

      await (_db.delete(_db.tareaHerramientas)
            ..where((r) => r.tareaId.equals(tarea.id)))
          .go();

      for (final hId in tarea.herramientaIds) {
        await _db.into(_db.tareaHerramientas).insert(
              TareaHerramientasCompanion.insert(
                tareaId: tarea.id,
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