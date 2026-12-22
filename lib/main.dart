import 'package:material_ui/material_ui.dart';
import 'package:brote/core/app.dart';
import 'package:brote/data/app_database.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final db = AppDatabase();
  runApp(BroteApp(db: db));
}