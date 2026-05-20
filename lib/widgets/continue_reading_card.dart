import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../screens/reading_page.dart';
import '../services/reading_progress_service.dart';


class ContinueReadingCard extends StatefulWidget {

  const ContinueReadingCard({super.key});

  @override
  State<ContinueReadingCard> createState() =>
      _ContinueReadingCardState();

}

class _ContinueReadingCardState
    extends State<ContinueReadingCard> {

  Map? progress;

  @override
  void initState() {

    super.initState();

    load();

  }

  load() async {

    progress =
    await ReadingProgressService.getProgress();

    setState(() {});

  }

  @override
  Widget build(BuildContext context) {

    if (progress == null) return const SizedBox();

    return GestureDetector(

      onTap: () {

        Navigator.push(

          context,

          MaterialPageRoute(

            builder: (_) => ReadingPage(

              bookId: progress!["bookId"],

              chapter: progress!["chapter"],

              bookName: progress!["bookName"],

            ),

          ),

        );

      },

      child: Container(

        padding: const EdgeInsets.all(20),

        margin: const EdgeInsets.only(bottom: 20),

        decoration: BoxDecoration(

          color: Colors.white,

          borderRadius: BorderRadius.circular(15),

          boxShadow: [

            BoxShadow(
              blurRadius: 10,
              color: Colors.black.withOpacity(0.05),
            )

          ],

        ),

        child: Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            Text(
              "Continue Reading",
              style:
              GoogleFonts.notoSerifDevanagari(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              "${progress!["bookName"]} ${progress!["chapter"]}",
              style:
              GoogleFonts.notoSerifDevanagari(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

          ],

        ),

      ),

    );

  }

}