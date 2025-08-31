import 'package:flutter/material.dart';
import '../widgets/book_card.dart';
import 'book_detail_page.dart';

class HomePage extends StatelessWidget {
  final List<Map<String, dynamic>> books = [
    {
      'title': '11th Physics Guide',
      'owner': 'Prasana',
      'location': 'satur village',
      'image': 'assets/physics_guide.jpg',
    },
    {
      'title': '12th Chemistry Guide',
      'owner': 'Anand',
      'location': 'Chennai',
      'image': 'assets/chemistry_guide.jpg',
    },
    {
      'title': '11th Tamil Book',
      'owner': 'Anand',
      'location': 'Chennai',
      'image': 'assets/tamil_book.jpg',
    },
    {
      'title': '12th Physics Book',
      'owner': 'Prasana',
      'location': 'Satur Village',
      'image': 'assets/physics_book.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'KindleNest',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            sliver: const SliverToBoxAdapter(
              child: Text(
                'Available Books',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.68,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              delegate: SliverChildBuilderDelegate((context, index) {
                final book = books[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BookDetailPage(book: book),
                      ),
                    );
                  },
                  child: BookCard(
                    title: book['title'] ?? 'Untitled',
                    owner: book['owner'] ?? 'Unknown',
                    location: book['location'] ?? 'Unknown location',
                    image: book['image'] ?? 'assets/default_image.jpg',
                    free: true,
                  ),
                );
              }, childCount: books.length),
            ),
          ),
          const SliverPadding(padding: EdgeInsets.only(bottom: 20)),
        ],
      ),
    );
  }
}
