import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:insight_news/Core/Utiles/app_colors.dart';
import 'package:insight_news/Feutres/News/news_view.dart';
import 'package:insight_news/Feutres/Profile/profile_view.dart';
import 'package:insight_news/Feutres/Search/search_view.dart';
import 'package:insight_news/Feutres/Source/source_view.dart';

class NavBarView extends StatefulWidget {
  const NavBarView({super.key});

  @override
  State<NavBarView> createState() => _NavBarViewState();
}

class _NavBarViewState extends State<NavBarView> {
  int currentIndex = 0;
  late Box<bool> modeBox;
  List<Widget> screens = [
    NewsView(),
    SearchView(),
    SourceView(),
    ProfileView(),
  ];
  @override
  void initState() {
    super.initState();
    modeBox = Hive.box<bool>('mode');
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = modeBox.get('isDark') ?? false;
    return Scaffold(
      // -----------------IconButton---------------------
      appBar: AppBar(
        // surfaceTintColor: Colors.transparent,
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                modeBox.put('isDark', isDark = !isDark);
              });
            },
            icon: isDark
                ? const Icon(Icons.light_mode)
                : const Icon(Icons.dark_mode),
          ),
        ],
      ),
      // --------------------------------------

      // ----------------BottomNavigationBar----------------------
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Theme.of(context).primaryColor,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.lemonadacolor,
        unselectedItemColor: Theme.of(context).canvasColor,
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
            icon: Icon(Icons.file_present_rounded),
            label: 'Sources',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),

      // --------------------------------------
    );
  }
}
