import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:brote/core/routes.dart';
import 'package:brote/data/app_database.dart';
import 'package:brote/providers/providers.dart';
import 'package:brote/theme/app_theme.dart';

class BroteApp extends StatelessWidget {
  final AppDatabase db;

  const BroteApp({super.key, required this.db});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: buildAppProviders(db),
      child: MaterialApp(
        title: 'Brote',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: AppRoutes.home,
        routes: AppRoutes.routes,
      ),
    );
  }
}