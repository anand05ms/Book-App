import 'package:flutter/material.dart';
import '../widgets/book_card.dart';
import 'book_detail_page.dart';

class SearchPage extends StatefulWidget {
  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> allBooks = [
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

  List<Map<String, dynamic>> _filteredBooks = [];

  @override
  void initState() {
    super.initState();
    _filteredBooks = List.from(allBooks);
    _searchController.addListener(_filterBooks);
  }

  void _filterBooks() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredBooks = List.from(allBooks);
      } else {
        _filteredBooks = allBooks.where((book) {
          return book['title'].toLowerCase().contains(query) ||
              book['owner'].toLowerCase().contains(
                query,
              ); // Changed 'author' to 'owner'
        }).toList();
      }
    });
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterBooks);
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'KindleNest',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search by title or author...',
                prefixIcon: Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: Icon(Icons.filter_list),
                  onPressed: () {
                    // Implement filter menu if needed
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 16,
                ),
              ),
            ),
            SizedBox(height: 16),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${_filteredBooks.length} books available for exchange',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                itemCount: _filteredBooks.length,
                separatorBuilder: (context, index) => SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final book = _filteredBooks[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SearchBookDetailPage(book: book),
                        ),
                      );
                    },
                    child: BookCard(
                      title: book['title'],
                      owner: book['owner'],
                      location: book['location'],
                      image: book['image'],
                      free: true,
                      isHorizontal: true,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Custom detail page for search results to differentiate
class SearchBookDetailPage extends StatelessWidget {
  final Map<String, dynamic> book;

  const SearchBookDetailPage({Key? key, required this.book}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BookDetailPage(book: book);
  }
}
