import 'package:supabase_flutter/supabase_flutter.dart';
import 'constantes.dart';

class ConfigSupabase {
  static final cliente = Supabase.instance.client;

  /// Inicializa la conexión a Supabase usando las constantes globales.
  static Future<void> inicializar() async {
    await Supabase.initialize(
      url: Constantes.supabaseUrl,
      anonKey: Constantes.supabaseAnonKey,
    );
  }
}
