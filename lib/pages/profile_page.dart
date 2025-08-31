import 'package:flutter/material.dart';
import '../widgets/stat_card.dart';

class ProfilePage extends StatefulWidget {
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Tab> myTabs = <Tab>[
    const Tab(text: 'Overview'),
    const Tab(text: 'My Books'),
    const Tab(text: 'Exchanges'),
  ];

  // User data (mocked for demo - in real app, fetch from backend or state)
  final String userName = 'Anand';
  final String userHandle = '@BookLover2024';
  final double rating = 4.8;
  final int booksExchanged = 47;
  final String memberSince = 'January 2022';
  final int availableBooksCount = 12;
  final int unreadMessagesCount = 5;

  // For overview tab (example activity data)
  final int booksGiven = 23;
  final int booksBought = 15;

  // Mock user's posted books for My Books tab
  List<Map<String, String>> myBooks = [
    {'title': '11th Physics Guide', 'location': 'Satur Village'},
    {'title': '12th Chemistry Guide', 'location': 'Chennai'},
    {'title': '11th Tamil Book', 'location': 'Chennai'},
  ];

  @override
  void initState() {
    _tabController = TabController(length: myTabs.length, vsync: this);
    super.initState();
  }

  void _removeBook(int index) {
    setState(() {
      myBooks.removeAt(index);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Removed "${myBooks[index]['title']}"')),
      );
    });
  }

  void _navigateSettings() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Navigate to Settings')));
  }

  void _navigateMessages() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Navigate to Messages')));
  }

  void _signOut() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirm Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Signed out')));
              // Add sign out logic here
            },
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final initials = userName
        .trim()
        .split(' ')
        .where((e) => e.isNotEmpty)
        .map((e) => e[0])
        .join();

    return Scaffold(
      appBar: AppBar(
        title: const Text('KindleNest'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Profile Header
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.black,
                  child: Text(
                    initials,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        userName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        userHandle,
                        style: TextStyle(color: Colors.grey[600], fontSize: 14),
                      ),
                    ],
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Edit profile tapped')),
                  ),
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Edit'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 0,
                  ),
                ),
              ],
            ),
          ),

          // Rating & Info
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Icon(Icons.star, size: 18, color: Colors.amber),
                const SizedBox(width: 4),
                Text(
                  rating.toString(),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '$booksExchanged books exchanged • Member since $memberSince',
                    style: TextStyle(color: Colors.grey[600]),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Tab Bar
          Container(
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
            ),
            child: TabBar(
              controller: _tabController,
              tabs: myTabs,
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey[400],
              indicatorColor: Colors.black,
              indicatorWeight: 3,
            ),
          ),

          // Tab Views
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Overview Tab
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          StatCard(
                            icon: Icons.card_giftcard_outlined,
                            title: 'Books Given',
                            value: booksGiven.toString(),
                          ),
                          StatCard(
                            icon: Icons.shopping_cart_outlined,
                            title: 'Books Bought',
                            value: booksBought.toString(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                      Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 1,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ListTile(
                              leading: const Icon(Icons.settings),
                              title: const Text(
                                'Settings',
                                style: TextStyle(fontSize: 16),
                              ),
                              onTap: _navigateSettings,
                            ),
                            const Divider(height: 1),
                            ListTile(
                              leading: const Icon(Icons.chat_bubble_outline),
                              title: const Text(
                                'Messages',
                                style: TextStyle(fontSize: 16),
                              ),
                              onTap: _navigateMessages,
                            ),
                            const Divider(height: 1),
                            ListTile(
                              leading: const Icon(
                                Icons.logout,
                                color: Colors.red,
                              ),
                              title: const Text(
                                'Sign Out',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.red,
                                ),
                              ),
                              onTap: _signOut,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // My Books Tab
                myBooks.isEmpty
                    ? const Center(child: Text('No books posted yet.'))
                    : ListView.separated(
                        padding: const EdgeInsets.all(24),
                        itemCount: myBooks.length,
                        separatorBuilder: (_, __) => const Divider(),
                        itemBuilder: (context, index) {
                          final book = myBooks[index];
                          return ListTile(
                            title: Text(book['title'] ?? ''),
                            subtitle: Text(book['location'] ?? ''),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                setState(() {
                                  final removedTitle = myBooks[index]['title'];
                                  myBooks.removeAt(index);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Removed "$removedTitle"'),
                                    ),
                                  );
                                });
                              },
                            ),
                          );
                        },
                      ),

                // Exchanges Tab
                const Center(child: Text('Exchanges content will be here')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
