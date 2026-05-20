import 'package:flutter/material.dart';
import '../data/bible_videos.dart';
import '../screens/video_player_screen.dart';

class BibleVideosPage extends StatelessWidget {

  const BibleVideosPage({super.key});

  @override
  Widget build(BuildContext context) {

    final videos = BibleVideos.videos;

    return Scaffold(

      appBar: AppBar(
        title: const Text("Learn the Bible"),
      ),

     body: ListView.builder(

  padding: const EdgeInsets.all(20),

  itemCount: videos.length + 1,

  itemBuilder: (context, index) {

    /// FOOTER
    if (index == videos.length) {
      return _creditFooter(context);
    }

    final video = videos[index];

    final thumbnail =
        "https://img.youtube.com/vi/${video.videoId}/hqdefault.jpg";

    return GestureDetector(

      onTap: () {

        Navigator.push(

          context,

          MaterialPageRoute(

            builder: (_) => VideoPlayerScreen(
              videoId: video.videoId,
            ),

          ),

        );

      },

      child: Container(

        margin: const EdgeInsets.only(bottom: 20),

        decoration: BoxDecoration(

          borderRadius: BorderRadius.circular(18),

          boxShadow: [
            BoxShadow(
              blurRadius: 15,
              color: Colors.black.withOpacity(0.15),
            )
          ],

        ),

        child: ClipRRect(

          borderRadius: BorderRadius.circular(18),

          child: Stack(

            children: [

              Image.network(
                thumbnail,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),

              Container(
                height: 200,
                color: Colors.black.withOpacity(0.25),
              ),

              const Center(
                child: Icon(
                  Icons.play_circle_fill_rounded,
                  color: Colors.white,
                  size: 60,
                ),
              ),

              Positioned(
                bottom: 16,
                left: 16,
                right: 16,

                child: Text(
                  video.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

            ],

          ),

        ),

      ),

    );

  },

),
    );

  }

Widget _creditFooter(BuildContext context) {

  final isDark =
      Theme.of(context).brightness == Brightness.dark;

  return Container(

    margin: const EdgeInsets.only(top: 20, bottom: 40),

    padding: const EdgeInsets.all(24),

    decoration: BoxDecoration(

      color: isDark ? Colors.white : Colors.black,

      borderRadius: BorderRadius.circular(20),

    ),

    child: Column(

      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        Text(

          "Content Credit",

          style: TextStyle(

            color: isDark ? Colors.black : Colors.white,

            fontSize: 18,

            fontWeight: FontWeight.bold,

          ),

        ),

        const SizedBox(height: 10),

        Text(

          "The educational Bible videos featured in this section are created by the amazing team at The BibleProject. Their mission is to help people experience the Bible as a unified story that leads to Jesus.",

          style: TextStyle(

            color: isDark
                ? Colors.black.withOpacity(0.8)
                : Colors.white.withOpacity(0.9),

            height: 1.5,

          ),

        ),

        const SizedBox(height: 12),

        Text(

          "We are deeply grateful for their work and encourage you to explore more of their resources.",

          style: TextStyle(

            color: isDark
                ? Colors.black.withOpacity(0.8)
                : Colors.white.withOpacity(0.9),

          ),

        ),

        const SizedBox(height: 16),

        GestureDetector(

          onTap: () {
            // open their website
          },

          child: Text(

            "Visit BibleProject.org",

            style: TextStyle(

              color: isDark
                  ? Colors.blue
                  : Colors.white,

              fontWeight: FontWeight.bold,

              decoration: TextDecoration.underline,

            ),

          ),

        ),

      ],

    ),

  );

}

}