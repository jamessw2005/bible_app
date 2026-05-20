import 'package:flutter/material.dart';

class ShareLoadingDialog extends StatelessWidget {

  const ShareLoadingDialog({super.key});

  @override
  Widget build(BuildContext context) {

    return Dialog(

      backgroundColor: Colors.transparent,

      child: Container(

        padding: const EdgeInsets.all(30),

        decoration: BoxDecoration(

          color: Colors.black87,

          borderRadius: BorderRadius.circular(20),

        ),

        child: const Column(

          mainAxisSize: MainAxisSize.min,

          children: [

            CircularProgressIndicator(
              color: Colors.white,
            ),

            SizedBox(height: 20),

            Text(

              "Preparing verse image...",

              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),

            ),

          ],

        ),

      ),

    );

  }

}