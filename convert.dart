import 'dart:convert';
import 'dart:io';

void main() async {

  final lines =
      await File('assets/bible/verses_import.csv')
          .readAsLines();

  lines.removeAt(0);

  Map<String, List> bible = {};

  for (var line in lines) {

    if (line.trim().isEmpty) continue;

    /// Proper parsing

    final parts = line.split(',');

    final book =
        int.parse(parts[1]);

    final chapter =
        int.parse(parts[2]);

    final verse =
        int.parse(parts[3]);

    String text =
        parts.sublist(4, parts.length - 1)
            .join(',');

    /// CLEAN IRV TEXT

    text = text

        .replaceAll('¶', '')

        .replaceAll('"', '')

        .replaceAll(',Marathi', '')

        .trim();

    final key =
        "${book}_$chapter";

    bible.putIfAbsent(key, () => []);

    bible[key]!.add({

      "verse": verse,

      "text": text,

    });

  }

  await File('bible_irv.json')

      .writeAsString(

    const JsonEncoder.withIndent('  ')

        .convert(bible),

  );

  print("IRV JSON created successfully");

}