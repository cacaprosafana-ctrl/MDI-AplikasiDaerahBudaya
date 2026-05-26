import 'package:cloud_firestore/cloud_firestore.dart';
import 'app_data.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  DatabaseService._init();

  final _db = FirebaseFirestore.instance;

  Future<bool> _isSeeded() async {
    final doc = await _db.collection('_meta').doc('seeded').get();
    return doc.exists;
  }

  Future<void> _markSeeded() async {
    await _db.collection('_meta').doc('seeded').set({'done': true});
  }

  Future<void> initDatabase() async {
    if (await _isSeeded()) return;

    // Upload destinations
    final batch1 = _db.batch();
    for (final d in AppData.destinations) {
      final ref = _db.collection('destinations').doc(d.id);
      batch1.set(ref, {
        'id': d.id,
        'name': d.name,
        'description': d.description,
        'full_description': d.fullDescription,
        'image_url': d.imageUrl,
        'gallery_images': d.galleryImages,
        'rating': d.rating,
        'review_count': d.reviewCount,
        'address': d.address,
        'category': d.category,
        'ticket_price': d.ticketPrice,
        'operational_hours': d.operationalHours,
        'facilities': d.facilities,
        'distance': d.distance,
        'is_open': d.isOpen,
        'latitude': d.latitude,
        'longitude': d.longitude,
      });
    }
    await batch1.commit();

    // Upload reviews
    final batch2 = _db.batch();
    for (final d in AppData.destinations) {
      for (final r in d.reviews) {
        final ref = _db.collection('reviews').doc(r.id);
        batch2.set(ref, {
          'id': r.id,
          'destination_id': r.destinationId,
          'user_name': r.userName,
          'user_avatar': r.userAvatar,
          'rating': r.rating,
          'comment': r.comment,
          'date': r.date,
        });
      }
    }
    await batch2.commit();

    // Upload culinary
    final batch3 = _db.batch();
    for (final c in AppData.culinaryItems) {
      final ref = _db.collection('culinary').doc(c.id);
      batch3.set(ref, {
        'id': c.id,
        'name': c.name,
        'image_url': c.imageUrl,
        'rating': c.rating,
        'category': c.category,
        'tags': c.tags,
        'description': c.description,
        'price_range': c.priceRange,
        'location': c.location,
      });
    }
    await batch3.commit();

    // Upload events
    final batch4 = _db.batch();
    for (final e in AppData.events) {
      final ref = _db.collection('events').doc(e.id);
      batch4.set(ref, {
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
    await batch4.commit();

    // Upload quiz
    final batch5 = _db.batch();
    for (final q in AppData.quizQuestions) {
      final ref = _db.collection('quiz_questions').doc(q.id);
      batch5.set(ref, {
        'id': q.id,
        'question': q.question,
        'options': q.options,
        'correct_index': q.correctIndex,
        'explanation': q.explanation,
        'image_url': q.imageUrl,
      });
    }
    await batch5.commit();

    await _markSeeded();
    print('✅ Firestore seeded!');
  }
}