import 'package:brote/data/app_database.dart';
import 'package:brote/models/models.dart';
import 'package:drift/drift.dart';

class CitasService {
  final AppDatabase _db;

  CitasService(this._db);

  // ===========================================================================
  // CONSULTAS
  // ===========================================================================

  /// Devuelve las citas dentro de [desde, hasta) ya montadas para el calendario.
  Future<List<ModelCitaCalendario>> obtenerEnRango(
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
  Future<List<ModelCitaCalendario>> obtenerPendientesAnteriores() async {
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

  /// Recupera una cita completa con sus IDs de cliente, tareas y herramientas
  /// para precargar el formulario en modo edición.
  Future<ModelNuevaCita?> obtenerParaEdicion(int citaId) async {
    final cita = await (_db.select(_db.citas)
          ..where((c) => c.id.equals(citaId)))
        .getSingleOrNull();

    if (cita == null) return null;

    final tareasRaw = await (_db.select(_db.citaTareas)
          ..where((ct) => ct.citaId.equals(citaId)))
        .get();

    final herrRaw = await (_db.select(_db.citaHerramientas)
          ..where((ch) => ch.citaId.equals(citaId)))
        .get();

    return ModelNuevaCita(
      clienteId: cita.clienteId,
      fechaInicio: cita.fechaInicio,
      fechaFin: cita.fechaFin,
      llevarRestos: cita.llevarRestos,
      precioRestos: cita.precioRestos,
      importeFinal: cita.importeFinal,
      notas: cita.notas,
      tareas: tareasRaw
          .map(
            (t) => ModelCitaTareaInput(
              tareaId: t.tareaId,
              nombreGuardado: t.nombreGuardado,
              precioGuardado: t.precioGuardado,
            ),
          )
          .toList(),
      herramientaIds: herrRaw.map((h) => h.herramientaId).toList(),
    );
  }

  // ===========================================================================
  // ESCRITURA (INSERTAR, EDITAR, REPROGRAMAR Y BORRAR)
  // ===========================================================================

  /// Inserta una cita nueva junto con sus tareas y herramientas en transacción.
  Future<int> insertar(ModelNuevaCita cita) {
    return _db.transaction(() async {
      final citaId = await _db.into(_db.citas).insert(
            CitasCompanion.insert(
              clienteId: cita.clienteId,
              fechaInicio: cita.fechaInicio,
              fechaFin: cita.fechaFin,
              llevarRestos: Value(cita.llevarRestos),
              precioRestos:
                  Value(cita.llevarRestos ? cita.precioRestos : null),
              importeFinal: Value(cita.importeFinal),
              notas: Value(_limpiarOpcional(cita.notas)),
            ),
          );

      await _guardarRelacionesCita(citaId, cita);
      return citaId;
    });
  }

  /// Inserta varias jornadas de un mismo trabajo dentro de una sola transacción.
  Future<void> insertarVarias(List<ModelNuevaCita> citas) {
    return _db.transaction(() async {
      for (final cita in citas) {
        await insertar(cita);
      }
    });
  }

  /// Actualiza una cita existente y sustituye sus tareas y herramientas.
  Future<void> actualizar(int citaId, ModelNuevaCita cita) {
    return _db.transaction(() async {
      await (_db.update(_db.citas)..where((c) => c.id.equals(citaId))).write(
        CitasCompanion(
          clienteId: Value(cita.clienteId),
          fechaInicio: Value(cita.fechaInicio),
          fechaFin: Value(cita.fechaFin),
          llevarRestos: Value(cita.llevarRestos),
          precioRestos: Value(cita.llevarRestos ? cita.precioRestos : null),
          importeFinal: Value(cita.importeFinal),
          notas: Value(_limpiarOpcional(cita.notas)),
        ),
      );

      await (_db.delete(_db.citaTareas)
            ..where((ct) => ct.citaId.equals(citaId)))
          .go();
      await (_db.delete(_db.citaHerramientas)
            ..where((ch) => ch.citaId.equals(citaId)))
          .go();

      await _guardarRelacionesCita(citaId, cita);
    });
  }

  /// Mueve únicamente la fecha/hora de inicio y fin de una cita.
  Future<void> reprogramar(
    int citaId,
    DateTime nuevaInicio,
    DateTime nuevaFin,
  ) async {
    await (_db.update(_db.citas)..where((c) => c.id.equals(citaId))).write(
      CitasCompanion(
        fechaInicio: Value(nuevaInicio),
        fechaFin: Value(nuevaFin),
      ),
    );
  }

  /// Actualiza el estado de una cita (pendiente / sin cobrar / cobrada).
  Future<void> actualizarEstado(
    int citaId,
    EstadoCitaCalendario nuevoEstado,
  ) async {
    final estadoDb = _mapearEstadoHaciaDb(nuevoEstado);
    final fechaCobro =
        estadoDb == EstadoCita.terminadaCobrada ? DateTime.now() : null;

    await (_db.update(_db.citas)..where((c) => c.id.equals(citaId))).write(
      CitasCompanion(
        estado: Value(estadoDb),
        fechaCobro: Value(fechaCobro),
      ),
    );
  }

  /// Elimina una cita (Drift borra en cascada sus CitaTareas y CitaHerramientas).
  Future<void> eliminarCita(int citaId) async {
    await (_db.delete(_db.citas)..where((c) => c.id.equals(citaId))).go();
  }

  // ===========================================================================
  // SOPORTE INTERNO
  // ===========================================================================

  Future<void> _guardarRelacionesCita(int citaId, ModelNuevaCita cita) async {
    if (cita.tareas.isNotEmpty) {
      await _db.batch((batch) {
        batch.insertAll(
          _db.citaTareas,
          cita.tareas
              .map(
                (t) => CitaTareasCompanion.insert(
                  citaId: citaId,
                  tareaId: t.tareaId,
                  nombreGuardado: t.nombreGuardado.trim(),
                  precioGuardado: Value(t.precioGuardado),
                ),
              )
              .toList(),
        );
      });
    }

    final herrUnicas = cita.herramientaIds.toSet();
    if (herrUnicas.isNotEmpty) {
      await _db.batch((batch) {
        batch.insertAll(
          _db.citaHerramientas,
          herrUnicas
              .map(
                (hId) => CitaHerramientasCompanion.insert(
                  citaId: citaId,
                  herramientaId: hId,
                ),
              )
              .toList(),
        );
      });
    }
  }

  Future<List<ModelCitaCalendario>> _ensamblarCitas(
    List<Cita> citasRaw,
  ) async {
    if (citasRaw.isEmpty) return [];

    final citaIds = citasRaw.map((c) => c.id).toSet();
    final clienteIds = citasRaw.map((c) => c.clienteId).toSet();

    final clientesList = await (_db.select(_db.clientes)
          ..where((c) => c.id.isIn(clienteIds)))
        .get();
    final mapaClientes = {for (final cl in clientesList) cl.id: cl};

    final citaTareasList = await (_db.select(_db.citaTareas)
          ..where((ct) => ct.citaId.isIn(citaIds)))
        .get();
    final tareaIds = citaTareasList.map((ct) => ct.tareaId).toSet();

    final tareasCatalogoList = tareaIds.isEmpty
        ? <TareasCatalogoData>[]
        : await (_db.select(_db.tareasCatalogo)
              ..where((t) => t.id.isIn(tareaIds)))
            .get();
    final mapaCatalogo = {for (final t in tareasCatalogoList) t.id: t};

    final tareasPorCita = <int, List<CitaTarea>>{};
    for (final ct in citaTareasList) {
      tareasPorCita.putIfAbsent(ct.citaId, () => []).add(ct);
    }

    final citaHerrList = await (_db.select(_db.citaHerramientas)
          ..where((ch) => ch.citaId.isIn(citaIds)))
        .get();
    final herrIds = citaHerrList.map((ch) => ch.herramientaId).toSet();

    final herramientasList = herrIds.isEmpty
        ? <Herramienta>[]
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

    return citasRaw.map((cita) {
      final cliente = mapaClientes[cita.clienteId];
      final listaTareas = tareasPorCita[cita.id] ?? const <CitaTarea>[];
      final primeraTarea = listaTareas.isNotEmpty ? listaTareas.first : null;
      final catalogoPrincipal =
          primeraTarea != null ? mapaCatalogo[primeraTarea.tareaId] : null;

      final nombreTarea = listaTareas.isEmpty
          ? 'Trabajo de jardinería'
          : listaTareas.map((ct) => ct.nombreGuardado).join(' + ');

      final sumaTareas = listaTareas.fold<double>(
        0.0,
        (acc, ct) => acc + (ct.precioGuardado ?? 0.0),
      );
      final extraRestos = cita.llevarRestos ? (cita.precioRestos ?? 0.0) : 0.0;
      final importe = cita.importeFinal ??
          (sumaTareas + extraRestos > 0 ? sumaTareas + extraRestos : null);

      return ModelCitaCalendario(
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

  String? _limpiarOpcional(String? valor) {
    final limpio = valor?.trim();
    if (limpio == null || limpio.isEmpty) return null;
    return limpio;
  }

  EstadoCitaCalendario _mapearEstadoDesdeDb(EstadoCita estado) {
    return switch (estado) {
      EstadoCita.pendiente => EstadoCitaCalendario.pendiente,
      EstadoCita.terminadaSinCobrar => EstadoCitaCalendario.terminadaSinCobrar,
      EstadoCita.terminadaCobrada => EstadoCitaCalendario.terminadaCobrada,
    };
  }

  EstadoCita _mapearEstadoHaciaDb(EstadoCitaCalendario estado) {
    return switch (estado) {
      EstadoCitaCalendario.pendiente => EstadoCita.pendiente,
      EstadoCitaCalendario.terminadaSinCobrar => EstadoCita.terminadaSinCobrar,
      EstadoCitaCalendario.terminadaCobrada => EstadoCita.terminadaCobrada,
      EstadoCitaCalendario.cancelada => EstadoCita.pendiente,
    };
  }
}