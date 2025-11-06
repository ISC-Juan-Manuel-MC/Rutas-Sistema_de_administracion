import 'package:flutter/material.dart';

class TarjetaUsuario extends StatelessWidget {
  final Map<String, dynamic> usuario;
  final VoidCallback? onEditar;
  final VoidCallback? onEliminar;

  const TarjetaUsuario({
    super.key,
    required this.usuario,
    this.onEditar,
    this.onEliminar,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(usuario['nombre'] ?? 'Sin nombre'),
        subtitle: Text(usuario['correo'] ?? ''),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: onEditar,
              icon: const Icon(Icons.edit, color: Colors.blue),
            ),
            IconButton(
              onPressed: onEliminar,
              icon: const Icon(Icons.delete, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
