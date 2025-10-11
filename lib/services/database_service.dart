import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/booking.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'beauty_salon.db');
    
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createTables,
    );
  }

  Future<void> _createTables(Database db, int version) async {
    await db.execute('''
      CREATE TABLE bookings (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        customerName TEXT NOT NULL,
        customerAge INTEGER NOT NULL,
        services TEXT NOT NULL,
        products TEXT,
        serviceType TEXT NOT NULL,
        promotionalCode TEXT,
        finalAmount REAL NOT NULL,
        dateOfVisit INTEGER NOT NULL,
        previousVisits INTEGER NOT NULL DEFAULT 0
      )
    ''');
  }

  // Insert a new booking
  Future<int> insertBooking(Booking booking) async {
    final db = await database;
    return await db.insert('bookings', booking.toMap());
  }

  // Get all bookings
  Future<List<Booking>> getAllBookings() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'bookings',
      orderBy: 'dateOfVisit DESC',
    );

    return List.generate(maps.length, (i) {
      return Booking.fromMap(maps[i]);
    });
  }

  // Get bookings with filters
  Future<List<Booking>> getFilteredBookings({
    List<String>? serviceTypes, // Filter by service types (Premium, Urgent)
    double? minimumAmount, // Filter by minimum amount
  }) async {
    final db = await database;
    String whereClause = '';
    List<dynamic> whereArgs = [];

    if (serviceTypes != null && serviceTypes.isNotEmpty) {
      if (whereClause.isNotEmpty) whereClause += ' AND ';
      
      // Create placeholders for IN clause
      String placeholders = serviceTypes.map((e) => '?').join(',');
      whereClause += 'serviceType IN ($placeholders)';
      whereArgs.addAll(serviceTypes);
    }

    if (minimumAmount != null) {
      if (whereClause.isNotEmpty) whereClause += ' AND ';
      whereClause += 'finalAmount > ?';
      whereArgs.add(minimumAmount);
    }

    final List<Map<String, dynamic>> maps = await db.query(
      'bookings',
      where: whereClause.isNotEmpty ? whereClause : null,
      whereArgs: whereArgs.isNotEmpty ? whereArgs : null,
      orderBy: 'dateOfVisit DESC',
    );

    return List.generate(maps.length, (i) {
      return Booking.fromMap(maps[i]);
    });
  }

  // Get booking by customer name to calculate previous visits
  Future<int> getPreviousVisitsByCustomer(String customerName) async {
    final db = await database;
    final result = await db.query(
      'bookings',
      where: 'customerName = ?',
      whereArgs: [customerName],
    );
    return result.length;
  }

  // Update a booking
  Future<int> updateBooking(Booking booking) async {
    final db = await database;
    return await db.update(
      'bookings',
      booking.toMap(),
      where: 'id = ?',
      whereArgs: [booking.id],
    );
  }

  // Delete a booking
  Future<int> deleteBooking(int id) async {
    final db = await database;
    return await db.delete(
      'bookings',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Get total bookings count
  Future<int> getBookingsCount() async {
    final db = await database;
    final result = await db.rawQuery('SELECT COUNT(*) as count FROM bookings');
    return result.first['count'] as int;
  }

  // Get total revenue
  Future<double> getTotalRevenue() async {
    final db = await database;
    final result = await db.rawQuery('SELECT SUM(finalAmount) as total FROM bookings');
    return (result.first['total'] as double?) ?? 0.0;
  }

  // Clear all bookings (for testing purposes)
  Future<int> clearAllBookings() async {
    final db = await database;
    return await db.delete('bookings');
  }

  // Close the database
  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
    }
  }
}