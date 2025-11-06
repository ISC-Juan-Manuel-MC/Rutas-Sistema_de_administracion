import '../core/cliente_supabase.dart';

class ServicioConfiguracion {
  static final _tabla = ConfigSupabase.cliente.from('configuracion');

  /// Obtiene el nombre de la sucursal desde la base de datos
  static Future<String?> obtenerNombreSucursal() async {
    final respuesta = await _tabla
        .select('valor')
        .eq('clave', 'nombre_sucursal')
        .limit(1);
    if (respuesta.isEmpty) return null;
    return respuesta.first['valor'] as String?;
  }

  /// Actualiza o inserta el nombre de la sucursal
  static Future<void> actualizarNombreSucursal(String nuevoNombre) async {
    final existente =
        await _tabla.select().eq('clave', 'nombre_sucursal').maybeSingle();

    if (existente == null) {
      await _tabla.insert({'clave': 'nombre_sucursal', 'valor': nuevoNombre});
    } else {
      await _tabla.update({'valor': nuevoNombre}).eq('clave', 'nombre_sucursal');
    }
  }
}
