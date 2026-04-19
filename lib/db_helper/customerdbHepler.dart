import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:customer_registration/model/customer.dart';
class CustomerDbHelper{
  static final CustomerDbHelper _instance = CustomerDbHelper._internal();
  factory CustomerDbHelper() => _instance;
  CustomerDbHelper._internal();
  Database? _database;

  Future<Database> get database async {
    if(_database != null){
      return _database!;
    }
    _database = await _initDatabase();
    return _database!;
  }
  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'customer.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE customers (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT,
      surname TEXT,
      age TEXT,
      city TEXT
      )
    ''');
  }
  Future<int> insert(Customer customer) async {
    final db = await database;
    return await db.insert('customers', customer.toJson());
  }

  Future<List<Customer>> getCustomers() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('customers');

    return List.generate(maps.length, (i){
      return Customer.fromJson(maps[i]);
    });
  }
  Future<int> update(Customer customer) async {
    final db = await database;
    return await db.update('customers', customer.toJson(),where: 'id = ?', whereArgs: [customer.id]);
  }

  Future<int> delete(int id) async {
    final db = await database;
    return await db.delete('customers', where: 'id = ?', whereArgs: [id]);
  }
}