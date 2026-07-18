import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/user.dart';
import '../models/booking.dart';
import '../models/report.dart';

class DatabaseHelper {

  static final DatabaseHelper instance = DatabaseHelper ._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {

    if (_database != null) return _database!;

    _database = await _initDB('trotro_track.db');

    return _database!;

  }

  Future<Database> _initDB(String filePath) async {

    final dbPath = await getDatabasesPath();

    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );

  }

  Future _createDB(Database db, int version) async {

    await db.execute('''
    CREATE TABLE users(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      fullName TEXT,
      email TEXT,
      phoneNumber TEXT,
      password TEXT
    )
    ''');

    await db.execute('''
    CREATE TABLE bookings(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      passengerName TEXT,
      origin TEXT,
      destination TEXT,
      fare TEXT,
      seatNumber TEXT,
      driverName TEXT,
      driverPhone TEXT,
      vehicleColor TEXT,
      plateNumber TEXT,
      paymentMethod TEXT,
      bookingDate TEXT,
      bookingTime TEXT,
      ticketNumber TEXT
    )
    ''');

    await db.execute('''
    CREATE TABLE reports(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      bookingId INTEGER,
      category TEXT,
      description TEXT,
      rating INTEGER,
      reportDate TEXT
    )
    ''');

  }

  //---------------- USERS ----------------//

  Future<int> registerUser(User user) async {

    final db = await instance.database;

    return await db.insert(
      'users',
      user.toMap(),
    );

  }

  Future<User?> loginUser(
      String email,
      String password,
      ) async {

    final db = await instance.database;

    final result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );

    if (result.isNotEmpty) {
      return User.fromMap(result.first);
    }

    return null;

  }

  //---------------- BOOKINGS ----------------//

  Future<int> insertBooking(Booking booking) async {

    final db = await instance.database;

    return await db.insert(
      'bookings',
      booking.toMap(),
    );

  }

  Future<List<Booking>> getBookings() async {

    final db = await instance.database;

    final result = await db.query(
      'bookings',
      orderBy: 'id DESC',
    );

    return result
        .map((json) => Booking.fromMap(json))
        .toList();

  }

  //---------------- REPORTS ----------------//

  Future<int> insertReport(Report report) async {

    final db = await instance.database;

    return await db.insert(
      'reports',
      report.toMap(),
    );

  }

  Future<List<Report>> getReports() async {

    final db = await instance.database;

    final result = await db.query(
      'reports',
      orderBy: 'id DESC',
    );

    return result
        .map((json) => Report.fromMap(json))
        .toList();

  }

  //---------------- CLOSE DATABASE ----------------//

  Future close() async {

    final db = await instance.database;

    db.close();

  }

}