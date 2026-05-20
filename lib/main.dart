import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'controllers/theme_controller.dart';
import 'controllers/font_size_controller.dart';
// import 'controllers/verse_of_day_controller.dart';
import 'main_wrapper.dart';
import 'services/bible_import_service.dart';
import 'services/books_offline_service.dart';
// import 'services/offline_bible_service.dart';
import 'services/daily_verse_notification_service.dart';


// void main() async {

//   WidgetsFlutterBinding.ensureInitialized();

//   await Supabase.initialize(
//     url: 'https://ioqojstmmougblwyctsi.supabase.co',
//     anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImlvcW9qc3RtbW91Z2Jsd3ljdHNpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzIyMTYyNTMsImV4cCI6MjA4Nzc5MjI1M30.8M6rQhhpkNIQ0HE9TE9o60wa8yJdDUPcy0LyY6XnzRw',
//   );

//   /// INIT HIVE
//   await Hive.initFlutter();

//   /// OPEN BOXES
//   await Hive.openBox('bible');
//   // await Hive.openBox('books');
//   await Hive.openBox('highlights');

//   /// INSTALL DATA IF NEEDED
//   await BibleImportService.importBible();
//   await BooksOfflineService.installBooks();

//   await DailyVerseNotificationService.init();
//   await DailyVerseNotificationService.scheduleDaily();

//   runApp(
//     MultiProvider(
//       providers: [
//         ChangeNotifierProvider(
//           create: (_) => FontSizeController(),
//         ),
//       ],
//       child: const MyApp(),
//     ),
//   );
// }

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://ioqojstmmougblwyctsi.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImlvcW9qc3RtbW91Z2Jsd3ljdHNpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzIyMTYyNTMsImV4cCI6MjA4Nzc5MjI1M30.8M6rQhhpkNIQ0HE9TE9o60wa8yJdDUPcy0LyY6XnzRw',
  );

  await Hive.initFlutter();

  await Hive.openBox('bible');
  await Hive.openBox('highlights');
  await DailyVerseNotificationService.init();

  // await DailyVerseNotificationService.scheduleDaily();
  // await DailyVerseNotificationService.testNotification();


  runApp(
    MultiProvider(
      providers: [

        ChangeNotifierProvider(
          create: (_) => FontSizeController(),
        ),

        ChangeNotifierProvider(
          create: (_) => ThemeController(),
        ),

      ],
      child: const MyApp(),
    ),
  );

}



// class MyApp extends StatelessWidget {

//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {

//     return MaterialApp(
//       title: "PavitraShastra",
//       debugShowCheckedModeBanner: false,

//       theme: ThemeData(

//         scaffoldBackgroundColor: const Color(0xFFF9FAFB),

//         appBarTheme: const AppBarTheme(

//           backgroundColor: Colors.transparent,

//           elevation: 0,

//           centerTitle: true,

//         ),

//       ),
      

//       home: const MainWrapper(),

//     );

//   }

// }

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {

      await BibleImportService.importBible();
      await BooksOfflineService.installBooks();

    });

  }

  @override
  Widget build(BuildContext context) {
   return Consumer<ThemeController>(
  builder: (context, themeController, child) {

    return MaterialApp(

      title: "PavitraShastra",
      debugShowCheckedModeBanner: false,

      themeMode: themeController.themeMode,

      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF9FAFB),
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F0F10),
      ),

      home: const MainWrapper(),

    );
  },
);
  }
}