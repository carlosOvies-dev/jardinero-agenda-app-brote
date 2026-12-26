import 'package:brote/core/app.dart';
import 'package:brote/data/app_database.dart';
import 'package:brote/providers/citas_provider.dart';
import 'package:brote/providers/clientes_provider.dart';
import 'package:brote/providers/herramientas_provider.dart';
import 'package:brote/providers/tareas_provider.dart';
import 'package:brote/services/citas_service.dart';
import 'package:brote/services/clientes_service.dart';
import 'package:brote/services/herramientas_service.dart';
import 'package:brote/services/tareas_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:brote/services/datos_prueba_service.dart';

class MisProviders extends StatelessWidget {
  final AppDatabase db;

  const MisProviders({super.key, required this.db});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ClientesProvider(ClientesService(db))..cargarClientes(),
        ),
        ChangeNotifierProvider(
          create: (_) => TareasProvider(TareasService(db))..cargarTareas(),
        ),
        ChangeNotifierProvider(
          create: (_) =>
              HerramientasProvider(HerramientasService(db))..cargarHerramientas(),
        ),
        ChangeNotifierProvider(
          create: (_) => CitasProvider(CitasService(db))..cargarMes(DateTime.now()),
        ),
        Provider<DatosPruebaService>.value(
          value: DatosPruebaService(db),
        ),
      ],
      child: const BroteApp(),
    );
  }
}