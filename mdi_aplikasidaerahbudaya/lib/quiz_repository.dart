import 'dart:convert';
import 'package:sembast/sembast.dart';
import 'db_helper.dart';
import '../destination_model.dart';

class QuizRepository {
  final DBHelper _dbHelper = DBHelper.instance;
  final _store = DBHelper.quizStore;

  Future<void> insertAllQuestions(List<QuizQuestion> questions) async {
    final db = await _dbHelper.database;
    await db.transaction((txn) async {
      for (final q in questions) {
        await _store.record(q.id).put(txn, {
          'id': q.id,
          'question': q.question,
          'options': jsonEncode(q.options),
          'correct_index': q.correctIndex,
          'explanation': q.explanation,
          'image_url': q.imageUrl,
        });
      }
    });
  }

  Future<List<QuizQuestion>> getAllQuestions() async {
    final db = await _dbHelper.database;
    final records = await _store.find(db);
    return records.map((r) => QuizQuestion(
      id: r.value['id'],
      question: r.value['question'],
      options: List<String>.from(jsonDecode(r.value['options'])),
      correctIndex: r.value['correct_index'],
      explanation: r.value['explanation'],
      imageUrl: r.value['image_url'],
    )).toList();
  }
}