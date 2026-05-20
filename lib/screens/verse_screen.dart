import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import '../screens/chapters_screen.dart';
import '../screens/reading_page.dart';
import '../main_wrapper.dart';
class VerseScreen extends StatefulWidget {

  final int bookId;
  final int chapterNumber;
  final String bookName;

  const VerseScreen({
    super.key,
    required this.bookId,
    required this.chapterNumber,
    required this.bookName,
  });

  @override
  State<VerseScreen> createState() => _VerseScreenState();

}



class _VerseScreenState extends State<VerseScreen> {

  final supabase = Supabase.instance.client;

  List verses = [];

  bool loading = true;


  @override
  void initState() {
    super.initState();
    fetchVerses();
  }



  fetchVerses() async {

  final response = await supabase
      .from('m_verses')
      .select()
      .eq('book_id', widget.bookId)
      .eq('chapter', widget.chapterNumber)
      .order('verse', ascending: true);

  setState(() {

    verses = response;
    loading = false;

  });

}



  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("${widget.bookName} ${widget.chapterNumber}"),
      ),

             body: loading
    ? const Center(child: CircularProgressIndicator())
    : SafeArea(
        child: Column(
          children: [

            Expanded(
              child: ListView.builder(

                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 20,
                ),

                itemCount: verses.length,

                itemBuilder: (context, index) {

                  return Padding(

                    padding: const EdgeInsets.only(bottom: 14),

                    child: RichText(

                      text: TextSpan(

                        style: GoogleFonts.notoSerifDevanagari(

                          fontSize: 22,
                          height: 1.8,
                          color: const Color(0xFF111827),

                        ),

                        children: [

                          TextSpan(

                            text: "${verses[index]['verse']} ",

                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                              fontWeight: FontWeight.w600,
                            ),

                          ),

                          TextSpan(
                            text: verses[index]['text'],
                          ),

                        ],

                      ),

                    ),

                  );

                },

              ),
            ),

          ],
        ),
      ),

    );

  }

}