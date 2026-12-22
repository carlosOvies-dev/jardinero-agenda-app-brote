import 'package:flutter/foundation.dart';
import 'package:brote/services/tareas_service.dart';

class TareasProvider extends ChangeNotifier {
  final TareasService _service;

  TareasProvider(this._service);
}