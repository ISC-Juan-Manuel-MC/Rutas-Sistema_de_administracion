import 'package:flutter/material.dart';
import '../../../datos/servicio_usuarios.dart';
import '../../../widgets/tarjeta_usuario.dart';
import '../../../widgets/modal_usuario.dart';

class PaginaUsuarios extends StatefulWidget {
  const PaginaUsuarios({super.key});

  @override
  State<PaginaUsuarios> createState() => _PaginaUsuariosState();
}

class _PaginaUsuariosState extends State<PaginaUsuarios> {
  late Future<List<Map<String, dynamic>>> _usuariosFuture;

  @override
  void initState() {
    super.initState();
    _cargarUsuarios();
  }

  void _cargarUsuarios() {
    _usuariosFuture = ServicioUsuarios.obtenerUsuarios();
  }

  Future<void> _refrescarLista() async {
    setState(() {
      _cargarUsuarios();
    });
  }

  Future<void> _abrirModal({Map<String, dynamic>? usuario}) async {
    final resultado = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => ModalUsuario(usuario: usuario),
    );

    if (resultado == true) {
      _refrescarLista();
    }
  }

  Future<void> _eliminarUsuario(String id) async {
    final confirmado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar usuario'),
        content:
            const Text('¿Estás seguro de que deseas eliminar este usuario?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirmado != true) return;

    await ServicioUsuarios.eliminarUsuario(id);
    _refrescarLista();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Usuario eliminado correctamente.'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _abrirModal(),
        backgroundColor: Colors.indigo,
        label: const Text('Agregar usuario'),
        icon: const Icon(Icons.person_add),
        foregroundColor: Colors.white,
      ),
      body: RefreshIndicator(
        onRefresh: _refrescarLista,
        child: FutureBuilder<List<Map<String, dynamic>>>(
          future: _usuariosFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(
                child: Text(
                  'Error al cargar usuarios: ${snapshot.error}',
                  style: const TextStyle(color: Colors.red),
                ),
              );
            }

            final usuarios = snapshot.data ?? [];

            if (usuarios.isEmpty) {
              return const Center(
                child: Text('No hay usuarios registrados.'),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: usuarios.length,
              itemBuilder: (context, index) {
                final usuario = usuarios[index];
                return TarjetaUsuario(
                  usuario: usuario,
                  onEditar: () => _abrirModal(usuario: usuario),
                  onEliminar: () =>
                      _eliminarUsuario(usuario['id'].toString()),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
