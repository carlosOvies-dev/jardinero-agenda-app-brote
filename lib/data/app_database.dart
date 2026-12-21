import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'enums.dart';

part 'app_database.g.dart';

class Clientes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nombre => text()();
  TextColumn get telefono => text().nullable()();
  TextColumn get direccion => text().nullable()();
  RealColumn get latitud => real().nullable()();
  RealColumn get longitud => real().nullable()();
  TextColumn get fotoCasaPath => text().nullable()();
  TextColumn get notas => text().nullable()();
  BoolColumn get activo => boolean().withDefault(const Constant(true))();
}

class TareasCatalogo extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nombre => text()();
  TextColumn get icono => text().withDefault(const Constant('🌿'))();
  IntColumn get color => integer().withDefault(const Constant(0xFF2FB372))();
  IntColumn get tipoCobro =>
      intEnum<TipoCobro>().withDefault(Constant(TipoCobro.horas.index))();
  RealColumn get tarifaDefecto => real().nullable()();
  IntColumn get duracionMin => integer().withDefault(const Constant(60))();
  BoolColumn get llevarRestos => boolean().withDefault(const Constant(false))();
  RealColumn get precioRestos => real().nullable()();
  RealColumn get precioTotalDefecto => real().nullable()();
  BoolColumn get activo => boolean().withDefault(const Constant(true))();
}

class Herramientas extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nombre => text()();
  BoolColumn get requiereMantenimiento =>
      boolean().withDefault(const Constant(false))();
  RealColumn get horasTotales => real().withDefault(const Constant(0.0))();
  RealColumn get horasDesdeRevision =>
      real().withDefault(const Constant(0.0))();
  IntColumn get intervaloHoras => integer().nullable()();
  DateTimeColumn get ultimaRevision => dateTime().nullable()();
  TextColumn get notasTecnicas => text().nullable()();
  BoolColumn get activo => boolean().withDefault(const Constant(true))();
}

class Ayudantes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nombre => text()();
  TextColumn get telefono => text().nullable()();
  RealColumn get tarifaHora => real().nullable()();
  IntColumn get valoracion => integer().nullable()();
  TextColumn get notas => text().nullable()();
  BoolColumn get activo => boolean().withDefault(const Constant(true))();
}

@TableIndex(name: 'idx_citas_fecha_inicio', columns: {#fechaInicio})
class Citas extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get clienteId => integer().references(Clientes, #id)();
  DateTimeColumn get fechaInicio => dateTime()();
  DateTimeColumn get fechaFin => dateTime()();
  IntColumn get duracionRealMin => integer().nullable()();
  IntColumn get estado =>
      intEnum<EstadoCita>().withDefault(Constant(EstadoCita.pendiente.index))();
  BoolColumn get llevarRestos => boolean().withDefault(const Constant(false))();
  RealColumn get precioRestos => real().nullable()();
  RealColumn get importeFinal => real().nullable()();
  DateTimeColumn get fechaCobro => dateTime().nullable()();
  TextColumn get notas => text().nullable()();
}

@TableIndex(name: 'idx_gastos_fecha', columns: {#fecha})
class Gastos extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get fecha => dateTime()();
  RealColumn get importe => real()();
  IntColumn get categoria => intEnum<CategoriaGasto>()();
  TextColumn get nota => text().nullable()();
  TextColumn get fotoTicketPath => text().nullable()();
  IntColumn get citaId => integer()
      .nullable()
      .references(Citas, #id, onDelete: KeyAction.setNull)();
  IntColumn get herramientaId => integer()
      .nullable()
      .references(Herramientas, #id, onDelete: KeyAction.setNull)();
}

class CitaTareas extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get citaId =>
      integer().references(Citas, #id, onDelete: KeyAction.cascade)();
  IntColumn get tareaId => integer().references(TareasCatalogo, #id)();
  TextColumn get nombreGuardado => text()();
  RealColumn get precioGuardado => real().nullable()();
}

class CitaAyudantes extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get citaId =>
      integer().references(Citas, #id, onDelete: KeyAction.cascade)();
  IntColumn get ayudanteId => integer().references(Ayudantes, #id)();
  RealColumn get horasTrabajadas => real().nullable()();
  RealColumn get costeAyudante => real().nullable()();
  BoolColumn get pagado => boolean().withDefault(const Constant(false))();
}

class CitaHerramientas extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get citaId =>
      integer().references(Citas, #id, onDelete: KeyAction.cascade)();
  IntColumn get herramientaId => integer().references(Herramientas, #id)();
  RealColumn get horasUso => real().nullable()();
}

class ClienteTareasRutinarias extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get clienteId => integer().references(Clientes, #id)();
  IntColumn get tareaId => integer().references(TareasCatalogo, #id)();
  IntColumn get frecuenciaDias => integer().nullable()();
  IntColumn get duracionMin => integer().nullable()();
  RealColumn get precioAcordado => real().nullable()();
}

class TareaHerramientas extends Table {
  IntColumn get tareaId => integer().references(TareasCatalogo, #id)();
  IntColumn get herramientaId => integer().references(Herramientas, #id)();

  @override
  Set<Column> get primaryKey => {tareaId, herramientaId};
}

@DriftDatabase(
  tables: [
    Clientes,
    TareasCatalogo,
    Herramientas,
    Ayudantes,
    Citas,
    Gastos,
    CitaTareas,
    CitaAyudantes,
    CitaHerramientas,
    ClienteTareasRutinarias,
    TareaHerramientas,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'brote_db');
  }
}