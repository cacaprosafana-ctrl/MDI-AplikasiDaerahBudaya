import 'package:sembast/sembast.dart';
import 'package:sembast_web/sembast_web.dart';

class DBHelper {
  static final DBHelper instance = DBHelper._init();
  static Database? _database;

  DBHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('pesona_semarang.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final factory = databaseFactoryWeb;
    return await factory.openDatabase(fileName);
  }

  // Store references
  static StoreRef<String, Map<String, dynamic>> get destinationsStore =>
      stringMapStoreFactory.store('destinations');

  static StoreRef<String, Map<String, dynamic>> get reviewsStore =>
      stringMapStoreFactory.store('reviews');

  static StoreRef<String, Map<String, dynamic>> get culinaryStore =>
      stringMapStoreFactory.store('culinary');

  static StoreRef<String, Map<String, dynamic>> get eventsStore =>
      stringMapStoreFactory.store('events');

  static StoreRef<String, Map<String, dynamic>> get quizStore =>
      stringMapStoreFactory.store('quiz_questions');

  Future<void> close() async {
    await _database?.close();
    _database = null;
  }
}