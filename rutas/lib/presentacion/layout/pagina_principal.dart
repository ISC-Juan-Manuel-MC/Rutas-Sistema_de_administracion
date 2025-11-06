import 'package:flutter/material.dart';
import '../../../datos/servicio_configuracion.dart';
import '../paginas/pagina_usuarios.dart';
import '../paginas/pagina_configuracion.dart';

class PaginaPrincipal extends StatefulWidget {
  const PaginaPrincipal({super.key});

  @override
  State<PaginaPrincipal> createState() => _PaginaPrincipalState();
}

class _PaginaPrincipalState extends State<PaginaPrincipal> {
  int _indiceSeleccionado = 0;
  String nombreSucursal = 'Cargando nombre de sucursal...';

  @override
  void initState() {
    super.initState();
    _cargarNombreSucursal();
  }

  Future<void> _cargarNombreSucursal() async {
    try {
      final nombre = await ServicioConfiguracion.obtenerNombreSucursal();
      setState(() {
        nombreSucursal = nombre ?? 'Sistema de transporte público de Zamora';
      });
    } catch (_) {
      setState(() {
        nombreSucursal = 'Sistema de transporte público de Zamora';
      });
    }
  }

  void _actualizarNombreSucursal(String nuevoNombre) {
    setState(() {
      nombreSucursal = nuevoNombre;
    });
  }

  void _cambiarPagina(int index) {
    setState(() => _indiceSeleccionado = index);
  }

  @override
  Widget build(BuildContext context) {
    final bool esPantallaGrande = MediaQuery.of(context).size.width >= 800;

    final List<Widget> paginas = [
      const PaginaUsuarios(),
      PaginaConfiguracion(onActualizarSucursal: _actualizarNombreSucursal),
    ];

    final List<String> breadcrumbs = [
      'Inicio > Gestión de usuarios',
      'Inicio > Configuración del sistema',
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        titleSpacing: 0,
        toolbarHeight: 80,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                SizedBox(width: 8),
                Icon(Icons.route, color: Colors.white),
                SizedBox(width: 8),
                Text(
                  'Rutas — Sistema de administración',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.only(left: 40),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, animation) {
                  final offsetAnimation = Tween<Offset>(
                    begin: const Offset(0, 0.3),
                    end: Offset.zero,
                  ).animate(animation);
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: offsetAnimation,
                      child: child,
                    ),
                  );
                },
                child: Text(
                  breadcrumbs[_indiceSeleccionado],
                  key: ValueKey<String>(breadcrumbs[_indiceSeleccionado]),
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      drawer: !esPantallaGrande
          ? Drawer(
              elevation: 8,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              child: _buildMenu(),
            )
          : null,
      body: Row(
        children: [
          if (esPantallaGrande)
            Container(
              width: 250,
              color: Colors.indigo.shade50,
              child: _buildMenu(),
            ),
          Expanded(
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  color: Colors.indigo.shade100,
                  child: Center(
                    child: Text(
                      nombreSucursal,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: paginas[_indiceSeleccionado],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenu() {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Container(
          color: Colors.indigo,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Panel Rutas MX',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Panel de administración',
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
        _buildMenuItem(
          index: 0,
          texto: 'Gestión de usuarios',
          icono: Icons.people_alt_outlined,
        ),
        _buildMenuItem(
          index: 1,
          texto: 'Configuración del sistema',
          icono: Icons.settings_outlined,
        ),
      ],
    );
  }

  Widget _buildMenuItem({
    required int index,
    required String texto,
    required IconData icono,
  }) {
    final bool estaSeleccionado = _indiceSeleccionado == index;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: estaSeleccionado
            ? LinearGradient(
                colors: [Colors.indigo.shade300, Colors.indigo.shade700],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        color: estaSeleccionado ? null : Colors.transparent,
      ),
      child: ListTile(
        leading: Icon(
          icono,
          color: estaSeleccionado ? Colors.white : Colors.indigo,
        ),
        title: Text(
          texto,
          style: TextStyle(
            color: estaSeleccionado ? Colors.white : Colors.black87,
            fontWeight:
                estaSeleccionado ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        onTap: () {
          _cambiarPagina(index);
          if (Navigator.canPop(context)) Navigator.pop(context);
        },
      ),
    );
  }
}
