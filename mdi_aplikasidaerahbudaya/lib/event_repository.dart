import 'package:sembast/sembast.dart';
import 'db_helper.dart';
import '../destination_model.dart';

class EventRepository {
  final DBHelper _dbHelper = DBHelper.instance;
  final _store = DBHelper.eventsStore;

  Future<void> insertAllEvents(List<EventItem> events) async {
    final db = await _dbHelper.database;
    await db.transaction((txn) async {
      for (final e in events) {
        await _store.record(e.id).put(txn, {
          'id': e.id,
          'name': e.name,
          'image_url': e.imageUrl,
          'date': e.date,
          'location': e.location,
          'time': e.time,
          'description': e.description,
          'is_upcoming': e.isUpcoming,
        });
      }
    });
  }

  Future<List<EventItem>> getAllEvents() async {
    final db = await _dbHelper.database;
    final records = await _store.find(db);
    return records.map((r) => _mapToEvent(r.value)).toList();
  }

  Future<List<EventItem>> getUpcomingEvents() async {
    final db = await _dbHelper.database;
    final finder = Finder(filter: Filter.equals('is_upcoming', true));
    final records = await _store.find(db, finder: finder);
    return records.map((r) => _mapToEvent(r.value)).toList();
  }

  EventItem _mapToEvent(Map<String, dynamic> map) {
    return EventItem(
      id: map['id'],
      name: map['name'],
      imageUrl: map['image_url'],
      date: map['date'],
      location: map['location'],
      time: map['time'],
      description: map['description'],
      isUpcoming: map['is_upcoming'],
    );
  }
}