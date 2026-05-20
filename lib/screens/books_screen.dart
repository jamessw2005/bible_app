import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../screens/chapters_screen.dart';
import '../screens/reading_page.dart';
import '../main_wrapper.dart';
import '../services/books_offline_service.dart';
import 'dart:async';
class BooksScreen extends StatefulWidget {

  const BooksScreen({super.key});

  @override
  State<BooksScreen> createState() =>
      _BooksScreenState();

}

class _BooksScreenState extends State<BooksScreen> {

  final supabase = Supabase.instance.client;

  List books = [];

  List filteredBooks = [];

  bool loading = true;

  final controller = TextEditingController();

  @override
  void initState() {

    super.initState();

    loadBooks();

    controller.addListener(search);

  }



    Future loadBooks() async {

      books = BooksOfflineService.getBooks();

      filteredBooks = books;

      setState(() => loading = false);

    }

  Timer? debounce;

void search() {

  if (debounce?.isActive ?? false)
    debounce!.cancel();

  debounce =
      Timer(const Duration(milliseconds: 200), () {

    final query =
        controller.text.toLowerCase();

    setState(() {

      filteredBooks =
          BooksOfflineService.books
              .asMap()
              .entries
              .where((entry) {

        return entry.value
            .toLowerCase()
            .contains(query);

      })
              .map((entry) => {

        "id": entry.key + 1,
        "name": entry.value,

      })
              .toList();

    });

  });

}

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

  title: const Text("Bible"),

  leading: Navigator.canPop(context)

      ? IconButton(

          icon: const Icon(Icons.arrow_back),

          onPressed: () {

            Navigator.pop(context);

          },

        )

      : null,

),

      body: Column(

        children: [

          /// SEARCH BAR

          Padding(

            padding:
                const EdgeInsets.all(16),

            child: TextField(

              controller: controller,

              decoration: InputDecoration(

                  hintText: "Search books...",

                  prefixIcon: Icon(
                    Icons.search,
                    color: Theme.of(context).iconTheme.color,
                  ),

                  filled: true,

                  fillColor: Theme.of(context).brightness == Brightness.dark
                      ? Colors.grey[900]
                      : Colors.grey[100],

                  hintStyle: TextStyle(
                    color: Theme.of(context).textTheme.bodyMedium?.color
                        ?.withOpacity(0.6),
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),

                ),

            ),

          ),

          /// BOOK LIST

          Expanded(

            child: loading

                ? const Center(
                    child:
                        CircularProgressIndicator())

                : ListView.builder(

                    itemCount:
                        filteredBooks.length,

                    itemBuilder:
                        (context, index) {

                      final book =
                          filteredBooks[index];

                      return ListTile(

                        title: Text(

                          book['name'],

                          style:
                              const TextStyle(
                            fontSize: 18,
                          ),

                        ),

                        trailing: const Icon(
                            Icons.arrow_forward_ios,
                            size: 16),

                        onTap: () {

                          Navigator.push(

                            context,

                            MaterialPageRoute(

                              builder: (_) =>
                                  ChaptersScreen(

                                bookId:
                                    book['id'],

                                bookName:
                                    book['name'],

                              ),

                            ),

                          );

                        },

                      );

                    },

                  ),

          ),

        ],

      ),

    );

  }

}