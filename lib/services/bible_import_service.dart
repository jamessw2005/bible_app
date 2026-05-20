import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';

class BibleImportService {

  static Future importBible() async {

    final box = Hive.box('bible');

    if (box.get("installed") == true) return;

    final raw =
        await rootBundle.loadString(
      'assets/bible/bible_irv.json',
    );

    final data =
        jsonDecode(raw);

    for (var key in data.keys) {

      await box.put(
        key,
        data[key],
      );

    }

    await box.put("installed", true);

  }

}