import 'package:brote/core/routes.dart';
import 'package:brote/screens/agenda_screen.dart';
import 'package:brote/screens/clientes_screen.dart';
import 'package:brote/screens/tareas_screen.dart';
import 'package:brote/widgets/home/home_bottom_nav.dart';
import 'package:brote/widgets/home/home_drawer.dart';
import 'package:material_ui/material_ui.dart';

class _HomeTab {
  final String titulo;
  final Widget pantalla;
  final String? textoBoton;
  final String? rutaNuevo;

  const _HomeTab({
    required this.titulo,
    required this.pantalla,
    this.textoBoton,
    this.rutaNuevo,
  });
}

class _HomeTabConfig {
  static const lista = <_HomeTab>[
    _HomeTab(
      titulo: 'Agenda',
      pantalla: AgendaScreen(),
      textoBoton: 'Nueva',
      rutaNuevo: AppRoutes.citaForm,
    ),
    _HomeTab(
      titulo: 'Clientes',
      pantalla: ClientesScreen(),
      textoBoton: 'Nuevo',
      rutaNuevo: AppRoutes.clienteForm,
    ),
    _HomeTab(
      titulo: 'Tareas',
      pantalla: TareasScreen(),
      textoBoton: 'Nueva',
      rutaNuevo: AppRoutes.tareaForm,
    ),
  ];
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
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
          if (tabActual.rutaNuevo != null)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: FilledButton.tonalIcon(
                onPressed: () {
                  Navigator.of(context).pushNamed(tabActual.rutaNuevo!);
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