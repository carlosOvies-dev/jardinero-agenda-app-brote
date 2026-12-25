import 'package:brote/data/app_database.dart';
import 'package:brote/providers/providers.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final db = AppDatabase();
  runApp(MisProviders(db: db));
}