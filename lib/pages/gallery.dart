import 'package:flutter/material.dart';

class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Local asset image paths — just rename your images accordingly in assets/images/
    const urls = [
  'assets/images/pic1.jpg',
  'assets/images/pic2.jpg',
  'assets/images/pic3.jpg',
  'assets/images/pic4.jpg',
  'assets/images/pic5.jpg',
  'assets/images/pic6.jpg',
  'assets/images/pic7.jpg',
  'assets/images/pic8.jpg',
];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Our Memories ❤️'),
        backgroundColor: const Color.fromARGB(255, 240, 99, 146),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),
          itemCount: urls.length,
          itemBuilder: (context, index) {
            final path = urls[index];
            return ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    path,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Center(child: Icon(Icons.error, color: Colors.red)),
                  ),
                  Positioned(
                    bottom: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(150, 142, 46, 78),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        "Pic ${index + 1}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
