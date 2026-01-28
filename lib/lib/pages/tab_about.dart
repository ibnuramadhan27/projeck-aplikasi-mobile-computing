import 'package:flutter/material.dart';

class TabAbout extends StatelessWidget {
  const TabAbout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("About")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Image.asset("assets/images/logo.jpg", height: 120),
              const SizedBox(height: 12),
              const Text(
                "Anime Watchlist UAS",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                "Aplikasi untuk menyimpan daftar anime, status menonton, dan progress episode.\n\n"
                    "Fitur:\n"
                    "- Login & Register\n"
                    "- CRUD Anime\n"
                    "- CRUD Watchlist\n"
                    "- Artikel Anime\n"
                    "- SharedPreferences Session",
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
