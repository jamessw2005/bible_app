import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/highlight_service.dart';
import '../screens/reading_page.dart';

class HighlightsPage extends StatefulWidget {
  const HighlightsPage({super.key});

  @override
  State<HighlightsPage> createState() => _HighlightsPageState();
}

class _HighlightsPageState extends State<HighlightsPage> {

  List highlights = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadHighlights();
  }

  Future loadHighlights() async {

    final data = await HighlightService.getAllHighlights();

    setState(() {
      highlights = data;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("All Highlights"),
      ),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : highlights.isEmpty
              ? const Center(child: Text("No highlights yet"))
              : ListView.builder(

                  padding: const EdgeInsets.all(20),

                  itemCount: highlights.length,

                  itemBuilder: (context, index) {

                    final item = highlights[index];

                    return InkWell(

                      borderRadius: BorderRadius.circular(20),

                      onTap: () {

                        Navigator.push(

                          context,

                          MaterialPageRoute(

                            builder: (_) => ReadingPage(

                              bookId: item['bookId'],
                              chapter: item['chapter'],
                              bookName: item['bookName'],

                            ),

                          ),

                        );

                      },

                      child: Container(

                        margin: const EdgeInsets.only(bottom: 16),

                        padding: const EdgeInsets.all(20),

                        decoration: BoxDecoration(

                          color: Theme.of(context).colorScheme.surface,

                          borderRadius: BorderRadius.circular(20),

                          boxShadow: [

                            BoxShadow(

                              blurRadius: 20,

                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Colors.black.withOpacity(0.4)
                                  : Colors.black.withOpacity(0.05),

                            ),

                          ],

                        ),

                        child: Column(

                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [

                            Text(

                              item['text'] ?? "",

                              style: GoogleFonts.notoSerif(

                                fontSize: 16,
                                height: 1.6,

                                color: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.color,

                              ),

                            ),

                            const SizedBox(height: 10),

                            Text(

                              "${item['bookName']} ${item['chapter']}:${item['verse']}",

                              style: TextStyle(

                                color: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.color
                                    ?.withOpacity(0.7),

                              ),

                            ),

                          ],

                        ),

                      ),

                    );

                  },

                ),

    );
  }
}