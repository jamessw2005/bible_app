import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../screens/books_screen.dart';
import '../screens/bible_videos_page.dart';

import '../screens/video_player_screen.dart';
import '../services/reading_progress_service.dart';
import '../services/verse_of_day_service.dart';
import '../services/auth_service.dart';
import '../controllers/theme_controller.dart';
import 'package:provider/provider.dart';
import '../widgets/bible_view.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Map? verseOfDay;

  Map? continueReading;

  String greeting = "";

  bool loadingVerse = true;

  bool loadingContinue = true;

  final List<BibleVideo> videos = [
    const BibleVideo(title: "What is the Bible?", videoId: "ak06MSETeo4"),

    const BibleVideo(title: "How to Read the Bible", videoId: "7_CGP-12AE0"),

    const BibleVideo(title: "Genesis Overview", videoId: "GQI72THyO5I"),
  ];

  @override
  void initState() {
    super.initState();

    setGreeting();

    loadVerse();

    loadContinue();
  }

  /// Greeting

  void setGreeting() {
    final user = AuthService.currentUser;

    final name =
        user?.userMetadata?['full_name'] ??
        user?.email?.split("@").first ??
        "Friend";

    greeting = "Praise the Lord, $name!";
  }

  /// Verse of day

  void loadVerse() {
    final verse = VerseOfDayService.getTodayVerse();

    setState(() {
      verseOfDay = verse;

      loadingVerse = false;
    });
  }

  /// Continue reading

  Future loadContinue() async {
    final data = await ReadingProgressService.getProgress();

    setState(() {
      continueReading = data;

      loadingContinue = false;
    });
  }

  /// Open Bible

  void openBible() {
    Navigator.push(
      context,

      MaterialPageRoute(builder: (_) => const BooksScreen()),
    );
  }

  /// Resume exact location

  void resumeReading() {
    openBible();
  }

  @override
  Widget build(BuildContext context) {
    final themeController = Provider.of<ThemeController>(
      context,
      listen: false,
    );

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "PavitraShastra",
          style: GoogleFonts.interTight(
            fontSize: 26,

            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(),

          children: [
            /// GREETING
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  Text(
                    greeting,

                    style: GoogleFonts.interTight(
                      fontSize: 14,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,

                      borderRadius: BorderRadius.circular(14),

                      boxShadow: [
                        BoxShadow(
                          blurRadius: 10,
                          color: Colors.black.withOpacity(0.08),
                        ),
                      ],
                    ),

                    child: IconButton(
                      icon: Icon(
                        Theme.of(context).brightness == Brightness.dark
                            ? Icons.light_mode_rounded
                            : Icons.dark_mode_rounded,
                      ),

                      onPressed: () {
                        themeController.toggleTheme();
                        // use your theme provider / controller here
                      },
                    ),
                  ),
                ],
              ),
            ),

            /// VERSE OF DAY CARD
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),

              child: loadingVerse
                  ? const Center(child: CircularProgressIndicator())
                  : Container(
                      padding: const EdgeInsets.all(30),

                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF0F2027),

                            Color(0xFF203A43),

                            Color(0xFF2C5364),
                          ],
                        ),

                        borderRadius: BorderRadius.circular(30),
                      ),

                      child: Column(
                        children: [
                          const Icon(
                            Icons.format_quote,

                            color: Colors.white38,

                            size: 60,
                          ),

                          const SizedBox(height: 15),

                          Text(
                            verseOfDay!['text'],

                            textAlign: TextAlign.center,

                            style: GoogleFonts.notoSerifDevanagari(
                              color: Colors.white,

                              fontSize: 22,

                              height: 1.6,
                            ),
                          ),

                          const SizedBox(height: 20),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 15,

                              vertical: 8,
                            ),

                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),

                              borderRadius: BorderRadius.circular(20),
                            ),

                            child: Text(
                              "${verseOfDay!['bookName']} ${verseOfDay!['chapter']}:${verseOfDay!['verse']}",

                              style: GoogleFonts.notoSerif(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
            ),

            const SizedBox(height: 30),

            /// CONTINUE READING BUTTON
            Center(child: ContinueReadingButton(onTap: resumeReading)),

            const SizedBox(height: 30),

            //Learn the Bible
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 30, 20, 10),

              child: Text(
                "Learn the Bible",

                style: GoogleFonts.interTight(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(
              height: 150,

              child: ListView.builder(
                scrollDirection: Axis.horizontal,

                padding: const EdgeInsets.symmetric(horizontal: 20),

                itemCount: videos.length,

                itemBuilder: (context, index) {
                  return _videoCard(videos[index]);
                },
              ),
            ),
            const SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),

              child: SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        Theme.of(context).brightness == Brightness.dark
                        ? Colors.white
                        : Colors.black,

                    foregroundColor:
                        Theme.of(context).brightness == Brightness.dark
                        ? Colors.black
                        : Colors.white,

                    padding: const EdgeInsets.symmetric(vertical: 14),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),

                  onPressed: () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (_) => const BibleVideosPage(),
                      ),
                    );
                  },

                  child: const Text(
                    "Explore More Bible Videos",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _videoCard(BibleVideo video) {
    final thumbnail =
        "https://img.youtube.com/vi/${video.videoId}/hqdefault.jpg";

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,

          MaterialPageRoute(
            builder: (_) => VideoPlayerScreen(videoId: video.videoId),
          ),
        );
      },

      child: Container(
        width: 240,

        margin: const EdgeInsets.only(right: 16),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),

          boxShadow: [
            BoxShadow(blurRadius: 15, color: Colors.black.withOpacity(0.25)),
          ],
        ),

        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),

          child: Stack(
            children: [
              /// VIDEO THUMBNAIL
              Image.network(
                thumbnail,
                height: 150,
                width: 240,
                fit: BoxFit.cover,
              ),

              /// DARK OVERLAY
              Container(color: Colors.black.withOpacity(0.25)),

              /// PLAY ICON
              const Center(
                child: Icon(
                  Icons.play_circle_fill_rounded,
                  color: Colors.white,
                  size: 55,
                ),
              ),

              /// TITLE
              Positioned(
                bottom: 12,
                left: 12,
                right: 12,

                child: Text(
                  video.title,

                  style: GoogleFonts.notoSerif(
                    color: Colors.white,

                    fontWeight: FontWeight.bold,

                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// PREMIUM CONTINUE BUTTON

class ContinueReadingButton extends StatefulWidget {
  final VoidCallback onTap;

  const ContinueReadingButton({super.key, required this.onTap});

  @override
  State<ContinueReadingButton> createState() => _ContinueReadingButtonState();
}

class _ContinueReadingButtonState extends State<ContinueReadingButton> {
  bool pressed = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final borderColor = isDark ? Colors.white : Colors.black;
    final textColor = pressed
        ? (isDark ? Colors.black : Colors.white)
        : borderColor;

    final bgColor = pressed ? borderColor : Colors.transparent;

    return GestureDetector(
      onTapDown: (_) => setState(() => pressed = true),

      onTapUp: (_) {
        setState(() => pressed = false);
        widget.onTap();
      },

      onTapCancel: () => setState(() => pressed = false),

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),

        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 40),

        decoration: BoxDecoration(
          color: bgColor,

          borderRadius: BorderRadius.circular(30),

          border: Border.all(color: borderColor, width: 1.5),
        ),

        child: Row(
          mainAxisSize: MainAxisSize.min,

          children: [
            Icon(Icons.menu_book_rounded, color: textColor),

            const SizedBox(width: 10),

            Text(
              "Continue Reading",
              style: GoogleFonts.notoSerif(
                color: textColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
