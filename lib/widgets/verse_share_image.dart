import 'package:flutter/material.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:google_fonts/google_fonts.dart';

class VerseShareImage extends StatelessWidget {

  final String verse;
  final String reference;

  const VerseShareImage({
    super.key,
    required this.verse,
    required this.reference,
  });

  // Professional gradient pack

  static const gradients = [

    [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],

    [Color(0xFF4568DC), Color(0xFFB06AB3)],

    [Color(0xFF614385), Color(0xFF516395)],

    [Color(0xFF1D2671), Color(0xFFC33764)],

    [Color(0xFF000428), Color(0xFF004e92)],

    [Color(0xFF1F1C2C), Color(0xFF928DAB)],

    [Color(0xFF134E5E), Color(0xFF71B280)],

    [Color(0xFF42275a), Color(0xFF734b6d)],

  ];

  @override
  Widget build(BuildContext context) {

    final gradient =
        gradients[DateTime.now().millisecond % gradients.length];

    return Material(

      child: Container(

        width: 1080,
        height: 1920,

        decoration: BoxDecoration(

          gradient: LinearGradient(

            colors: gradient,

            begin: Alignment.topLeft,
            end: Alignment.bottomRight,

          ),

        ),

        child: Padding(

          padding: const EdgeInsets.symmetric(
            horizontal: 90,
            vertical: 120,
          ),

          child: Column(

            children: [

              /// Quote Icon

              Icon(

                Icons.format_quote,

                color: Colors.white.withOpacity(0.25),

                size: 150,

              ),

              /// Verse

              Expanded(

                child: Center(

                  child: AutoSizeText(

                    verse,

                    textAlign: TextAlign.center,

                    maxLines: 15,

                    minFontSize: 32,

                    overflow: TextOverflow.visible,

                    style: GoogleFonts.notoSerifDevanagari(

                      fontSize: 90,

                      height: 1.5,

                      color: Colors.white,

                      fontWeight: FontWeight.w500,

                    ),

                  ),

                ),

              ),

              const SizedBox(height: 40),

              /// Reference

              Container(

                padding: const EdgeInsets.symmetric(
                    horizontal: 50,
                    vertical: 18),

                decoration: BoxDecoration(

                  borderRadius:
                      BorderRadius.circular(50),

                  color: Colors.white.withOpacity(0.12),

                  border: Border.all(
                      color:
                          Colors.white.withOpacity(0.2)),

                ),

                child: Text(

                  reference.toUpperCase(),

                  textAlign: TextAlign.center,

                  style: GoogleFonts.notoSerif(

                    fontSize: 48,

                    color: Colors.white,

                    fontWeight: FontWeight.bold,

                    letterSpacing: 1.5,

                  ),

                ),

              ),

              const SizedBox(height: 80),

              Divider(

                color: Colors.white.withOpacity(0.2),

                thickness: 2,

              ),

              const SizedBox(height: 30),

              /// Branding

              Column(

                children: [

                  Icon(

                    Icons.menu_book,

                    color:
                        Colors.white.withOpacity(0.5),

                    size: 50,

                  ),

                  const SizedBox(height: 15),

                  Text(

                    "HOLY BIBLE",

                    style: GoogleFonts.notoSerif(

                      fontSize: 32,

                      color: Colors.white
                          .withOpacity(0.6),

                      letterSpacing: 10,

                    ),

                  ),

                ],

              ),

            ],

          ),

        ),

      ),

    );

  }

}