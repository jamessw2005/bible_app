import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class HighlightService {

  static String _key(
    int bookId,
    int chapter,
    int verse,
  ) =>
      "highlight_${bookId}_${chapter}_${verse}";

  // static Future save(
  //   int bookId,
  //   int chapter,
  //   int verse,
  //   int color,
  //   String style,
  // ) async {

  //   final prefs =
  //       await SharedPreferences.getInstance();

  //   final data = {

  //     "color": color,
  //     "style": style,

  //   };

  //   await prefs.setString(
  //     _key(bookId, chapter, verse),
  //     jsonEncode(data),
  //   );

  // }
  static Future save(
    int bookId,
    int chapter,
    int verse,
    int color,
    String style,
    String text,
    String bookName,
  ) async {

    final prefs =
        await SharedPreferences.getInstance();

    final data = {

      "bookId": bookId,
      "chapter": chapter,
      "verse": verse,
      "color": color,
      "style": style,
      "text": text,
      "bookName": bookName,

    };

    await prefs.setString(
      _key(bookId, chapter, verse),
      jsonEncode(data),
    );

  }

  static Future<Map?> load(
    int bookId,
    int chapter,
    int verse,
  ) async {

    final prefs =
        await SharedPreferences.getInstance();

    final data =
        prefs.getString(
            _key(bookId, chapter, verse));

    if (data == null) return null;

    return jsonDecode(data);

  }

  static Future remove(
    int bookId,
    int chapter,
    int verse,
  ) async {

    final prefs =
        await SharedPreferences.getInstance();

    await prefs.remove(
        _key(bookId, chapter, verse));

  }
  
   /// 🔥 GET ALL HIGHLIGHTS (NEW)
  static Future<List<Map<String, dynamic>>> getAllHighlights() async {

    final prefs =
        await SharedPreferences.getInstance();

    final keys = prefs.getKeys();

    List<Map<String, dynamic>> all = [];

    for (var key in keys) {

      if (key.startsWith("highlight_")) {

        final data = prefs.getString(key);

        if (data != null) {

          final decoded =
              jsonDecode(data);

          final map = Map<String, dynamic>.from(decoded);

if (map.containsKey("text") &&
    map.containsKey("bookName")) {
  all.add(map);
}

        }

      }

    }

    /// Optional: reverse to show latest first
    return all.reversed.toList();

  }

}