import 'package:brote/screens/tarea_form_screen.dart';
import 'package:brote/screens/tareas_screen.dart';
import 'package:brote/widgets/common/placeholder_tab.dart';
import 'package:brote/widgets/home/home_bottom_nav.dart';
import 'package:brote/widgets/home/home_drawer.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static const _titulos = [
    'Agenda',
    'Clientes',
    'Tareas',
  ];

  static const _pantallas = [
    PlaceholderTab(icono: '📅', titulo: 'Agenda'),
    PlaceholderTab(icono: '🏡', titulo: 'Clientes'),
    TareasScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titulos[_selectedIndex]),
        actions: [
          if (_selectedIndex == 2)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: FilledButton.tonalIcon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const TareaFormScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Nueva'),
              ),
            ),
        ],
      ),
      drawer: const HomeDrawer(),
      body: IndexedStack(
        index: _selectedIndex,
        children: _pantallas,
      ),
      bottomNavigationBar: HomeBottomNav(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
      ),
    );
  }
}