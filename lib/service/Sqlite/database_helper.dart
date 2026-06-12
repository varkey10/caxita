import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  Database? _db;

  Future<Database> get database async {
    _db ??= await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'caxita_flights.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, _) async {
        await db.execute('''
          CREATE TABLE flight_trips (
            id          INTEGER PRIMARY KEY AUTOINCREMENT,
            trip_key    TEXT NOT NULL UNIQUE,
            total       REAL NOT NULL,
            currency    TEXT NOT NULL,
            is_refundable INTEGER NOT NULL DEFAULT 0,
            refund_label  TEXT NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE flight_journeys (
            id               INTEGER PRIMARY KEY AUTOINCREMENT,
            trip_key         TEXT NOT NULL,
            duration_hours   INTEGER NOT NULL DEFAULT 0,
            duration_minutes INTEGER NOT NULL DEFAULT 0,
            FOREIGN KEY (trip_key) REFERENCES flight_trips(trip_key)
          )
        ''');

        await db.execute('''
          CREATE TABLE flight_segments (
            id             INTEGER PRIMARY KEY AUTOINCREMENT,
            journey_id     INTEGER NOT NULL,
            airline_name   TEXT NOT NULL,
            airline_code   TEXT NOT NULL,
            departure_code TEXT NOT NULL,
            departure_time TEXT,
            arrival_code   TEXT NOT NULL,
            arrival_time   TEXT,
            FOREIGN KEY (journey_id) REFERENCES flight_journeys(id)
          )
        ''');
      },
    );
  }
}
