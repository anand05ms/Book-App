import 'package:flutter/material.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({Key? key}) : super(key: key);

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
    // Implement authentication logic (Firebase/Auth API/etc)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(isLogin ? 'Signing in...' : 'Signing up...')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // No AppBar, full-screen login/signup screen
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 80),
        child: Column(
          children: [
            Icon(Icons.menu_book_outlined, size: 72, color: Colors.black),
            const SizedBox(height: 8),
            Text(
              'KindleNest',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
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
              constraints: BoxConstraints(minWidth: 120, minHeight: 40),
              isSelected: [isLogin, !isLogin],
              onPressed: (index) {
                if (index == 0)
                  setState(() => isLogin = true);
                else
                  setState(() => isLogin = false);
              },
              children: [Text('Login'), Text('Sign Up')],
            ),
            const SizedBox(height: 24),
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: 'Email',
                prefixIcon: Icon(Icons.email_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Password',
                prefixIcon: Icon(Icons.lock_outline),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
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
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
