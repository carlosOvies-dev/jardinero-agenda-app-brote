import 'package:material_ui/material_ui.dart';
import 'package:brote/core/routes.dart';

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
            onTap: () => _mostrarProximamente(context, 'Trabajadores / Ayudantes'),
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
        ],
      ),
    );
  }
}