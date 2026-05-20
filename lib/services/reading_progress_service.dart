import 'package:shared_preferences/shared_preferences.dart';

class ReadingProgressService {

  static Future saveProgress(
      int bookId,
      int chapter,
      String bookName
      ) async {

    final prefs = await SharedPreferences.getInstance();

    await prefs.setInt("bookId", bookId);
    await prefs.setInt("chapter", chapter);
    await prefs.setString("bookName", bookName);

  }

  static Future<Map?> getProgress() async {

    final prefs = await SharedPreferences.getInstance();

    final bookId = prefs.getInt("bookId");
    final chapter = prefs.getInt("chapter");
    final bookName = prefs.getString("bookName");

    if (bookId == null) return null;

    return {
      "bookId": bookId,
      "chapter": chapter,
      "bookName": bookName,
    };

  }

}