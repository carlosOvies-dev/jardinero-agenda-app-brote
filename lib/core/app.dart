import 'package:brote/core/routes.dart';
import 'package:brote/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class BroteApp extends StatelessWidget {
  const BroteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Brote',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.home,
      routes: AppRoutes.routes,
    );
  }
}