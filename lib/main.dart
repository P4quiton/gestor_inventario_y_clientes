import 'package:flutter/material.dart';
import 'package:inventario/screens/PantallaExistencia.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Inventario',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const PantallaPrincipal(),
    );
  }
}

class PantallaPrincipal extends StatelessWidget {
  const PantallaPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestión de Inventario'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.count(
          crossAxisCount: 2, // 2 columnas
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 2.3, // Más ancho que alto
          children: [
            _boton(context, 'Existencia', Colors.green, () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PantallaExistencia()),
              );
            }),
            _boton(context, 'Venta y Total', Colors.orange, () {}),
            _boton(context, 'Cliente Nuevo', Colors.blue, () {}),
            _boton(context, 'Eliminar', Colors.red, () {}),
            _boton(context, 'Lunes', Colors.grey.shade300, () {}),
            _boton(context, 'Martes', Colors.grey.shade300, () {}),
            _boton(context, 'Miércoles', Colors.grey.shade300, () {}),
            _boton(context, 'Jueves', Colors.grey.shade300, () {}),
            _boton(context, 'Viernes', Colors.grey.shade300, () {}),
            _boton(context, 'Sábado', Colors.grey.shade300, () {}),
          ],
        ),
      ),
    );
  }

  Widget _boton(BuildContext context, String texto, Color color, VoidCallback onTap) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.black,
        textStyle: const TextStyle(fontSize: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      ),
      child: Text(
        texto,
        textAlign: TextAlign.center,
      ),
    );
  }
}
