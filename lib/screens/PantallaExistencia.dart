import 'package:flutter/material.dart';
import '../Producto.dart';
import '../inventario_db.dart';

class PantallaExistencia extends StatefulWidget {
  const PantallaExistencia({super.key});

  @override
  State<PantallaExistencia> createState() => _PantallaExistenciaState();
}

class _PantallaExistenciaState extends State<PantallaExistencia> {
  List<Producto> productos = [];

  @override
  void initState() {
    super.initState();
    _cargarProductos();
  }

  Future<void> _cargarProductos() async {
    final datos = await InventarioDB.obtenerProductos();
    setState(() {
      productos = datos.map((e) => Producto.fromMap(e)).toList();
    });
  }

  double get totalFrescos =>
      productos.fold(0, (sum, p) => sum + p.totalFresco);

  double get totalDevueltos =>
      productos.fold(0, (sum, p) => sum + p.totalDevuelto);

  double get ganancia => totalFrescos - totalDevueltos;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Existencia')),
      body: Column(
        children: [
          Expanded(
            child: productos.isEmpty
                ? const Center(child: Text('No hay productos'))
                : SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: const [
                  DataColumn(label: Text('Producto')),
                  DataColumn(label: Text('Precio venta')),
                  DataColumn(label: Text('Costo')),
                  DataColumn(label: Text('Cant. fresco')),
                  DataColumn(label: Text('Total fresco')),
                  DataColumn(label: Text('Cant. devuelto')),
                  DataColumn(label: Text('Total devuelto')),
                ],
                rows: productos.map((p) {
                  return DataRow(cells: [
                    DataCell(Text(p.nombre)),
                    DataCell(Text('\$${p.precioVenta.toStringAsFixed(2)}')),
                    DataCell(Text('\$${p.costo.toStringAsFixed(2)}')),
                    DataCell(Text('${p.cantidadFresco}')),
                    DataCell(Text('\$${p.totalFresco.toStringAsFixed(2)}')),
                    DataCell(Text('${p.cantidadDevuelto}')),
                    DataCell(Text('\$${p.totalDevuelto.toStringAsFixed(2)}')),
                  ]);
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Ganancia: \$${ganancia.toStringAsFixed(2)}',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ElevatedButton.icon(
            onPressed: () async {
              // Vamos a mostrar un diálogo para agregar producto
              final resultado = await showDialog<Map<String, dynamic>>(
                context: context,
                builder: (context) => const _DialogoAgregarProducto(),
              );

              if (resultado != null) {
                // Insertar en base de datos
                await InventarioDB.insertarProducto(resultado);
                await _cargarProductos(); // refrescar lista
              }
            },
            icon: const Icon(Icons.add),
            label: const Text('Agregar Existencia'),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _DialogoAgregarProducto extends StatefulWidget {
  const _DialogoAgregarProducto({super.key});

  @override
  State<_DialogoAgregarProducto> createState() => _DialogoAgregarProductoState();
}

class _DialogoAgregarProductoState extends State<_DialogoAgregarProducto> {
  final _formKey = GlobalKey<FormState>();
  final _nombreCtrl = TextEditingController();
  final _precioVentaCtrl = TextEditingController();
  final _costoCtrl = TextEditingController();
  final _cantidadFrescoCtrl = TextEditingController();
  final _cantidadDevueltoCtrl = TextEditingController();

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _precioVentaCtrl.dispose();
    _costoCtrl.dispose();
    _cantidadFrescoCtrl.dispose();
    _cantidadDevueltoCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Agregar Producto'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _campoTexto(_nombreCtrl, 'Nombre', validator: (v) => v == null || v.isEmpty ? 'Requerido' : null),
              _campoTexto(_precioVentaCtrl, 'Precio de venta', tipo: TextInputType.number, validator: (v) {
                if (v == null || v.isEmpty) return 'Requerido';
                if (double.tryParse(v) == null) return 'Número inválido';
                return null;
              }),
              _campoTexto(_costoCtrl, 'Costo', tipo: TextInputType.number, validator: (v) {
                if (v == null || v.isEmpty) return 'Requerido';
                if (double.tryParse(v) == null) return 'Número inválido';
                return null;
              }),
              _campoTexto(_cantidadFrescoCtrl, 'Cantidad producto fresco', tipo: TextInputType.number, validator: (v) {
                if (v == null || v.isEmpty) return 'Requerido';
                if (int.tryParse(v) == null) return 'Número inválido';
                return null;
              }),
              _campoTexto(_cantidadDevueltoCtrl, 'Cantidad producto devuelto', tipo: TextInputType.number, validator: (v) {
                if (v == null || v.isEmpty) return 'Requerido';
                if (int.tryParse(v) == null) return 'Número inválido';
                return null;
              }),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              Navigator.pop(context, {
                'nombre': _nombreCtrl.text,
                'precio_venta': double.parse(_precioVentaCtrl.text),
                'costo': double.parse(_costoCtrl.text),
                'cantidad_fresco': int.parse(_cantidadFrescoCtrl.text),
                'cantidad_devuelto': int.parse(_cantidadDevueltoCtrl.text),
              });
            }
          },
          child: const Text('Agregar'),
        ),
      ],
    );
  }

  Widget _campoTexto(TextEditingController ctrl, String label,
      {TextInputType tipo = TextInputType.text, String? Function(String?)? validator}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextFormField(
        controller: ctrl,
        keyboardType: tipo,
        decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
        validator: validator,
      ),
    );
  }
}
