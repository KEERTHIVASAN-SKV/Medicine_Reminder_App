import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart';
import 'dart:io';

class DBService {
  static Database? _db;

  static void initializeDesktop() {
    // Initialize FFI for Windows, Linux, macOS (skip on web)
    try {
      if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
        sqfliteFfiInit();
        databaseFactory = databaseFactoryFfi;
      }
    } catch (e) {
      // Ignore errors on web platform
      print('Desktop initialization skipped: $e');
    }
  }

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'medicine.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE medicines(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT,
          dosage TEXT,
          time TEXT,
          days INTEGER
        )
        ''');
      },
    );
  }

  Future<void> insertMedicine(Map<String, dynamic> data) async {
    try {
      final db = await database;
      // Validate data
      if (data['name'] == null || data['name'].toString().isEmpty) {
        throw Exception('Medicine name is required');
      }
      if (data['dosage'] == null || data['dosage'].toString().isEmpty) {
        throw Exception('Dosage is required');
      }
      if (data['time'] == null || data['time'].toString().isEmpty) {
        throw Exception('Time is required');
      }
      if (data['days'] == null || data['days'] == 0) {
        throw Exception('Days must be specified');
      }

      final result = await db.insert('medicines', data);
      print('Medicine inserted with ID: $result');
    } catch (e) {
      print('Database error: $e');
      rethrow;
    }
  }

  Future<List<Map<String, dynamic>>> getMedicines() async {
    final db = await database;
    return await db.query('medicines');
  }

  Future<void> deleteMedicine(int id) async {
    final db = await database;
    await db.delete('medicines', where: 'id=?', whereArgs: [id]);
  }
}