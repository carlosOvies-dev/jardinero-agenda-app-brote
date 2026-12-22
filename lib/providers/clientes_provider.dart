import 'package:flutter/foundation.dart';
import 'package:brote/services/clientes_service.dart';

class ClientesProvider extends ChangeNotifier {
  final ClientesService _service;

  ClientesProvider(this._service);
}