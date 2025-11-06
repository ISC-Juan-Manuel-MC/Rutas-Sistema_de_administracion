import 'package:flutter/material.dart';
import '../../datos/servicio_usuarios.dart';

class ModalUsuario extends StatefulWidget {
  final Map<String, dynamic>? usuario;

  const ModalUsuario({super.key, this.usuario});

  @override
  State<ModalUsuario> createState() => _ModalUsuarioState();
}

class _ModalUsuarioState extends State<ModalUsuario> {
  final _formKey = GlobalKey<FormState>();
  final _nombreCtrl = TextEditingController();
  final _correoCtrl = TextEditingController();

  bool _guardando = false;

  @override
  void initState() {
    super.initState();
    if (widget.usuario != null) {
      _nombreCtrl.text = widget.usuario!['nombre'] ?? '';
      _correoCtrl.text = widget.usuario!['correo'] ?? '';
    }
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _guardando = true);

    final nombre = _nombreCtrl.text.trim();
    final correo = _correoCtrl.text.trim();

    try {
      if (widget.usuario == null) {
        // ➕ Nuevo usuario
        await ServicioUsuarios.agregarUsuario(nombre, correo);
      } else {
        // ✏️ Actualizar usuario
        await ServicioUsuarios.actualizarUsuario(
          widget.usuario!['id'].toString(),
          nombre,
          correo,
        );
      }

      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al guardar: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final esEdicion = widget.usuario != null;

    return AlertDialog(
      title: Text(esEdicion ? 'Editar usuario' : 'Agregar usuario'),
      content: Form(
        key: _formKey,
        child: SizedBox(
          width: 350,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nombreCtrl,
                decoration: const InputDecoration(
                  labelText: 'Nombre',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _correoCtrl,
                decoration: const InputDecoration(
                  labelText: 'Correo electrónico',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return 'Campo obligatorio';
                  }
                  if (!v.contains('@')) {
                    return 'Correo inválido';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _guardando ? null : () => Navigator.pop(context, false),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: _guardando ? null : _guardar,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.indigo,
            foregroundColor: Colors.white,
          ),
          child: _guardando
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(esEdicion ? 'Guardar cambios' : 'Agregar'),
        ),
      ],
    );
  }
}
