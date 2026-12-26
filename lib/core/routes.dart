import 'package:brote/screens/cita_form_screen.dart';
import 'package:brote/screens/cliente_form_screen.dart';
import 'package:brote/screens/herramientas_screen.dart';
import 'package:brote/screens/home/home_screen.dart';
import 'package:brote/screens/tarea_form_screen.dart';
import 'package:material_ui/material_ui.dart';

class AppRoutes {
  static const String home = '/';
  static const String herramientas = '/herramientas';
  static const String tareaForm = '/tarea-form';
  static const String clienteForm = '/cliente-form';
  static const String citaForm = '/cita-form';

  static Map<String, WidgetBuilder> get routes => {
        home: (_) => const HomeScreen(),
        herramientas: (_) => const HerramientasScreen(),
        tareaForm: (_) => const TareaFormScreen(),
        clienteForm: (_) => const ClienteFormScreen(),
        citaForm: (_) => const CitaFormScreen(),
      };
}