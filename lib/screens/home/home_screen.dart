import 'package:brote/screens/cliente_form_screen.dart';
import 'package:brote/screens/clientes_screen.dart';
import 'package:brote/screens/tarea_form_screen.dart';
import 'package:brote/screens/tareas_screen.dart';
import 'package:brote/widgets/common/placeholder_tab.dart';
import 'package:brote/widgets/home/home_bottom_nav.dart';
import 'package:brote/widgets/home/home_drawer.dart';
import 'package:material_ui/material_ui.dart';
import 'package:brote/screens/agenda_screen.dart';

class _HomeTab {
  final String titulo;
  final Widget pantalla;
  final String? textoBoton;
  final Widget Function()? formularioNuevo;

  const _HomeTab({
    required this.titulo,
    required this.pantalla,
    this.textoBoton,
    this.formularioNuevo,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeTabConfig {
  static final lista = <_HomeTab>[
    const _HomeTab(
      titulo: 'Agenda',
      pantalla: const AgendaScreen(),
    ),
    _HomeTab(
      titulo: 'Clientes',
      pantalla: const ClientesScreen(),
      textoBoton: 'Nuevo',
      formularioNuevo: () => const ClienteFormScreen(),
    ),
    _HomeTab(
      titulo: 'Tareas',
      pantalla: const TareasScreen(),
      textoBoton: 'Nueva',
      formularioNuevo: () => const TareaFormScreen(),
    ),
  ];
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final tabActual = _HomeTabConfig.lista[_selectedIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(tabActual.titulo),
        actions: [
          if (tabActual.formularioNuevo != null)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: FilledButton.tonalIcon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => tabActual.formularioNuevo!(),
                    ),
                  );
                },
                icon: const Icon(Icons.add, size: 18),
                label: Text(tabActual.textoBoton ?? 'Nuevo'),
              ),
            ),
        ],
      ),
      drawer: const HomeDrawer(),
      body: IndexedStack(
        index: _selectedIndex,
        children: _HomeTabConfig.lista.map((t) => t.pantalla).toList(),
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