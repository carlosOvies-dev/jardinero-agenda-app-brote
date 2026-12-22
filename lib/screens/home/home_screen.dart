import 'package:brote/core/routes.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static const List<String> _titles = [
    'Agenda',
    'Clientes',
    'Catálogo de Tareas',
  ];

  void _mostrarProximamente(String seccion) {
    Navigator.pop(context); // Cierra el Drawer
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$seccion estará disponible próximamente'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _titles[_selectedIndex],
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      drawer: Drawer(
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
              onTap: () => _mostrarProximamente('Trabajadores / Ayudantes'),
            ),
            ListTile(
              leading: const Text('💰', style: TextStyle(fontSize: 22)),
              title: const Text('Balance y Gastos'),
              subtitle: const Text('Próximamente'),
              onTap: () => _mostrarProximamente('Balance y Gastos'),
            ),
            ListTile(
              leading: const Text('☁️', style: TextStyle(fontSize: 22)),
              title: const Text('Copia de seguridad'),
              subtitle: const Text('Próximamente'),
              onTap: () => _mostrarProximamente('Copia de seguridad'),
            ),
          ],
        ),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: const [
          _PlaceholderTab(icono: '📅', titulo: 'Agenda'),
          _PlaceholderTab(icono: '🏡', titulo: 'Clientes'),
          _PlaceholderTab(icono: '🌿', titulo: 'Catálogo de Tareas'),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: 'Agenda',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline),
            selectedIcon: Icon(Icons.people),
            label: 'Clientes',
          ),
          NavigationDestination(
            icon: Icon(Icons.grass_outlined),
            selectedIcon: Icon(Icons.grass),
            label: 'Tareas',
          ),
        ],
      ),
    );
  }
}

class _PlaceholderTab extends StatelessWidget {
  final String icono;
  final String titulo;

  const _PlaceholderTab({required this.icono, required this.titulo});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(icono, style: const TextStyle(fontSize: 48)),
          const SizedBox(height: 12),
          Text(
            titulo,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ],
      ),
    );
  }
}