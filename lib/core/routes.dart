import 'package:brote/screens/home/home_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:brote/screens/herramientas_screen.dart';


class AppRoutes {
  static const String home = '/';
  static const String herramientas = '/herramientas';

  static Map<String, WidgetBuilder> get routes => {
        home: (_) => const HomeScreen(),
        herramientas: (_) => const HerramientasScreen(),
      };
}