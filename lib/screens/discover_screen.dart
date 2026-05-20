import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../screens/reading_page.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() =>
      _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  final supabase = Supabase.instance.client;

  List topics = [];
  List verses = [];

  bool loadingTopics = true;
  bool loadingVerses = false;

  @override
  void initState() {
    super.initState();
    loadTopics();
  }

  // LOAD TOPICS
  loadTopics() async {
    try {
      final response = await supabase
          .from('topics')
          .select()
          .order('id');

      // print("Topics: $response");

      setState(() {
        topics = response;
        loadingTopics = false;
      });
    } catch (e) {
      print("TOPIC ERROR: $e");
    }
  }

  // LOAD VERSES
  loadVerses(int topicId) async {
    setState(() {
      loadingVerses = true;
      verses.clear();
    });

    try {
      final topicVerses = await supabase
          .from('topic_verses')
          .select()
          .eq('topic_id', topicId)
          .order('book_id')
          .order('chapter')
          .order('verse');

      // print("TopicVerses: $topicVerses");

      List loaded = [];

      for (var v in topicVerses) {
        final verseData = await supabase
            .from('m_verses')
            .select()
            .eq('book_id', v['book_id'])
            .eq('chapter', v['chapter'])
            .eq('verse', v['verse'])
            .maybeSingle();

        final bookData = await supabase
            .from('books')
            .select()
            .eq('id', v['book_id'])
            .maybeSingle();

        if (verseData != null && bookData != null) {
          loaded.add({
            "text": verseData['text'],
            "book": bookData['name'],
            "book_id": v['book_id'],
            "chapter": v['chapter'],
            "verse": v['verse'],
          });
        }
      }

      setState(() {
        verses = loaded;
        loadingVerses = false;
      });
    } catch (e) {
      // print("VERSE ERROR: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Discover"),
      ),

      body: loadingTopics
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [

                // TOPICS
                SizedBox(
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: topics.length,
                    itemBuilder: (context, index) {

                      final topic = topics[index];

                      return GestureDetector(
                        onTap: () {
                          loadVerses(topic['id']);
                        },

                        child: Container(
                          margin: const EdgeInsets.all(10),
                          padding: const EdgeInsets.all(20),

                          decoration: BoxDecoration(
                            color: theme.colorScheme.surface,

                            borderRadius:
                                BorderRadius.circular(15),

                            boxShadow: [
                              BoxShadow(
                                color: isDark
                                    ? Colors.black26
                                    : Colors.black
                                        .withOpacity(0.05),
                                blurRadius: 10,
                              )
                            ],
                          ),

                          child: Center(
                            child: Text(
                              topic['name'],

                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: theme
                                    .textTheme.bodyLarge?.color,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // VERSES
                Expanded(
                  child: loadingVerses
                      ? const Center(
                          child:
                              CircularProgressIndicator())
                      : verses.isEmpty
                          ? const Center(
                              child:
                                  Text("Select a topic"))
                          : ListView.builder(
                              itemCount: verses.length,

                              itemBuilder:
                                  (context, index) {

                                final verse =
                                    verses[index];

                                return Card(
                                  margin:
                                      const EdgeInsets
                                          .all(10),

                                  color: theme
                                      .colorScheme.surface,

                                  child: ListTile(
                                    title: Text(
                                      verse['text'],

                                      style: TextStyle(
                                        color: theme
                                            .textTheme
                                            .bodyLarge
                                            ?.color,
                                      ),
                                    ),

                                    subtitle: Text(
                                      "${verse['book']} "
                                      "${verse['chapter']}:"
                                      "${verse['verse']}",

                                      style: TextStyle(
                                        color: theme
                                            .textTheme
                                            .bodyMedium
                                            ?.color,
                                      ),
                                    ),

                                    onTap: () {
                                      Navigator.push(
                                        context,

                                        MaterialPageRoute(
                                          builder: (_) =>
                                              ReadingPage(
                                            bookId: verse[
                                                'book_id'],
                                            chapter:
                                                verse[
                                                    'chapter'],
                                            bookName:
                                                verse[
                                                    'book'],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                );
                              },
                            ),
                ),
              ],
            ),
    );
  }
}