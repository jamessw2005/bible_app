import 'package:flutter/material.dart';

class ShareSuccessDialog extends StatelessWidget {

  const ShareSuccessDialog({super.key});

  @override
  Widget build(BuildContext context) {

    return Dialog(

      backgroundColor: Colors.transparent,

      child: Container(

        padding: const EdgeInsets.all(30),

        decoration: BoxDecoration(

          color: Colors.green,

          borderRadius: BorderRadius.circular(20),

        ),

        child: const Column(

          mainAxisSize: MainAxisSize.min,

          children: [

            Icon(
              Icons.check,
              color: Colors.white,
              size: 50,
            ),

            SizedBox(height: 15),

            Text(

              "Ready to Share!",

              style: TextStyle(

                color: Colors.white,

                fontSize: 18,

                fontWeight: FontWeight.bold,

              ),

            ),

          ],

        ),

      ),

    );

  }

}