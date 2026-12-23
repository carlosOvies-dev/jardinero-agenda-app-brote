import 'package:brote/data/app_database.dart';

class ClienteConRutinarias {
  final Cliente cliente;
  final List<ClienteTareasRutinaria> rutinarias;

  const ClienteConRutinarias({
    required this.cliente,
    required this.rutinarias,
  });
}

class RutinaClienteInput {
  final int tareaId;
  final int? frecuenciaDias;
  final int? duracionMin;
  final double? precioAcordado;

  const RutinaClienteInput({
    required this.tareaId,
    this.frecuenciaDias,
    this.duracionMin,
    this.precioAcordado,
  });
}