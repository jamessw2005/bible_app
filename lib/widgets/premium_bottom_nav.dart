import 'package:flutter/material.dart';

class PremiumBottomNav extends StatelessWidget {

  final int selectedIndex;
  final Function(int) onChanged;

  const PremiumBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onChanged,
  });

 @override
Widget build(BuildContext context) {

  final isDark = Theme.of(context).brightness == Brightness.dark;

  final icons = [
    Icons.home_rounded,
    Icons.menu_book_rounded,
    Icons.explore_rounded,
    Icons.bookmark_rounded,
    Icons.person_rounded,
  ];

  final labels = [
    "Home",
    "Bible",
    "Discover",
    "Bookmarks",
    "You",
  ];

  final navBackground =
      Theme.of(context).colorScheme.surface;

  final activeColor =
      isDark ? Colors.white : Colors.black;

  final inactiveColor =
      isDark ? Colors.white70 : Colors.black54;

  return Container(

    margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),

    decoration: BoxDecoration(

      color: navBackground,

      borderRadius: BorderRadius.circular(28),

      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(
            isDark ? 0.4 : 0.08,
          ),
          blurRadius: 20,
          spreadRadius: 2,
        ),
      ],

    ),

    child: Row(

      children: List.generate(

        icons.length,

        (index) {

          final selected = selectedIndex == index;

          return Expanded(

            child: InkWell(

              borderRadius: BorderRadius.circular(28),

              onTap: () => onChanged(index),

              child: Padding(

                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                ),

                child: Column(

                  mainAxisSize: MainAxisSize.min,

                  children: [

                    AnimatedContainer(

                      duration: const Duration(
                        milliseconds: 180,
                      ),

                      padding: const EdgeInsets.all(10),

                      decoration: selected
                          ? BoxDecoration(
                              color: activeColor,
                              shape: BoxShape.circle,
                            )
                          : null,

                      child: Icon(

                        icons[index],

                        color: selected
                            ? navBackground
                            : inactiveColor,

                        size: 24,

                      ),

                    ),

                    const SizedBox(height: 4),

                    Text(

                      labels[index],

                      style: TextStyle(

                        fontSize: 11,

                        fontWeight: selected
                            ? FontWeight.bold
                            : FontWeight.normal,

                        color: selected
                            ? activeColor
                            : inactiveColor,

                      ),

                    ),

                  ],

                ),

              ),

            ),

          );

        },

      ),

    ),

  );

}

}