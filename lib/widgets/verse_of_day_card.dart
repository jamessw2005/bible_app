import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/verse_of_day_service.dart';

class VerseOfDayCard extends StatelessWidget {

  const VerseOfDayCard({super.key});

  @override
  Widget build(BuildContext context) {

    final verse =
        VerseOfDayService.getTodayVerse();

    if (verse['text'] == "") {

      return const SizedBox();

    }

    return Container(

      margin: const EdgeInsets.symmetric(
          horizontal: 20),

      padding: const EdgeInsets.all(28),

      decoration: BoxDecoration(

        gradient: const LinearGradient(

          colors: [

            Color(0xFF0F2027),
            Color(0xFF203A43),
            Color(0xFF2C5364),

          ],

        ),

        borderRadius:
            BorderRadius.circular(28),

        boxShadow: [

          BoxShadow(

            color: Colors.black
                .withOpacity(0.15),

            blurRadius: 20,

          ),

        ],

      ),

      child: Column(

        children: [

          const Icon(

            Icons.format_quote,

            color: Colors.white38,

            size: 40,

          ),

          const SizedBox(height: 15),

          Text(

            verse['text'],

            textAlign: TextAlign.center,

            style:
                GoogleFonts.notoSerifDevanagari(

              fontSize: 20,

              height: 1.6,

              color: Colors.white,

            ),

          ),

          const SizedBox(height: 20),

          Container(

            padding:
                const EdgeInsets.symmetric(

              horizontal: 16,

              vertical: 6,

            ),

            decoration: BoxDecoration(

              color:
                  Colors.white.withOpacity(0.2),

              borderRadius:
                  BorderRadius.circular(20),

            ),

            child: Text(

              "${verse['bookName']} "
              "${verse['chapter']}:"
              "${verse['verse']}",

              style:
                  GoogleFonts.notoSerif(

                color: Colors.white,

                fontWeight:
                    FontWeight.bold,

              ),

            ),

          ),

        ],

      ),

    );

  }

}