import 'package:brote/data/app_database.dart';
import 'package:brote/data/enums.dart';
import 'package:brote/models/cita_calendario.dart';
import 'package:drift/drift.dart';

class CitasService {
  final AppDatabase _db;

  CitasService(this._db);

  /// Devuelve las citas dentro de [desde, hasta) ya montadas para el calendario.
  Future<List<CitaCalendario>> obtenerEnRango(
    DateTime desde,
    DateTime hasta,
  ) async {
    final citasRaw = await (_db.select(_db.citas)
          ..where(
            (c) =>
                c.fechaInicio.isBiggerOrEqualValue(desde) &
                c.fechaInicio.isSmallerThanValue(hasta),
          )
          ..orderBy([(c) => OrderingTerm.asc(c.fechaInicio)]))
        .get();

    return _ensamblarCitas(citasRaw);
  }

  /// Devuelve citas en estado pendiente anteriores a hoy (00:00).
  Future<List<CitaCalendario>> obtenerPendientesAnteriores() async {
    final ahora = DateTime.now();
    final inicioHoy = DateTime(ahora.year, ahora.month, ahora.day);

    final citasRaw = await (_db.select(_db.citas)
          ..where(
            (c) =>
                c.estado.equalsValue(EstadoCita.pendiente) &
                c.fechaInicio.isSmallerThanValue(inicioHoy),
          )
          ..orderBy([(c) => OrderingTerm.asc(c.fechaInicio)]))
        .get();

    return _ensamblarCitas(citasRaw);
  }

  /// Actualiza el estado de una cita (pendiente / sin cobrar / cobrada).
  Future<void> actualizarEstado(int citaId, EstadoCita nuevoEstado) async {
    final fechaCobro =
        nuevoEstado == EstadoCita.terminadaCobrada ? DateTime.now() : null;

    await (_db.update(_db.citas)..where((c) => c.id.equals(citaId))).write(
      CitasCompanion(
        estado: Value(nuevoEstado),
        fechaCobro: Value(fechaCobro),
      ),
    );
  }

  /// Elimina una cita (Drift borra en cascada sus CitaTareas y CitaHerramientas).
  Future<void> eliminarCita(int citaId) async {
    await (_db.delete(_db.citas)..where((c) => c.id.equals(citaId))).go();
  }

  // ---------------------------------------------------------------------------
  // ENSAMBLAJE DE Citas + Clientes + Tareas + Herramientas (sin consultas N+1)
  // ---------------------------------------------------------------------------
  Future<List<CitaCalendario>> _ensamblarCitas(List<Cita> citasRaw) async {
    if (citasRaw.isEmpty) return [];

    final citaIds = citasRaw.map((c) => c.id).toSet();
    final clienteIds = citasRaw.map((c) => c.clienteId).toSet();

    // 1. Clientes implicados
    final clientesList = await (_db.select(_db.clientes)
          ..where((c) => c.id.isIn(clienteIds)))
        .get();
    final mapaClientes = {for (final cl in clientesList) cl.id: cl};

    // 2. Tareas de esas citas + datos visuales del catálogo
    final citaTareasList = await (_db.select(_db.citaTareas)
          ..where((ct) => ct.citaId.isIn(citaIds)))
        .get();
    final tareaIds = citaTareasList.map((ct) => ct.tareaId).toSet();

    final tareasCatalogoList = tareaIds.isEmpty
        ? <dynamic>[]
        : await (_db.select(_db.tareasCatalogo)
              ..where((t) => t.id.isIn(tareaIds)))
            .get();
    final mapaCatalogo = {for (final t in tareasCatalogoList) t.id: t};

    final tareasPorCita = <int, List<dynamic>>{};
    for (final ct in citaTareasList) {
      tareasPorCita.putIfAbsent(ct.citaId, () => []).add(ct);
    }

    // 3. Herramientas de esas citas
    final citaHerrList = await (_db.select(_db.citaHerramientas)
          ..where((ch) => ch.citaId.isIn(citaIds)))
        .get();
    final herrIds = citaHerrList.map((ch) => ch.herramientaId).toSet();

    final herramientasList = herrIds.isEmpty
        ? <dynamic>[]
        : await (_db.select(_db.herramientas)
              ..where((h) => h.id.isIn(herrIds)))
            .get();
    final mapaHerramientas = {for (final h in herramientasList) h.id: h.nombre};

    final herrPorCita = <int, List<String>>{};
    for (final ch in citaHerrList) {
      final nombre = mapaHerramientas[ch.herramientaId];
      if (nombre != null) {
        herrPorCita.putIfAbsent(ch.citaId, () => []).add(nombre);
      }
    }

    // 4. Construir la lista final de CitaCalendario
    return citasRaw.map((cita) {
      final cliente = mapaClientes[cita.clienteId];
      final listaTareas = tareasPorCita[cita.id] ?? const [];
      final primeraTarea = listaTareas.isNotEmpty ? listaTareas.first : null;
      final catalogoPrincipal =
          primeraTarea != null ? mapaCatalogo[primeraTarea.tareaId] : null;

      final nombreTarea = listaTareas.isEmpty
          ? 'Trabajo de jardinería'
          : listaTareas.map((ct) => ct.nombreGuardado as String).join(' + ');

      final sumaTareas = listaTareas.fold<double>(
        0.0,
        (acc, ct) => acc + ((ct.precioGuardado as double?) ?? 0.0),
      );
      final extraRestos = cita.llevarRestos ? (cita.precioRestos ?? 0.0) : 0.0;
      final importe = cita.importeFinal ??
          (sumaTareas + extraRestos > 0 ? sumaTareas + extraRestos : null);

      return CitaCalendario(
        id: cita.id,
        clienteNombre: cliente?.nombre ?? 'Cliente sin nombre',
        clienteTelefono: cliente?.telefono,
        clienteDireccion: cliente?.direccion,
        fotoCasaPath: cliente?.fotoCasaPath,
        tareaNombre: nombreTarea,
        icono: catalogoPrincipal?.icono ?? '🌿',
        color: catalogoPrincipal?.color ?? 0xFF398653,
        inicio: cita.fechaInicio,
        fin: cita.fechaFin,
        llevarRestos: cita.llevarRestos,
        herramientas: herrPorCita[cita.id] ?? const [],
        importeEstimado: importe,
        notas: cita.notas,
        estado: _mapearEstadoDesdeDb(cita.estado),
      );
    }).toList();
  }

  EstadoCitaCalendario _mapearEstadoDesdeDb(EstadoCita estado) {
    return switch (estado) {
      EstadoCita.pendiente => EstadoCitaCalendario.pendiente,
      EstadoCita.terminadaSinCobrar => EstadoCitaCalendario.terminadaSinCobrar,
      EstadoCita.terminadaCobrada => EstadoCitaCalendario.terminadaCobrada,
    };
  }
}