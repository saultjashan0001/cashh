// ignore_for_file: library_private_types_in_public_api
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'pages/home_teddy.dart';
import 'pages/thoughts.dart';
import 'pages/gallery.dart';

void main() {
  runApp(const RomanceApp());
}

class RomanceApp extends StatelessWidget {
  const RomanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFFE91E63),
        brightness: Brightness.light,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(),
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "❤️ Forever",
      theme: theme,
      home: const MainScaffold(),
    );
  }
}

class MainScaffold extends StatelessWidget {
  const MainScaffold({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text("FOR YOU 💖" "Click Heart Button", style: GoogleFonts.poppins(fontWeight: FontWeight.w700)),
          centerTitle: true,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: "Home"),
              Tab(icon: Icon(Icons.favorite), text: "Thoughts"),
              Tab(icon: Icon(Icons.photo_library), text: "Gallery"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            HomeTeddyPage(),
            ThoughtsPage(),
            GalleryPage(),
          ],
        ),
      ),
    );
  }
}
