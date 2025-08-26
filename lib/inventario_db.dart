import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class InventarioDB {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  static Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'inventario.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // Tabla productos
        await db.execute('''
          CREATE TABLE productos (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nombre TEXT NOT NULL,
            precio_venta REAL NOT NULL,
            costo REAL NOT NULL,
            cantidad_fresco INTEGER NOT NULL,
            cantidad_devuelto INTEGER NOT NULL
          );
        ''');

        // Tabla clientes
        await db.execute('''
          CREATE TABLE clientes (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nombre_cliente TEXT NOT NULL,
            dia TEXT NOT NULL
          );
        ''');
      },
    );
  }

  // Funciones básicas para insertar, obtener, actualizar y eliminar

  // Productos
  static Future<int> insertarProducto(Map<String, dynamic> producto) async {
    final db = await database;
    return await db.insert('productos', producto);
  }

  static Future<List<Map<String, dynamic>>> obtenerProductos() async {
    final db = await database;
    return await db.query('productos');
  }

  // Clientes
  static Future<int> insertarCliente(Map<String, dynamic> cliente) async {
    final db = await database;
    return await db.insert('clientes', cliente);
  }

  static Future<List<Map<String, dynamic>>> obtenerClientes() async {
    final db = await database;
    return await db.query('clientes');
  }
}
