import 'dart:convert';
import 'package:sembast/sembast.dart';
import 'db_helper.dart';
import '../destination_model.dart';

class DestinationRepository {
  final DBHelper _dbHelper = DBHelper.instance;
  final _store = DBHelper.destinationsStore;

  Future<void> insertAllDestinations(List<Destination> destinations) async {
    final db = await _dbHelper.database;
    await db.transaction((txn) async {
      for (final d in destinations) {
        await _store.record(d.id).put(txn, {
          'id': d.id,
          'name': d.name,
          'description': d.description,
          'full_description': d.fullDescription,
          'image_url': d.imageUrl,
          'gallery_images': jsonEncode(d.galleryImages),
          'rating': d.rating,
          'review_count': d.reviewCount,
          'address': d.address,
          'category': d.category,
          'ticket_price': d.ticketPrice,
          'operational_hours': d.operationalHours,
          'facilities': jsonEncode(d.facilities),
          'distance': d.distance,
          'is_open': d.isOpen,
          'latitude': d.latitude,
          'longitude': d.longitude,
        });
      }
    });
  }

  Future<List<Destination>> getAllDestinations() async {
    final db = await _dbHelper.database;
    final records = await _store.find(db);
    return records.map((r) => _mapToDestination(r.value)).toList();
  }

  Future<Destination?> getDestinationById(String id) async {
    final db = await _dbHelper.database;
    final record = await _store.record(id).get(db);
    if (record == null) return null;
    return _mapToDestination(record);
  }

  Future<List<Destination>> getDestinationsByCategory(String category) async {
    final db = await _dbHelper.database;
    final finder = Finder(filter: Filter.equals('category', category));
    final records = await _store.find(db, finder: finder);
    return records.map((r) => _mapToDestination(r.value)).toList();
  }

  Future<List<Destination>> searchDestinations(String query) async {
    final db = await _dbHelper.database;
    final finder = Finder(
      filter: Filter.or([
        Filter.matches('name', query),
        Filter.matches('description', query),
      ]),
    );
    final records = await _store.find(db, finder: finder);
    return records.map((r) => _mapToDestination(r.value)).toList();
  }

  Destination _mapToDestination(Map<String, dynamic> map) {
    return Destination(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      fullDescription: map['full_description'],
      imageUrl: map['image_url'],
      galleryImages: List<String>.from(jsonDecode(map['gallery_images'])),
      rating: map['rating'],
      reviewCount: map['review_count'],
      address: map['address'],
      category: map['category'],
      ticketPrice: map['ticket_price'],
      operationalHours: map['operational_hours'],
      facilities: List<String>.from(jsonDecode(map['facilities'])),
      distance: map['distance'],
      isOpen: map['is_open'],
      reviews: [],
      latitude: map['latitude'],
      longitude: map['longitude'],
    );
  }
}