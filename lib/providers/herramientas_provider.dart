import 'package:flutter/foundation.dart';
import 'package:brote/services/herramientas_service.dart';

class HerramientasProvider extends ChangeNotifier {
  final HerramientasService _service;

  HerramientasProvider(this._service);
}