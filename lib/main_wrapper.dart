import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../home_screen.dart';

import 'screens/discover_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/bookmark_screen.dart';
import 'widgets/premium_bottom_nav.dart';
import '../screens/books_screen.dart';



class MainWrapper extends StatefulWidget {

  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() =>
      _MainWrapperState();

}

class _MainWrapperState extends State<MainWrapper> {

  int index = 0;

  bool showNav = true;

  final ScrollController scrollController =
      ScrollController();

  final screens = [

    const HomeScreen(),

    const BooksScreen(),

    const DiscoverScreen(),

    const BookmarkScreen(),

    const ProfileScreen(),

  ];

  @override
  void initState() {

    super.initState();

    scrollController.addListener(() {

      if (scrollController.position.userScrollDirection ==
          ScrollDirection.reverse) {

        if (showNav) {
          setState(() => showNav = false);
        }

      }

      if (scrollController.position.userScrollDirection ==
          ScrollDirection.forward) {

        if (!showNav) {
          setState(() => showNav = true);
        }

      }

    });

  }

  @override
  Widget build(BuildContext context) {

    return WillPopScope(

      onWillPop: () async {

        /// If not on Home → go Home
        if (index != 0) {

          setState(() {

            index = 0;

          });

          return false;

        }

        /// If on Home → allow exit
        return true;

      },

      child: Scaffold(

        extendBody: true,

        body: PrimaryScrollController(

          controller: scrollController,

          child: screens[index],

        ),

        bottomNavigationBar:

        AnimatedSlide(

          duration:
              const Duration(milliseconds: 300),

          offset:
              showNav
                  ? Offset.zero
                  : const Offset(0, 1),

          child: PremiumBottomNav(

            selectedIndex: index,

            onChanged: (i) {

              setState(() {

                index = i;

              });

            },

          ),

        ),

      ),

    );

  }

}