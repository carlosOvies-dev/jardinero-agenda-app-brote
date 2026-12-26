import 'package:brote/core/routes.dart';
import 'package:brote/providers/citas_provider.dart';
import 'package:brote/providers/clientes_provider.dart';
import 'package:brote/providers/herramientas_provider.dart';
import 'package:brote/providers/tareas_provider.dart';
import 'package:brote/services/datos_prueba_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  void _mostrarProximamente(BuildContext context, String seccion) {
    final messenger = ScaffoldMessenger.of(context);
    Navigator.pop(context);
    messenger.showSnackBar(
      SnackBar(
        content: Text('$seccion estará disponible próximamente'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _cargarDatosPrueba(BuildContext context) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cargar datos de prueba'),
        content: const Text(
          'Se borrarán los datos actuales y se cargarán herramientas, '
          'tareas, clientes y citas de ejemplo.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Cargar'),
          ),
        ],
      ),
    );

    if (confirmar != true || !context.mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    final datosService =
        Provider.of<DatosPruebaService>(context, listen: false);
    final herrProv = Provider.of<HerramientasProvider>(context, listen: false);
    final tareasProv = Provider.of<TareasProvider>(context, listen: false);
    final clientesProv = Provider.of<ClientesProvider>(context, listen: false);
    final citasProv = Provider.of<CitasProvider>(context, listen: false);

    Navigator.pop(context); // Cierra el Drawer

    await datosService.cargarDatosDemo();
    await Future.wait([
      herrProv.cargarHerramientas(),
      tareasProv.cargarTareas(),
      clientesProv.cargarClientes(),
      citasProv.cargarMes(DateTime.now(), forzar: true),
    ]);

    messenger.showSnackBar(
      const SnackBar(
        content: Text('Datos de prueba cargados correctamente.'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text('🌿', style: TextStyle(fontSize: 36)),
                SizedBox(height: 8),
                Text(
                  'Brote',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Agenda de Jardinería',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Text('🔧', style: TextStyle(fontSize: 22)),
            title: const Text('Herramientas y maquinaria'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, AppRoutes.herramientas);
            },
          ),
          const Divider(),
          ListTile(
            leading: const Text('👷', style: TextStyle(fontSize: 22)),
            title: const Text('Trabajadores / Ayudantes'),
            subtitle: const Text('Próximamente'),
            onTap: () =>
                _mostrarProximamente(context, 'Trabajadores / Ayudantes'),
          ),
          ListTile(
            leading: const Text('💰', style: TextStyle(fontSize: 22)),
            title: const Text('Balance y Gastos'),
            subtitle: const Text('Próximamente'),
            onTap: () => _mostrarProximamente(context, 'Balance y Gastos'),
          ),
          ListTile(
            leading: const Text('☁️', style: TextStyle(fontSize: 22)),
            title: const Text('Copia de seguridad'),
            subtitle: const Text('Próximamente'),
            onTap: () => _mostrarProximamente(context, 'Copia de seguridad'),
          ),
          const Divider(),
          ListTile(
            leading: const Text('🧪', style: TextStyle(fontSize: 22)),
            title: const Text('Cargar datos de prueba'),
            subtitle: const Text('Reinicia y rellena la BD con ejemplos'),
            onTap: () => _cargarDatosPrueba(context),
          ),
        ],
      ),
    );
  }
}