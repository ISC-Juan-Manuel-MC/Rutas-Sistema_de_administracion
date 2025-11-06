import 'package:flutter/material.dart';
import 'core/cliente_supabase.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ConfigSupabase.inicializar();
  runApp(const AppRutas());
}
