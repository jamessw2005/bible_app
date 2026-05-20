import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class BookmarkService {

  static Future saveBookmark(
    int bookId,
    int chapter,
    int verse,
    String text,
    String bookName,
  ) async {

    final prefs =
        await SharedPreferences.getInstance();

    final key = "bookmarks";

    List bookmarks =
        jsonDecode(prefs.getString(key) ?? "[]");

    bookmarks.add({

      "bookId": bookId,
      "chapter": chapter,
      "verse": verse,
      "text": text,
      "bookName": bookName,

    });

    await prefs.setString(
        key, jsonEncode(bookmarks));

  }

  static Future removeBookmark(
    int bookId,
    int chapter,
    int verse,
  ) async {

    final prefs =
        await SharedPreferences.getInstance();

    List bookmarks =
        jsonDecode(
            prefs.getString("bookmarks") ?? "[]");

    bookmarks.removeWhere((b) =>
        b["bookId"] == bookId &&
        b["chapter"] == chapter &&
        b["verse"] == verse);

    await prefs.setString(
        "bookmarks", jsonEncode(bookmarks));

  }

  static Future<List> getBookmarks() async {

    final prefs =
        await SharedPreferences.getInstance();

    return jsonDecode(
        prefs.getString("bookmarks") ?? "[]");

  }

}