import 'package:flutter/material.dart';
import 'presentacion/layout/pagina_principal.dart';

class AppRutas extends StatelessWidget {
  const AppRutas({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Rutas',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const PaginaPrincipal(),
    );
  }
}
