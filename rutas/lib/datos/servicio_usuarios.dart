import '../core/cliente_supabase.dart';

class ServicioUsuarios {
  static final _tabla = ConfigSupabase.cliente.from('usuarios');

  static Future<List<Map<String, dynamic>>> obtenerUsuarios() async {
    final respuesta = await _tabla.select().order('nombre', ascending: true);
    return List<Map<String, dynamic>>.from(respuesta);
  }

  static Future<void> agregarUsuario(String nombre, String correo) async {
    // Validación: correo no duplicado
    final existe = await _tabla.select().eq('correo', correo).maybeSingle();
    if (existe != null) {
      throw Exception('Ya existe un usuario con este correo.');
    }

    await _tabla.insert({'nombre': nombre, 'correo': correo});
  }

  static Future<void> actualizarUsuario(
      String id, String nombre, String correo) async {
    await _tabla.update({'nombre': nombre, 'correo': correo}).eq('id', id);
  }

  static Future<void> eliminarUsuario(String id) async {
    await _tabla.delete().eq('id', id);
  }
}
