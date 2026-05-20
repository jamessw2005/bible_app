import 'package:flutter/material.dart';

class HighlightColorPicker extends StatelessWidget {

  final Function(Color) onColorSelected;

  const HighlightColorPicker({super.key, required this.onColorSelected});

  @override
  Widget build(BuildContext context) {

    final colors = [

      const Color(0xFFFFF59D), // yellow
      const Color(0xFFA5D6A7), // green
      const Color(0xFF90CAF9), // blue
      const Color(0xFFF48FB1), // pink
      const Color(0xFFFFCC80), // orange

    ];

    return Container(

      padding: const EdgeInsets.all(20),

      child: Column(

        mainAxisSize: MainAxisSize.min,

        children: [

          const Text(
            "Highlight",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Row(

            mainAxisAlignment: MainAxisAlignment.spaceEvenly,

            children: colors.map((color) {

              return GestureDetector(

                onTap: () {

                  onColorSelected(color);

                  Navigator.pop(context);

                },

                child: Container(

                  width: 45,
                  height: 45,

                  decoration: BoxDecoration(

                    color: color,

                    borderRadius: BorderRadius.circular(12),

                    boxShadow: [

                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 6,
                      )

                    ],

                  ),

                ),

              );

            }).toList(),

          ),

          const SizedBox(height: 20),

        ],

      ),

    );

  }

}