import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/search_page.dart';
import 'pages/add_book_page.dart';
import 'pages/profile_page.dart';
import 'pages/auth_page.dart'; // Import your AuthPage here

void main() {
  runApp(const KindleNestApp());
}

class KindleNestApp extends StatelessWidget {
  const KindleNestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KindleNest',
      theme: ThemeData(
        primaryColor: Colors.black,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          titleTextStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        fontFamily: 'Poppins',
      ),
      debugShowCheckedModeBanner: false,
      // Start with AuthPage as initial route
      home: const AuthPageWrapper(),
    );
  }
}

// Wrapper widget to handle authentication state (simplified)
class AuthPageWrapper extends StatefulWidget {
  const AuthPageWrapper({super.key});

  @override
  State<AuthPageWrapper> createState() => _AuthPageWrapperState();
}

class _AuthPageWrapperState extends State<AuthPageWrapper> {
  bool _isAuthenticated =
      false; // Manage auth state here (replace with real auth logic)

  void _onAuthenticated() {
    setState(() {
      _isAuthenticated = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isAuthenticated) {
      return MainScreen();
    } else {
      // Pass a callback to AuthPage to notify upon successful login/signup
      return AuthPage(onAuthenticated: _onAuthenticated);
    }
  }
}

// Updated AuthPage with a callback for authentication success

class AuthPage extends StatefulWidget {
  final VoidCallback onAuthenticated;

  const AuthPage({super.key, required this.onAuthenticated});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool isLogin = true;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void toggleAuthMode() {
    setState(() {
      isLogin = !isLogin;
    });
  }

  void submit() {
    // TODO: Add your actual authentication here.

    // On successful login/signup:
    widget.onAuthenticated();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isLogin ? 'Signed in successfully!' : 'Signed up successfully!',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 80),
        child: Column(
          children: [
            const Icon(Icons.menu_book_outlined, size: 72, color: Colors.black),
            const SizedBox(height: 8),
            const Text(
              'KindleNest',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Share books with your community',
              style: TextStyle(color: Colors.grey[600]),
            ),
            const SizedBox(height: 32),
            ToggleButtons(
              borderRadius: BorderRadius.circular(8),
              fillColor: Colors.black,
              borderColor: Colors.grey[400],
              selectedBorderColor: Colors.black,
              selectedColor: Colors.white,
              color: Colors.grey[600],
              constraints: const BoxConstraints(minWidth: 120, minHeight: 40),
              isSelected: [isLogin, !isLogin],
              onPressed: (index) {
                setState(() {
                  isLogin = index == 0;
                });
              },
              children: const [Text('Login'), Text('Sign Up')],
            ),
            const SizedBox(height: 24),
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                prefixIcon: Icon(Icons.email_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                prefixIcon: Icon(Icons.lock_outline),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                suffixIcon: Icon(Icons.visibility_off),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  isLogin ? 'Sign In' : 'Sign Up',
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  final List<Widget> _pages = [
    HomePage(),
    SearchPage(),
    AddBookPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            label: 'Add Book',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
