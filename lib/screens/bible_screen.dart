// import 'package:flutter/material.dart';
// import '../services/reading_progress_service.dart';
// import '../screens/reading_page.dart';

// class BibleScreen extends StatefulWidget {

//   const BibleScreen({super.key});

//   @override
//   State<BibleScreen> createState() =>
//       _BibleScreenState();

// }

// class _BibleScreenState extends State<BibleScreen> {

//   bool loading = true;

//   int bookId = 1;
//   int chapter = 1;
//   String bookName = "Genesis";

//   @override
//   void initState() {

//     super.initState();

//     openLastRead();

//   }

//   Future openLastRead() async {

//     final progress =
//         await ReadingProgressService.getProgress();

//     if (progress != null) {

//       bookId = progress['book_id'];
//       chapter = progress['chapter'];
//       bookName = progress['book_name'];

//     }

//     setState(() {

//       loading = false;

//     });

//   }

//   @override
//   Widget build(BuildContext context) {

//     if (loading) {

//       return const Center(
//         child: CircularProgressIndicator(),
//       );

//     }

//     return ReadingPage(

//       bookId: bookId,
//       chapter: chapter,
//       bookName: bookName,

//     );

//   }

// }
import 'package:flutter/material.dart';
import 'books_screen.dart';

class BibleScreen extends StatelessWidget {
  const BibleScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: const BooksScreen(),

    );

  }
}