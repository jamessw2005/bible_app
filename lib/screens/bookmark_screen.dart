import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../services/bookmark_service.dart';
import 'reading_page.dart';

class BookmarkScreen extends StatefulWidget {
  const BookmarkScreen({super.key});

  @override
  State<BookmarkScreen> createState() =>
      _BookmarkScreenState();
}

class _BookmarkScreenState extends State<BookmarkScreen> {
  List bookmarks = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  load() async {
    bookmarks = await BookmarkService.getBookmarks();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBar(
        title: Text(
          "Bookmarks",
          style: GoogleFonts.interTight(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: bookmarks.isEmpty
          ? Center(
              child: Text(
                "No bookmarks yet",
                style: GoogleFonts.interTight(
                  fontSize: 16,
                  color: isDark
                      ? Colors.white70
                      : Colors.black54,
                ),
              ),
            )
          : ListView.builder(
              itemCount: bookmarks.length,
              itemBuilder: (context, i) {
                final b = bookmarks[i];

                return Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),

                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .surface,
                    borderRadius:
                        BorderRadius.circular(12),
                  ),

                  child: ListTile(
                    title: Text(
                      b["text"],
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.notoSerif(
                        fontSize: 15,
                      ),
                    ),

                    subtitle: Text(
                      "${b["bookName"]} ${b["chapter"]}:${b["verse"]}",
                      style: GoogleFonts.inter(
                        color: isDark
                            ? Colors.white70
                            : Colors.black54,
                      ),
                    ),

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ReadingPage(
                            bookId: b["bookId"],
                            chapter: b["chapter"],
                            bookName: b["bookName"],
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}