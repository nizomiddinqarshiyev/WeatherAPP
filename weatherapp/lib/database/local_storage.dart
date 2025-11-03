import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/weather_model.dart';

import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//
//   // Web uchun databaseFactory ni belgilaymiz,
//
//   await dotenv.load(fileName: ".env");
//   runApp(const MyApp());
// }



class LocalStorage {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('weather.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    // if (kIsWeb) {
    //   databaseFactory = databaseFactoryFfiWeb;
    // }
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    // databaseFactory = databaseFactoryFfi
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE if not exists weather(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        cityName TEXT,
        temperature REAL,
        mainCondition TEXT,
        windSpeed REAL,
        humidity INTEGER,
        updatedAt TEXT
      )
    ''');
  }

  Future<void> saveWeather(WeatherModel weather) async {
    final db = await database;
    await db.insert('weather', {
      'cityName': weather.cityName,
      'temperature': weather.temperature,
      'mainCondition': weather.mainCondition,
      'windSpeed': weather.windSpeed,
      'humidity': weather.humidity,
      'updatedAt': DateTime.now().toIso8601String(),
    });
  }

  Future<WeatherModel?> getLastWeather() async {
    final db = await database;
    final result = await db.query('weather', orderBy: 'id DESC', limit: 1);

    if (result.isNotEmpty) {
      final data = result.first;
      return WeatherModel(
        cityName: data['cityName'] as String,
        temperature: data['temperature'] as double,
        mainCondition: data['mainCondition'] as String,
        windSpeed: data['windSpeed'] as double,
        humidity: data['humidity'] as int,
      );
    }
    return null;
  }
}
