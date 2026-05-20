import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'reading_page.dart';

class ChaptersScreen extends StatefulWidget {

  final int bookId;
  final String bookName;

  const ChaptersScreen({
    super.key,
    required this.bookId,
    required this.bookName,
  });

  @override
  State<ChaptersScreen> createState() =>
      _ChaptersScreenState();

}

class _ChaptersScreenState
    extends State<ChaptersScreen> {

  List chapters = [];

  @override
  void initState() {

    super.initState();
    loadChapters();

  }

  void loadChapters() {

    final box = Hive.box('bible');

    final keys = box.keys;

    chapters = keys
        .where((key) =>
            key.toString().startsWith("${widget.bookId}_"))
        .map((key) =>
            int.parse(key.toString().split("_")[1]))
        .toSet()
        .toList();

    chapters.sort();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {

    final width = MediaQuery.of(context).size.width;

    /// Responsive columns
    int crossAxisCount = (width / 80).floor();

    if (crossAxisCount < 4) crossAxisCount = 4;
    if (crossAxisCount > 8) crossAxisCount = 8;

    return Scaffold(

  backgroundColor: Theme.of(context).scaffoldBackgroundColor,

  appBar: AppBar(
    title: Text(widget.bookName),
  ),

  body: Padding(

    padding: const EdgeInsets.all(16),

    child: GridView.builder(

      itemCount: chapters.length,

      gridDelegate:
          SliverGridDelegateWithFixedCrossAxisCount(

        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,

      ),

      itemBuilder: (context, index) {

        final chapter = chapters[index];

        return Material(

          color: Theme.of(context).colorScheme.surface,

          borderRadius: BorderRadius.circular(12),

          elevation: 1,

          child: InkWell(

            borderRadius: BorderRadius.circular(12),

            onTap: () {

              Navigator.push(

                context,

                MaterialPageRoute(

                  builder: (_) => ReadingPage(

                    bookId: widget.bookId,
                    chapter: chapter,
                    bookName: widget.bookName,

                  ),

                ),

              );

            },

            child: Center(

              child: Text(

                chapter.toString(),

                style: TextStyle(

                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.color,

                ),

              ),

            ),

          ),

        );

      },

    ),

  ),

);

  }

}