import 'package:brote/data/app_database.dart';

class TareaConHerramientas {
  final TareasCatalogoData tarea;
  final List<int> herramientaIds;

  const TareaConHerramientas({
    required this.tarea,
    required this.herramientaIds,
  });
}