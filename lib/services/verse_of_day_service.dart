import 'package:hive/hive.dart';
import '../data/verse_of_day_refs.dart';
import 'books_offline_service.dart';

class VerseOfDayService {

  static Map<String, dynamic> getTodayVerse() {

    final days =
        DateTime.now()
            .millisecondsSinceEpoch ~/
        Duration.millisecondsPerDay;

    final index =
        days % VerseOfDayRefs.list.length;

    final ref =
        VerseOfDayRefs.list[index];

    final box =
        Hive.box('bible');

    final chapter =
        box.get(
          "${ref['book']}_${ref['chapter']}",
          defaultValue: [],
        );

    final verse =
        chapter.firstWhere(
          (v) => v['verse'] == ref['verse'],
          orElse: () => {},
        );

    return {

      "bookId": ref['book'],

      "bookName":
          BooksOfflineService.getBookName(
              ref['book']!),

      "chapter": ref['chapter'],

      "verse": ref['verse'],

      "text":
          verse['text'] ?? "",

    };

  }

}