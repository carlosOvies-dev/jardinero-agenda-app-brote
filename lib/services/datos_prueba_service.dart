import 'package:brote/data/app_database.dart';
import 'package:brote/models/models.dart';
import 'package:drift/drift.dart';

class DatosPruebaService {
  final AppDatabase _db;

  DatosPruebaService(this._db);

  /// Borra los datos actuales e inserta un catálogo realista para pruebas.
  Future<void> cargarDatosDemo() {
    return _db.transaction(() async {
      // 1. Limpiar tablas respetando claves foráneas
      await _db.delete(_db.citaHerramientas).go();
      await _db.delete(_db.citaTareas).go();
      await _db.delete(_db.citaAyudantes).go();
      await _db.delete(_db.gastos).go();
      await _db.delete(_db.citas).go();
      await _db.delete(_db.clienteTareasRutinarias).go();
      await _db.delete(_db.tareaHerramientas).go();
      await _db.delete(_db.clientes).go();
      await _db.delete(_db.tareasCatalogo).go();
      await _db.delete(_db.herramientas).go();

      // 2. Herramientas (máquinas con mantenimiento + manuales)
      final idCortacesped = await _db.into(_db.herramientas).insert(
            HerramientasCompanion.insert(
              nombre: 'Cortacésped Honda',
              requiereMantenimiento: const Value(true),
              horasTotales: const Value(142),
              horasDesdeRevision: const Value(38),
              intervaloHoras: const Value(50),
              notasTecnicas: const Value('Aceite SAE 10W-30. Afilar cuchilla.'),
            ),
          );
      final idDesbrozadora = await _db.into(_db.herramientas).insert(
            HerramientasCompanion.insert(
              nombre: 'Desbrozadora Stihl FS 240',
              requiereMantenimiento: const Value(true),
              horasTotales: const Value(214),
              horasDesdeRevision: const Value(52),
              intervaloHoras: const Value(50),
              notasTecnicas: const Value('Mezcla 1:50 (2%). Hilo 3 mm.'),
            ),
          );
      final idSopladora = await _db.into(_db.herramientas).insert(
            HerramientasCompanion.insert(
              nombre: 'Sopladora mochila',
              requiereMantenimiento: const Value(true),
              horasTotales: const Value(95),
              horasDesdeRevision: const Value(15),
              intervaloHoras: const Value(50),
            ),
          );
      final idCortasetos = await _db.into(_db.herramientas).insert(
            HerramientasCompanion.insert(
              nombre: 'Cortasetos gasolina',
              requiereMantenimiento: const Value(true),
              horasTotales: const Value(68),
              horasDesdeRevision: const Value(44),
              intervaloHoras: const Value(50),
            ),
          );
      final idTractor = await _db.into(_db.herramientas).insert(
            HerramientasCompanion.insert(
              nombre: 'Tractor cortacésped',
              requiereMantenimiento: const Value(true),
              horasTotales: const Value(310),
              horasDesdeRevision: const Value(20),
              intervaloHoras: const Value(100),
            ),
          );
      final idMotosierra = await _db.into(_db.herramientas).insert(
            HerramientasCompanion.insert(
              nombre: 'Motosierra Stihl',
              requiereMantenimiento: const Value(true),
              horasTotales: const Value(80),
              horasDesdeRevision: const Value(18),
              intervaloHoras: const Value(40),
            ),
          );
      final idTijeras = await _db.into(_db.herramientas).insert(
            HerramientasCompanion.insert(nombre: 'Tijeras de poda'),
          );
      final idEscalera = await _db.into(_db.herramientas).insert(
            HerramientasCompanion.insert(nombre: 'Escalera aluminio'),
          );

      // 3. Catálogo de tareas + herramientas vinculadas
      Future<int> crearTarea({
        required String nombre,
        required String icono,
        required int color,
        required TipoCobro tipoCobro,
        required double tarifa,
        required int duracionMin,
        required bool llevarRestos,
        double? precioRestos,
        required double totalDefecto,
        required List<int> herrIds,
      }) async {
        final tareaId = await _db.into(_db.tareasCatalogo).insert(
              TareasCatalogoCompanion.insert(
                nombre: nombre,
                icono: Value(icono),
                color: Value(color),
                tipoCobro: Value(tipoCobro),
                tarifaDefecto: Value(tarifa),
                duracionMin: Value(duracionMin),
                llevarRestos: Value(llevarRestos),
                precioRestos: Value(precioRestos),
                precioTotalDefecto: Value(totalDefecto),
              ),
            );
        for (final hId in herrIds) {
          await _db.into(_db.tareaHerramientas).insert(
                TareaHerramientasCompanion.insert(
                  tareaId: tareaId,
                  herramientaId: hId,
                ),
              );
        }
        return tareaId;
      }

      final tCesped = await crearTarea(
        nombre: 'Cortar césped y bordes',
        icono: '🌿',
        color: 0xFF398653,
        tipoCobro: TipoCobro.horas,
        tarifa: 25,
        duracionMin: 120,
        llevarRestos: true,
        precioRestos: 15,
        totalDefecto: 65,
        herrIds: [idCortacesped, idDesbrozadora, idSopladora],
      );
      final tSeto = await crearTarea(
        nombre: 'Podar seto',
        icono: '✂️',
        color: 0xFF8B5E3C,
        tipoCobro: TipoCobro.cerrado,
        tarifa: 90,
        duracionMin: 150,
        llevarRestos: true,
        precioRestos: 20,
        totalDefecto: 110,
        herrIds: [idCortasetos, idEscalera, idSopladora],
      );
      final tDesbroce = await crearTarea(
        nombre: 'Desbroce con tractor',
        icono: '🚜',
        color: 0xFFE07A22,
        tipoCobro: TipoCobro.horas,
        tarifa: 50,
        duracionMin: 180,
        llevarRestos: false,
        totalDefecto: 150,
        herrIds: [idTractor, idDesbrozadora],
      );
      final tRiego = await crearTarea(
        nombre: 'Revisión de riego',
        icono: '💧',
        color: 0xFF347FAE,
        tipoCobro: TipoCobro.cerrado,
        tarifa: 45,
        duracionMin: 60,
        llevarRestos: false,
        totalDefecto: 45,
        herrIds: [idTijeras],
      );
      final tLimpieza = await crearTarea(
        nombre: 'Limpieza de finca',
        icono: '🧹',
        color: 0xFF5C6B73,
        tipoCobro: TipoCobro.horas,
        tarifa: 25,
        duracionMin: 90,
        llevarRestos: true,
        precioRestos: 15,
        totalDefecto: 52.5,
        herrIds: [idSopladora, idDesbrozadora],
      );
      final tTala = await crearTarea(
        nombre: 'Tala y poda alta',
        icono: '🪓',
        color: 0xFF1F8A8C,
        tipoCobro: TipoCobro.cerrado,
        tarifa: 160,
        duracionMin: 180,
        llevarRestos: true,
        precioRestos: 20,
        totalDefecto: 180,
        herrIds: [idMotosierra, idEscalera, idTijeras],
      );

      // 4. Clientes + tareas rutinarias
      Future<int> crearCliente({
        required String nombre,
        String? telefono,
        String? direccion,
        String? notas,
        List<(int tareaId, int? freqDias, int? durMin, double? precio)>
            rutinarias = const [],
      }) async {
        final clienteId = await _db.into(_db.clientes).insert(
              ClientesCompanion.insert(
                nombre: nombre,
                telefono: Value(telefono),
                direccion: Value(direccion),
                notas: Value(notas),
              ),
            );
        for (final r in rutinarias) {
          await _db.into(_db.clienteTareasRutinarias).insert(
                ClienteTareasRutinariasCompanion.insert(
                  clienteId: clienteId,
                  tareaId: r.$1,
                  frecuenciaDias: Value(r.$2),
                  duracionMin: Value(r.$3),
                  precioAcordado: Value(r.$4),
                ),
              );
        }
        return clienteId;
      }

      final cPaco = await crearCliente(
        nombre: 'Paco García',
        telefono: '666 123 990',
        direccion: 'Chalet Los Pinos, 3 · Bergondo',
        notas: 'Entrar por el portalón lateral. Tocar timbre si está cerrado.',
        rutinarias: [
          (tCesped, 15, 180, 75),
          (tSeto, 60, 120, 95),
        ],
      );
      final cLuis = await crearCliente(
        nombre: 'Luis Fernández',
        telefono: '612 345 678',
        direccion: 'Lugar de Obre, 14 · Paderne',
        notas: 'Cuidado con el perro al abrir el portalón verde.',
        rutinarias: [(tCesped, 15, 150, 62.5)],
      );
      final cMarta = await crearCliente(
        nombre: 'Marta Gómez',
        telefono: '622 110 908',
        direccion: 'Rúa Nova, 8 · Betanzos',
        notas: 'Programador de riego en el cobertizo trasero.',
        rutinarias: [(tRiego, 30, 60, 45)],
      );
      final cJose = await crearCliente(
        nombre: 'José Manuel',
        telefono: '633 889 120',
        direccion: 'Camiño da Igrexa, 22 · Miño',
        notas: 'Seto alto en la linde sur, llevar escalera grande.',
        rutinarias: [(tSeto, 45, 150, 110)],
      );
      final cEva = await crearCliente(
        nombre: 'Eva Castro',
        telefono: '644 210 334',
        direccion: 'Estrada Xeral, 5 · Paderne',
        notas: 'Suele pagar por Bizum.',
        rutinarias: [(tLimpieza, 30, 90, 40)],
      );
      final cFinca = await crearCliente(
        nombre: 'Finca Norte',
        telefono: '655 700 412',
        direccion: 'Monte de San Xiao s/n · Paderne',
        notas: 'Llave del candado debajo de la piedra junto al poste.',
        rutinarias: [(tDesbroce, 60, 180, 150)],
      );

      // 5. Citas repartidas por toda la semana actual (L-S)
      final ahora = DateTime.now();
      final hoy = DateTime(ahora.year, ahora.month, ahora.day);
      final lunes = hoy.subtract(Duration(days: hoy.weekday - 1));

      DateTime diaSemana(int offsetDesdeLunes, int hora, [int min = 0]) =>
          DateTime(lunes.year, lunes.month, lunes.day + offsetDesdeLunes, hora,
              min);

      Future<void> crearCita({
        required int clienteId,
        required DateTime inicio,
        required DateTime fin,
        required EstadoCita estado,
        required bool llevarRestos,
        double? precioRestos,
        required double importeFinal,
        String? notas,
        required int tareaId,
        required String nombreTarea,
        required double precioTarea,
        required List<int> herrIds,
      }) async {
        final citaId = await _db.into(_db.citas).insert(
              CitasCompanion.insert(
                clienteId: clienteId,
                fechaInicio: inicio,
                fechaFin: fin,
                estado: Value(estado),
                llevarRestos: Value(llevarRestos),
                precioRestos: Value(llevarRestos ? precioRestos : null),
                importeFinal: Value(importeFinal),
                fechaCobro: Value(
                  estado == EstadoCita.terminadaCobrada ? fin : null,
                ),
                notas: Value(notas),
              ),
            );
        await _db.into(_db.citaTareas).insert(
              CitaTareasCompanion.insert(
                citaId: citaId,
                tareaId: tareaId,
                nombreGuardado: nombreTarea,
                precioGuardado: Value(precioTarea),
              ),
            );
        for (final hId in herrIds) {
          await _db.into(_db.citaHerramientas).insert(
                CitaHerramientasCompanion.insert(
                  citaId: citaId,
                  herramientaId: hId,
                ),
              );
        }
      }

      // Lunes: 2 citas (1 cobrada + 1 pendiente anterior si hoy > lunes)
      await crearCita(
        clienteId: cLuis,
        inicio: diaSemana(0, 9, 0),
        fin: diaSemana(0, 11, 30),
        estado: EstadoCita.terminadaCobrada,
        llevarRestos: true,
        precioRestos: 15,
        importeFinal: 77.5,
        notas: 'Portalón verde.',
        tareaId: tCesped,
        nombreTarea: 'Cortar césped y bordes',
        precioTarea: 62.5,
        herrIds: [idCortacesped, idDesbrozadora, idSopladora],
      );
      await crearCita(
        clienteId: cMarta,
        inicio: diaSemana(0, 16, 0),
        fin: diaSemana(0, 17, 0),
        estado: EstadoCita.terminadaCobrada,
        llevarRestos: false,
        importeFinal: 45,
        tareaId: tRiego,
        nombreTarea: 'Revisión de riego',
        precioTarea: 45,
        herrIds: [idTijeras],
      );

      // Martes: 2 citas (1 pendiente anterior + 1 terminada sin cobrar)
      await crearCita(
        clienteId: cJose,
        inicio: diaSemana(1, 9, 30),
        fin: diaSemana(1, 12, 0),
        estado: EstadoCita.pendiente,
        llevarRestos: true,
        precioRestos: 20,
        importeFinal: 110,
        notas: 'Llevar escalera grande.',
        tareaId: tSeto,
        nombreTarea: 'Podar seto',
        precioTarea: 90,
        herrIds: [idCortasetos, idEscalera, idSopladora],
      );
      await crearCita(
        clienteId: cEva,
        inicio: diaSemana(1, 16, 0),
        fin: diaSemana(1, 17, 30),
        estado: EstadoCita.terminadaSinCobrar,
        llevarRestos: true,
        precioRestos: 15,
        importeFinal: 55,
        notas: 'Paga por Bizum esta semana.',
        tareaId: tLimpieza,
        nombreTarea: 'Limpieza de finca',
        precioTarea: 40,
        herrIds: [idSopladora, idDesbrozadora],
      );

      // Miércoles: mañana fuerte con tractor
      await crearCita(
        clienteId: cFinca,
        inicio: diaSemana(2, 9, 0),
        fin: diaSemana(2, 12, 0),
        estado: EstadoCita.pendiente,
        llevarRestos: false,
        importeFinal: 150,
        tareaId: tDesbroce,
        nombreTarea: 'Desbroce con tractor',
        precioTarea: 150,
        herrIds: [idTractor, idDesbrozadora],
      );

      // Jueves: mañana Paco + tarde Marta
      await crearCita(
        clienteId: cPaco,
        inicio: diaSemana(3, 10, 0),
        fin: diaSemana(3, 13, 0),
        estado: EstadoCita.pendiente,
        llevarRestos: true,
        precioRestos: 15,
        importeFinal: 90,
        tareaId: tCesped,
        nombreTarea: 'Cortar césped y bordes',
        precioTarea: 75,
        herrIds: [idCortacesped, idDesbrozadora, idSopladora],
      );
      await crearCita(
        clienteId: cMarta,
        inicio: diaSemana(3, 17, 0),
        fin: diaSemana(3, 18, 0),
        estado: EstadoCita.pendiente,
        llevarRestos: false,
        importeFinal: 45,
        tareaId: tRiego,
        nombreTarea: 'Revisión de riego',
        precioTarea: 45,
        herrIds: [idTijeras],
      );

      // Viernes: tala alta
      await crearCita(
        clienteId: cJose,
        inicio: diaSemana(4, 9, 30),
        fin: diaSemana(4, 12, 30),
        estado: EstadoCita.pendiente,
        llevarRestos: true,
        precioRestos: 20,
        importeFinal: 180,
        notas: 'Avisar 10 minutos antes de llegar.',
        tareaId: tTala,
        nombreTarea: 'Tala y poda alta',
        precioTarea: 160,
        herrIds: [idMotosierra, idEscalera, idTijeras],
      );

      // Sábado: para que hoy también tenga contenido
      await crearCita(
        clienteId: cPaco,
        inicio: diaSemana(5, 10, 0),
        fin: diaSemana(5, 12, 0),
        estado: EstadoCita.pendiente,
        llevarRestos: true,
        precioRestos: 20,
        importeFinal: 115,
        tareaId: tSeto,
        nombreTarea: 'Podar seto',
        precioTarea: 95,
        herrIds: [idCortasetos, idEscalera, idSopladora],
      );
    });
  }
}