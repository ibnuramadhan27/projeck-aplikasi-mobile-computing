import 'package:flutter/material.dart';
import 'tab_anime.dart';
import 'tab_watchlist.dart';
import 'tab_articles.dart';
import 'tab_profile.dart';
import 'tab_about.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int idx = 0;

  final pages = const [
    TabAnime(),
    TabWatchlist(),
    TabArticles(),
    TabProfile(),
    TabAbout(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[idx],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: idx,
        onTap: (i) => setState(() => idx = i),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.movie), label: "Anime"),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: "Watchlist"),
          BottomNavigationBarItem(icon: Icon(Icons.article), label: "Artikel"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: "About"),
        ],
      ),
    );
  }
}
