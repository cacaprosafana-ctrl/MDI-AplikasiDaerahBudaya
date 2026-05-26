import 'package:sembast/sembast.dart';
import 'db_helper.dart';
import '../destination_model.dart';

class ReviewRepository {
  final DBHelper _dbHelper = DBHelper.instance;
  final _store = DBHelper.reviewsStore;

  Future<void> insertAllReviews(List<Review> reviews) async {
    final db = await _dbHelper.database;
    await db.transaction((txn) async {
      for (final r in reviews) {
        await _store.record(r.id).put(txn, {
          'id': r.id,
          'destination_id': r.destinationId,
          'user_name': r.userName,
          'user_avatar': r.userAvatar,
          'rating': r.rating,
          'comment': r.comment,
          'date': r.date,
        });
      }
    });
  }

  Future<List<Review>> getReviewsByDestination(String destinationId) async {
    final db = await _dbHelper.database;
    final finder = Finder(filter: Filter.equals('destination_id', destinationId));
    final records = await _store.find(db, finder: finder);
    return records.map((r) => Review(
      id: r.value['id'],
      destinationId: r.value['destination_id'],
      userName: r.value['user_name'],
      userAvatar: r.value['user_avatar'],
      rating: r.value['rating'],
      comment: r.value['comment'],
      date: r.value['date'],
    )).toList();
  }
}