enum EstadoCitaCalendario {
  pendiente,
  terminadaSinCobrar,
  terminadaCobrada,
  cancelada,
}

class CitaCalendario {
  final int id;
  final String clienteNombre;
  final String? clienteTelefono;
  final String? clienteDireccion;
  final String? fotoCasaPath;
  final String tareaNombre;
  final String icono;
  final int color;
  final DateTime inicio;
  final DateTime fin;
  final bool llevarRestos;
  final List<String> herramientas;
  final String? desgloseCobro;
  final double? importeEstimado;
  final String? notas;
  final EstadoCitaCalendario estado;

  const CitaCalendario({
    required this.id,
    required this.clienteNombre,
    this.clienteTelefono,
    this.clienteDireccion,
    this.fotoCasaPath,
    required this.tareaNombre,
    required this.icono,
    required this.color,
    required this.inicio,
    required this.fin,
    this.llevarRestos = false,
    this.herramientas = const [],
    this.desgloseCobro,
    this.importeEstimado,
    this.notas,
    this.estado = EstadoCitaCalendario.pendiente,
  });

  double get duracionHoras => fin.difference(inicio).inMinutes / 60.0;

  String get nombreCorto {
    final partes = clienteNombre.trim().split(RegExp(r'\s+'));
    return partes.isEmpty ? clienteNombre : partes.first;
  }

  /// Es pendiente de un día anterior a hoy (sin cerrar ni cancelar)
  bool get esPendienteAnterior {
    if (estado != EstadoCitaCalendario.pendiente) return false;
    final ahora = DateTime.now();
    final inicioHoy = DateTime(ahora.year, ahora.month, ahora.day);
    return inicio.isBefore(inicioHoy);
  }

  CitaCalendario copyWith({
    DateTime? inicio,
    DateTime? fin,
    EstadoCitaCalendario? estado,
  }) {
    return CitaCalendario(
      id: id,
      clienteNombre: clienteNombre,
      clienteTelefono: clienteTelefono,
      clienteDireccion: clienteDireccion,
      fotoCasaPath: fotoCasaPath,
      tareaNombre: tareaNombre,
      icono: icono,
      color: color,
      inicio: inicio ?? this.inicio,
      fin: fin ?? this.fin,
      llevarRestos: llevarRestos,
      herramientas: herramientas,
      desgloseCobro: desgloseCobro,
      importeEstimado: importeEstimado,
      notas: notas,
      estado: estado ?? this.estado,
    );
  }

  /// Única fuente de datos de prueba (coherente entre calendario y pendientes)
  static List<CitaCalendario> generarCitasPrueba() {
    final ahora = DateTime.now();
    final hoy = DateTime(ahora.year, ahora.month, ahora.day);

    DateTime diaRelativo(int offsetDias, int hora, [int min = 0]) =>
        DateTime(hoy.year, hoy.month, hoy.day + offsetDias, hora, min);

    return [
      // Hace 3 días: pendiente (saldrá en Pendientes anteriores y en su día con reloj)
      CitaCalendario(
        id: 1,
        clienteNombre: 'Luis Fernández',
        clienteTelefono: '612 345 678',
        clienteDireccion: 'Lugar de Obre, 14 · Paderne',
        tareaNombre: 'Cortar césped y bordes',
        icono: '🌿',
        color: 0xFF398653,
        inicio: diaRelativo(-3, 9, 0),
        fin: diaRelativo(-3, 11, 30),
        llevarRestos: true,
        herramientas: ['Cortacésped', 'Desbrozadora', 'Sopladora'],
        desgloseCobro: '2,5h × 25 €/h + 15 € restos',
        importeEstimado: 77.5,
        notas: 'Entrar por el portalón verde. Cuidado con el perro al abrir.',
        estado: EstadoCitaCalendario.pendiente,
      ),

      // Hace 2 días: terminada y cobrada (NO sale en pendientes, lleva doble check)
      CitaCalendario(
        id: 2,
        clienteNombre: 'Marta Gómez',
        clienteTelefono: '622 110 908',
        clienteDireccion: 'Rúa Nova, 8 · Betanzos',
        tareaNombre: 'Revisión de riego',
        icono: '💧',
        color: 0xFF347FAE,
        inicio: diaRelativo(-2, 16, 0),
        fin: diaRelativo(-2, 17, 0),
        herramientas: ['Caja herramientas', 'Llave de paso'],
        desgloseCobro: 'Precio cerrado',
        importeEstimado: 45,
        notas: 'Programador en el cobertizo trasero.',
        estado: EstadoCitaCalendario.terminadaCobrada,
      ),

      // Hace 2 días: pendiente (saldrá en Pendientes anteriores)
      CitaCalendario(
        id: 3,
        clienteNombre: 'José Manuel',
        clienteTelefono: '633 889 120',
        clienteDireccion: 'Camiño da Igrexa, 22 · Miño',
        tareaNombre: 'Podar seto',
        icono: '✂️',
        color: 0xFFB66B51,
        inicio: diaRelativo(-2, 9, 30),
        fin: diaRelativo(-2, 12, 0),
        llevarRestos: true,
        herramientas: ['Cortasetos', 'Escalera', 'Sopladora'],
        desgloseCobro: 'Precio cerrado + 20 € restos',
        importeEstimado: 110,
        notas: 'Seto alto en la linde sur, llevar escalera grande.',
        estado: EstadoCitaCalendario.pendiente,
      ),

      // Ayer: terminada sin cobrar (lleva cartera ámbar, NO sale en pendientes anteriores)
      CitaCalendario(
        id: 4,
        clienteNombre: 'Eva Castro',
        clienteTelefono: '644 210 334',
        clienteDireccion: 'Estrada Xeral, 5 · Paderne',
        tareaNombre: 'Limpieza de finca',
        icono: '🧹',
        color: 0xFF5C6B73,
        inicio: diaRelativo(-1, 12, 0),
        fin: diaRelativo(-1, 13, 30),
        herramientas: ['Sopladora', 'Rastrillo'],
        desgloseCobro: '1,5h × 25 €/h',
        importeEstimado: 37.5,
        notas: 'Dijo que paga por Bizum esta semana.',
        estado: EstadoCitaCalendario.terminadaSinCobrar,
      ),

      // Ayer: pendiente (saldrá en Pendientes anteriores)
      CitaCalendario(
        id: 5,
        clienteNombre: 'Finca Norte',
        clienteTelefono: '655 700 412',
        clienteDireccion: 'Monte de San Xiao s/n',
        tareaNombre: 'Desbroce con tractor',
        icono: '🚜',
        color: 0xFFE07A22,
        inicio: diaRelativo(-1, 16, 0),
        fin: diaRelativo(-1, 18, 30),
        llevarRestos: true,
        herramientas: ['Tractor cortacésped', 'Desbrozadora'],
        desgloseCobro: '2,5h × 50 €/h',
        importeEstimado: 125,
        notas: 'Llave del candado debajo de la piedra junto al poste.',
        estado: EstadoCitaCalendario.pendiente,
      ),

      // Hoy: mañana y tarde
      CitaCalendario(
        id: 6,
        clienteNombre: 'Paco García',
        clienteTelefono: '666 123 990',
        clienteDireccion: 'Chalet Los Pinos, 3 · Bergondo',
        tareaNombre: 'Césped y bordes',
        icono: '🌿',
        color: 0xFF398653,
        inicio: diaRelativo(0, 10, 0),
        fin: diaRelativo(0, 13, 0),
        llevarRestos: true,
        herramientas: ['Cortacésped', 'Desbrozadora', 'Sopladora'],
        desgloseCobro: '3h × 25 €/h + 15 € restos',
        importeEstimado: 90,
        notas: 'Entrar por el portalón lateral. Tocar timbre si está cerrado.',
        estado: EstadoCitaCalendario.pendiente,
      ),
      CitaCalendario(
        id: 7,
        clienteNombre: 'Ana López',
        clienteTelefono: '677 543 210',
        clienteDireccion: 'Aldea de Abaixo, 11 · Paderne',
        tareaNombre: 'Podar parra',
        icono: '✂️',
        color: 0xFFB66B51,
        inicio: diaRelativo(0, 17, 0),
        fin: diaRelativo(0, 19, 0),
        herramientas: ['Tijeras de poda', 'Escalera'],
        desgloseCobro: 'Precio cerrado',
        importeEstimado: 80,
        estado: EstadoCitaCalendario.pendiente,
      ),

      // Mañana
      CitaCalendario(
        id: 8,
        clienteNombre: 'Mar Blanco',
        clienteTelefono: '688 901 234',
        clienteDireccion: 'Urbanización O Souto, 19',
        tareaNombre: 'Mantenimiento general',
        icono: '🌿',
        color: 0xFF398653,
        inicio: diaRelativo(1, 9, 0),
        fin: diaRelativo(1, 11, 0),
        herramientas: ['Cortacésped', 'Sopladora'],
        desgloseCobro: '2h × 25 €/h',
        importeEstimado: 50,
        estado: EstadoCitaCalendario.pendiente,
      ),

      // En 2 días
      CitaCalendario(
        id: 9,
        clienteNombre: 'Pedro Ruiz',
        clienteTelefono: '699 321 654',
        clienteDireccion: 'Cruceiro de Sada, 4',
        tareaNombre: 'Tala de árbol',
        icono: '🪓',
        color: 0xFF1F8A8C,
        inicio: diaRelativo(2, 10, 0),
        fin: diaRelativo(2, 12, 30),
        llevarRestos: true,
        herramientas: ['Motosierra', 'Escalera', 'Cuerdas'],
        desgloseCobro: 'Precio cerrado + 20 € restos',
        importeEstimado: 180,
        notas: 'Árbol inclinado cerca del muro. Avisar antes de llegar.',
        estado: EstadoCitaCalendario.pendiente,
      ),
    ];
  }
}