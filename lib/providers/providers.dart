import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:brote/data/app_database.dart';
import 'package:brote/providers/citas_provider.dart';
import 'package:brote/providers/clientes_provider.dart';
import 'package:brote/providers/herramientas_provider.dart';
import 'package:brote/providers/tareas_provider.dart';
import 'package:brote/services/citas_service.dart';
import 'package:brote/services/clientes_service.dart';
import 'package:brote/services/herramientas_service.dart';
import 'package:brote/services/tareas_service.dart';

List<SingleChildWidget> buildAppProviders(AppDatabase db) {
  return [
    ChangeNotifierProvider(
      create: (_) => ClientesProvider(ClientesService(db))..cargarClientes(),
    ),
    ChangeNotifierProvider(
      create: (_) => TareasProvider(TareasService(db))..cargarTareas(),
    ),
    ChangeNotifierProvider(
      create: (_) => HerramientasProvider(HerramientasService(db))..cargarHerramientas(),
    ),
    ChangeNotifierProvider(
      create: (_) => CitasProvider(CitasService(db))..cargarMes(DateTime.now()),
    ),
    
  ];
}