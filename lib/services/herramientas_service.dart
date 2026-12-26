import 'package:brote/data/app_database.dart';
import 'package:brote/models/models.dart';
import 'package:drift/drift.dart';

class HerramientasService {
  final AppDatabase _db;

  HerramientasService(this._db);

  ModelHerramienta _toModel(Herramienta row) {
    return ModelHerramienta(
      id: row.id,
      nombre: row.nombre,
      requiereMantenimiento: row.requiereMantenimiento,
      horasTotales: row.horasTotales,
      horasDesdeRevision: row.horasDesdeRevision,
      intervaloHoras: row.intervaloHoras,
      ultimaRevision: row.ultimaRevision,
      notasTecnicas: row.notasTecnicas,
      activo: row.activo,
    );
  }

  String? _limpiarTexto(String? texto) {
    final limpio = texto?.trim();
    return (limpio == null || limpio.isEmpty) ? null : limpio;
  }

  Future<List<ModelHerramienta>> obtenerActivas() async {
    final filas = await (_db.select(_db.herramientas)
          ..where((t) => t.activo.equals(true))
          ..orderBy([(t) => OrderingTerm.asc(t.nombre)]))
        .get();
    return filas.map(_toModel).toList();
  }

  Future<int> insertar(ModelHerramienta herramienta) {
    return _db.into(_db.herramientas).insert(
          HerramientasCompanion.insert(
            nombre: herramienta.nombre.trim(),
            requiereMantenimiento: Value(herramienta.requiereMantenimiento),
            horasTotales: Value(herramienta.horasTotales),
            horasDesdeRevision: Value(herramienta.horasDesdeRevision),
            intervaloHoras: Value(herramienta.intervaloHoras),
            notasTecnicas: Value(_limpiarTexto(herramienta.notasTecnicas)),
          ),
        );
  }

  Future<bool> actualizar(ModelHerramienta herramienta) {
    return _db.update(_db.herramientas).replace(
          HerramientasCompanion(
            id: Value(herramienta.id),
            nombre: Value(herramienta.nombre.trim()),
            requiereMantenimiento: Value(herramienta.requiereMantenimiento),
            horasTotales: Value(herramienta.horasTotales),
            horasDesdeRevision: Value(herramienta.horasDesdeRevision),
            intervaloHoras: Value(herramienta.intervaloHoras),
            ultimaRevision: Value(herramienta.ultimaRevision),
            notasTecnicas: Value(_limpiarTexto(herramienta.notasTecnicas)),
            activo: Value(herramienta.activo),
          ),
        );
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