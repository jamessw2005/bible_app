import 'dart:io';

import 'package:flutter/material.dart';
import 'package:screenshot/screenshot.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../widgets/verse_share_image.dart';

class ShareImageService {

  static final controller =
      ScreenshotController();

 static Future share(
  BuildContext context,
  String verse,
  String reference,
) async {

  try {

    final image = await controller.captureFromWidget(

      MediaQuery(

        data: const MediaQueryData(
          size: Size(1080, 1920),
        ),

        child: VerseShareImage(
          verse: verse,
          reference: reference,
        ),

      ),

      targetSize: const Size(1080, 1920),

    );

    final directory =
        await getTemporaryDirectory();

    final file = File(
      '${directory.path}/bible.png',
    );

    await file.writeAsBytes(image);

    await Share.shareXFiles(
      [XFile(file.path)],
    );

  }

  catch (e) {

    ScaffoldMessenger.of(context)
        .showSnackBar(

      const SnackBar(
        content: Text(
          "Error sharing verse",
        ),
      ),

    );

  }

}
}