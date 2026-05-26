import 'dart:convert';
import 'package:sembast/sembast.dart';
import 'db_helper.dart';
import '../destination_model.dart';

class CulinaryRepository {
  final DBHelper _dbHelper = DBHelper.instance;
  final _store = DBHelper.culinaryStore;

  Future<void> insertAllCulinary(List<CulinaryItem> items) async {
    final db = await _dbHelper.database;
    await db.transaction((txn) async {
      for (final c in items) {
        await _store.record(c.id).put(txn, {
          'id': c.id,
          'name': c.name,
          'image_url': c.imageUrl,
          'rating': c.rating,
          'category': c.category,
          'tags': jsonEncode(c.tags),
          'description': c.description,
          'price_range': c.priceRange,
          'location': c.location,
        });
      }
    });
  }

  Future<List<CulinaryItem>> getAllCulinary() async {
    final db = await _dbHelper.database;
    final records = await _store.find(db);
    return records.map((r) => _mapToCulinary(r.value)).toList();
  }

  Future<List<CulinaryItem>> getCulinaryByCategory(String category) async {
    final db = await _dbHelper.database;
    final finder = Finder(filter: Filter.equals('category', category));
    final records = await _store.find(db, finder: finder);
    return records.map((r) => _mapToCulinary(r.value)).toList();
  }

  CulinaryItem _mapToCulinary(Map<String, dynamic> map) {
    return CulinaryItem(
      id: map['id'],
      name: map['name'],
      imageUrl: map['image_url'],
      rating: map['rating'],
      category: map['category'],
      tags: List<String>.from(jsonDecode(map['tags'])),
      description: map['description'],
      priceRange: map['price_range'],
      location: map['location'],
    );
  }
}