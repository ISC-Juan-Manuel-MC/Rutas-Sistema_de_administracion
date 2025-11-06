import 'package:flutter/material.dart';
import '../../../datos/servicio_configuracion.dart';

class PaginaConfiguracion extends StatefulWidget {
  final void Function(String)? onActualizarSucursal;

  const PaginaConfiguracion({super.key, this.onActualizarSucursal});

  @override
  State<PaginaConfiguracion> createState() => _PaginaConfiguracionState();
}

class _PaginaConfiguracionState extends State<PaginaConfiguracion> {
  final controladorNombre = TextEditingController();
  bool cargando = true;

  @override
  void initState() {
    super.initState();
    _cargarDatos();
  }

  Future<void> _cargarDatos() async {
    final nombre = await ServicioConfiguracion.obtenerNombreSucursal();
    controladorNombre.text =
        nombre ?? 'Sistema de transporte público de Zamora';
    setState(() => cargando = false);
  }

  Future<void> _guardarCambios() async {
    final nuevoNombre = controladorNombre.text.trim();
    if (nuevoNombre.isEmpty) return;

    await ServicioConfiguracion.actualizarNombreSucursal(nuevoNombre);
    widget.onActualizarSucursal?.call(nuevoNombre);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Configuración guardada correctamente.'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (cargando) {
      return const Center(child: CircularProgressIndicator());
    }

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Configuración del sistema',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.indigo,
            ),
          ),
          const SizedBox(height: 20),
          TextFormField(
            controller: controladorNombre,
            decoration: const InputDecoration(
              labelText: 'Nombre de la sucursal',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: _guardarCambios,
            icon: const Icon(Icons.save),
            label: const Text('Guardar cambios'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
