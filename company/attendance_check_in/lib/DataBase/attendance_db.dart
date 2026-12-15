import 'package:attendance_check_in/model/data_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AttendanceDb {
  static final AttendanceDb instance = AttendanceDb();
  AttendanceDb();

  Database? _db;

  Future<Database> get db async => _db ??= await _open();

  Future<Database> _open() async {
    final path = join(await getDatabasesPath(), 'attendance.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, _) => db.execute('''
      CREATE TABLE attendance(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      date TEXT NOT NULL UNIQUE,
      checkin TEXT NOT NULL,
      checkout TEXT,
      imagePath TEXT NOT NULL,
      latitude REAL NOT NULL,
      longitude REAL NOT NULL)
      '''),
    );
  }                       

  Future<void> insert(DataModel m) async {
    final d = await db;
    await d.insert('attendance', m.toMap()..remove('id'));
  }

  Future<void> update(DataModel m) async {
    final d = await db;
    await d.update('attendance', m.toMap(), where: 'id = ?', whereArgs: [m.id]);
  }

  Future<List<DataModel>> getAll() async {
    final d = await db;
    final rows = await d.query('attendance', orderBy: 'date DESC, id DESC');
    return rows.map(DataModel.fromMap).toList();
  }

}
