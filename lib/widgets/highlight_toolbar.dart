import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import '../services/share_image_service.dart';
import '../services/bookmark_service.dart';

class HighlightToolbar extends StatelessWidget {

  final int bookId;
  final int chapter;
  final int verse;
  final String text;
  final String bookName;

  final Function(Color, String) onHighlight;
  final Function() onRemove;

  const HighlightToolbar({

    super.key,

    required this.bookId,
    required this.chapter,
    required this.verse,
    required this.text,
    required this.bookName,

    required this.onHighlight,
    required this.onRemove,

  });

  @override
  Widget build(BuildContext context) {

    final colors = [

      const Color(0xFFFFF59D),
      const Color(0xFFA5D6A7),
      const Color(0xFF90CAF9),
      const Color(0xFFF48FB1),

    ];

    final verseText =
        "$text\n\n$bookName $chapter:$verse";

    return Container(

      padding: const EdgeInsets.all(16),

      child: Column(

        mainAxisSize: MainAxisSize.min,

        children: [

          Row(

            mainAxisAlignment:
                MainAxisAlignment.spaceEvenly,

            children: [

              // Highlight colors

              ...colors.map(

                (color) => GestureDetector(

                  onTap: () {

                    onHighlight(color, "bg");

                    Navigator.pop(context);

                  },

                  child: Container(

                    width: 40,
                    height: 40,

                    decoration: BoxDecoration(

                      color: color,

                      borderRadius:
                          BorderRadius.circular(10),

                    ),

                  ),

                ),

              ),

              // Underline

              IconButton(

                icon:
                    const Icon(Icons.format_underline),

                onPressed: () {

                  onHighlight(
                      Colors.yellow,
                      "underline");

                  Navigator.pop(context);

                },

              ),

            ],

          ),

          const Divider(),

          Row(

            mainAxisAlignment:
                MainAxisAlignment.spaceEvenly,

            children: [

              // COPY

              IconButton(

                icon: const Icon(Icons.copy),

                onPressed: () async {

                  await Clipboard.setData(
                    ClipboardData(
                        text: verseText),
                  );

                  Navigator.pop(context);

                  ScaffoldMessenger.of(context)
                      .showSnackBar(

                    const SnackBar(
                      content:
                          Text("Verse copied"),
                    ),

                  );

                },

              ),

              // SHARE

              IconButton(

                icon: const Icon(Icons.share),

                onPressed: () {

                  Share.share(verseText);

                },

              ),

              // BOOKMARK

              IconButton(

                icon: const Icon(Icons.bookmark),

                onPressed: () async {

                  await BookmarkService
                      .saveBookmark(

                    bookId,
                    chapter,
                    verse,
                    text,
                    bookName,

                  );

                  Navigator.pop(context);

                  ScaffoldMessenger.of(context)
                      .showSnackBar(

                    const SnackBar(
                      content:
                          Text("Bookmarked"),
                    ),

                  );

                },

              ),

              // REMOVE highlight

              IconButton(

                icon: const Icon(Icons.delete),

                onPressed: () {

                  onRemove();

                  Navigator.pop(context);

                },

              ),
              IconButton(

                icon: const Icon(Icons.image),

                onPressed: () async {

                  Navigator.pop(context); // CLOSE TOOLBAR FIRST

                  await Future.delayed(
                      const Duration(milliseconds: 200));

                  await ShareImageService.share(

                    context,

                    text,

                    "$bookName $chapter:$verse",

                  );

                },

              ),

            ],

          ),

        ],

      ),

    );

  }

}