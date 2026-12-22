import 'package:flutter/foundation.dart';
import 'package:brote/services/citas_service.dart';

class CitasProvider extends ChangeNotifier {
  final CitasService _service;

  CitasProvider(this._service);
}