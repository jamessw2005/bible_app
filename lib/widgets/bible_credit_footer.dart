import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class BibleCreditFooter extends StatelessWidget {
  const BibleCreditFooter({super.key});

  void _openLicense() async {
    final uri = Uri.parse(
      "https://creativecommons.org/licenses/by-sa/4.0/",
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 30,
      ),
      child: Column(
        children: [
          const Divider(),

          const SizedBox(height: 10),

          const Text(
            "Marathi Bible text © 2017, 2019 Bridge Connectivity Solutions",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 6),

          GestureDetector(
            onTap: _openLicense,
            child: const Text(
              "Licensed under CC BY-SA 4.0",
              style: TextStyle(
                fontSize: 12,
                color: Colors.blue,
                decoration: TextDecoration.underline,
              ),
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            "Text reformatted for this app. No changes were made to the original text.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}