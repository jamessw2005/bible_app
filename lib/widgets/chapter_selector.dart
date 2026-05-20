import 'package:flutter/material.dart';
import '../services/books_offline_service.dart';

class ChapterSelector {

  static void open(
    BuildContext context, {
    required int currentBook,
    required int currentChapter,
    required Function(int book, int chapter) onSelected,
  }) {

    showModalBottomSheet(

      context: context,
      isScrollControlled: true,

      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25),
        ),
      ),

      builder: (context) {

        int selectedBook = currentBook;
        int selectedChapter = currentChapter;

        return StatefulBuilder(

          builder: (context, setState) {

            final maxChapter =
                BooksOfflineService.getMaxChapter(selectedBook);

            return Container(

              height: MediaQuery.of(context).size.height * 0.75,
              padding: const EdgeInsets.all(20),

              child: Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  const Text(
                    "Select Book",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  /// BOOK LIST
                  SizedBox(

                    height: 120,

                    child: ListView.builder(

                      scrollDirection: Axis.horizontal,

                      itemCount: BooksOfflineService.books.length,

                      itemBuilder: (context, index) {

                        final bookId = index + 1;

                        final selected =
                            selectedBook == bookId;

                        return GestureDetector(

                          onTap: () {

                            setState(() {
                              selectedBook = bookId;
                              selectedChapter = 1;
                            });

                          },

                          child: Container(

                            margin: const EdgeInsets.only(right: 10),

                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 12,
                            ),

                            decoration: BoxDecoration(

                              color: selected
                                  ? Colors.black
                                  : Colors.grey.shade200,

                              borderRadius:
                                  BorderRadius.circular(20),

                            ),

                            child: Center(

                              child: Text(

                                BooksOfflineService.books[index],

                                style: TextStyle(

                                  color: selected
                                      ? Colors.white
                                      : Colors.black,

                                ),

                              ),

                            ),

                          ),

                        );

                      },

                    ),

                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Select Chapter",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  /// CHAPTER GRID
                  Expanded(

                    child: GridView.builder(

                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(

                        crossAxisCount: 6,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,

                      ),

                      itemCount: maxChapter,

                      itemBuilder: (context, index) {

                        final chapter = index + 1;

                        final selected =
                            selectedChapter == chapter;

                        return GestureDetector(

                          onTap: () {

                            Navigator.pop(context);

                            onSelected(selectedBook, chapter);

                          },

                          child: Container(

                            decoration: BoxDecoration(

                              color: selected
                                  ? Colors.black
                                  : Colors.grey.shade200,

                              borderRadius:
                                  BorderRadius.circular(12),

                            ),

                            child: Center(

                              child: Text(

                                chapter.toString(),

                                style: TextStyle(

                                  fontWeight: FontWeight.bold,

                                  color: selected
                                      ? Colors.white
                                      : Colors.black,

                                ),

                              ),

                            ),

                          ),

                        );

                      },

                    ),

                  ),

                ],

              ),

            );

          },

        );

      },

    );

  }

}