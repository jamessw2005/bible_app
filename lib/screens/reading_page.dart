import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
// import '../services/audio_service.dart';
// import '../widgets/highlight_toolbar.dart';
import '../widgets/verse_tile.dart';
import '../services/highlight_service.dart';
import 'package:hive_flutter/hive_flutter.dart';
// import '../services/offline_bible_service.dart';
import '../services/books_offline_service.dart';
import '../widgets/bible_credit_footer.dart';
import '../widgets/chapter_selector.dart';
import 'package:bible_app/controllers/font_size_controller.dart';

class ReadingPage extends StatefulWidget {
  final int bookId;
  final int chapter;
  final String bookName;

  const ReadingPage({
    super.key,
    required this.bookId,
    required this.chapter,
    required this.bookName,
  });

  @override
  State<ReadingPage> createState() => _ReadingPageState();
}

class _ReadingPageState extends State<ReadingPage> {
  final supabase = Supabase.instance.client;

  // List verses = [];
  List<Map<String, dynamic>> verses = [];

  Map highlights = {};

  bool loading = true;

  /// 🔥 Verse cache for faster chapter switching
  Map<String, List<Map<String, dynamic>>> verseCache = {};

  bool showBottomBar = true;

  final ScrollController controller = ScrollController();

  int currentChapter = 1;

  int currentBookId = 1;

  String currentBookName = "";

  int maxChapter = 1;

  int maxBook = 66;

  @override
  void initState() {
    super.initState();

    currentChapter = widget.chapter;

    currentBookId = widget.bookId;

    currentBookName = widget.bookName;

    // loadMaxChapter();

    fetchVerses();

    controller.addListener(() {
      if (controller.position.userScrollDirection == ScrollDirection.reverse) {
        setState(() => showBottomBar = false);
      }

      if (controller.position.userScrollDirection == ScrollDirection.forward) {
        setState(() => showBottomBar = true);
      }
    });
  }

  fetchVerses() async {
    final cacheKey = "${currentBookId}_${currentChapter}";

    /// ✅ CHECK CACHE FIRST
    if (verseCache.containsKey(cacheKey)) {
      verses = verseCache[cacheKey]!;

      highlights.clear();

      for (var verse in verses) {
        final data = await HighlightService.load(
          currentBookId,
          currentChapter,
          verse['verse'],
        );

        if (data != null) {
          final key = "${currentBookId}_${currentChapter}_${verse['verse']}";

          highlights[key] = data;
        }
      }

      setState(() => loading = false);
      return;
    }

    setState(() => loading = true);

    try {
      /// ⚡ LOAD FROM OFFLINE SERVICE
      final response = BooksOfflineService.getVerses(
        currentBookId,
        currentChapter,
      );

      /// ✅ SAFE CAST
      verses = List<Map<String, dynamic>>.from(response);

      /// ✅ SORT verses
      verses.sort((a, b) => (a['verse'] as int).compareTo(b['verse'] as int));

      /// 🔥 SAVE IN CACHE
      verseCache[cacheKey] = verses;

      /// CLEAR highlights
      highlights.clear();

      /// LOAD highlights
      for (var verse in verses) {
        final data = await HighlightService.load(
          currentBookId,
          currentChapter,
          verse['verse'],
        );

        if (data != null) {
          final key = "${currentBookId}_${currentChapter}_${verse['verse']}";

          highlights[key] = data;
        }
      }
    } catch (e) {
      print("Offline error: $e");

      verses = [];
    }

    setState(() => loading = false);
  }


  nextChapter() {
    final max = BooksOfflineService.getMaxChapter(currentBookId);

    if (currentChapter < max) {
      currentChapter++;
    } else if (currentBookId < BooksOfflineService.books.length) {
      currentBookId++;

      currentChapter = 1;
    }

    currentBookName = BooksOfflineService.getBookName(currentBookId);

    fetchVerses();
  }

  previousChapter() {
    if (currentChapter > 1) {
      currentChapter--;
    } else if (currentBookId > 1) {
      currentBookId--;

      currentChapter = BooksOfflineService.getMaxChapter(currentBookId);
    }

    currentBookName = BooksOfflineService.getBookName(currentBookId);

    fetchVerses();
  }

  @override
  void dispose() {
    controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final fontController = context.watch<FontSizeController>();
    return Scaffold(
      appBar: AppBar(

  leading: IconButton(
    icon: const Icon(Icons.arrow_back),
    onPressed: () {
      Navigator.pop(context);
    },
  ),

  actions: [

    Consumer<FontSizeController>(
      builder: (context, fontController, child) {

        return Row(
          children: [

            IconButton(
              icon: const Icon(Icons.remove),
              tooltip: "Decrease font",
              onPressed: () {
                fontController.decrease();
              },
            ),

            IconButton(
              icon: const Icon(Icons.add),
              tooltip: "Increase font",
              onPressed: () {
                fontController.increase();
              },
            ),

          ],
        );

      },
    ),

  ],

),

      body: Stack(
        children: [
          GestureDetector(
            onHorizontalDragEnd: (details) {
              if (details.primaryVelocity! < 0) {
                nextChapter();
              } else {
                previousChapter();
              }
            },

            child: loading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    controller: controller,

                    physics: const BouncingScrollPhysics(),

                    cacheExtent: 2000,

                    padding: const EdgeInsets.fromLTRB(24, 60, 24, 120),

                    itemCount: verses.length + 3,

                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return Center(
                          child: Text(
                            currentBookName,
                            style: GoogleFonts.notoSerif(
                              fontSize: 24,
                              color: Colors.grey,
                            ),
                          ),
                        );
                      }

                      if (index == 1) {
                        return Column(
                          children: [
                            Text(
                              currentChapter.toString(),
                              style: GoogleFonts.notoSerif(
                                fontSize: 80,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 30),
                          ],
                        );
                      }

                      /// FOOTER
                      if (index == verses.length + 2) {
                        return const BibleCreditFooter();
                      }

                      final verse = verses[index - 2];

                      return VerseTile(
                        verse: verse,
                        highlights: highlights,
                        bookId: currentBookId,
                        chapter: currentChapter,
                        bookName: currentBookName,
                        onHighlightChanged: (v) {
                          final key =
                              "${currentBookId}_${currentChapter}_${v['verse']}";

                          setState(() {
                            if (v['highlight'] == null) {
                              highlights.remove(key);
                            } else {
                              highlights[key] = v['highlight'];
                            }
                          });
                        },
                      );
                    },
                  ),
          ),

          /// BOTTOM BAR
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),

            bottom: showBottomBar ? 20 : -100,

            left: 20,

            right: 20,

            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface.withOpacity(0.9),

                borderRadius: BorderRadius.circular(30),

                boxShadow: [
                  BoxShadow(
                    blurRadius: 20,

                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.black.withOpacity(0.6)
                        : Colors.black.withOpacity(0.1),
                  ),
                ],
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios),

                    onPressed: previousChapter,
                  ),

                  GestureDetector(
                    onTap: () {
                      ChapterSelector.open(
                        context,
                        currentBook: currentBookId,
                        currentChapter: currentChapter,
                        onSelected: (book, chapter) {
                          setState(() {
                            currentBookId = book;
                            currentChapter = chapter;
                            currentBookName = BooksOfflineService.getBookName(
                              book,
                            );
                          });

                          fetchVerses();
                        },
                      );
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "$currentBookName $currentChapter",
                          style: GoogleFonts.notoSerif(fontSize: 18),
                        ),
                        const SizedBox(width: 6),
                        const Icon(Icons.keyboard_arrow_down, size: 20),
                      ],
                    ),
                  ),

                  IconButton(
                    icon: const Icon(Icons.arrow_forward_ios),

                    onPressed: nextChapter,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
