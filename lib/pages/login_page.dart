import 'package:calculate_app/pages/menu_page.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // logikanya
  final _usnController = TextEditingController();
  final _passController = TextEditingController();

  // logika button
  void _handleLogin(String usn) {
    if (_usnController.text == "tpmasik" && _passController.text == "123") {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Berhasil Login"),
          backgroundColor: Colors.green,
        ),
      );

      // pindah halaman menu
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => MenuPage(usn: usn)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Gagal Login!"), backgroundColor: Colors.red),
      );
    }
  }

  // build pagenya
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login'),
        backgroundColor: Colors.brown[700],
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                  Text(
                    "Calculus App",
                    style: TextStyle(
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                      color: Colors.brown[400],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    "Your computing helper",
                    style: TextStyle(fontSize: 15, color: Colors.black),
                    textAlign: TextAlign.center,
                  ),
            
                SizedBox(height: 30),
            
                // -- form input username
                TextField(
                  controller: _usnController,
                  decoration: InputDecoration(
                    hintText: 'Username',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
            
                SizedBox(height: 30),
            
                // -- form input password
                TextField(
                  controller: _passController,
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: 'Password',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
            
                SizedBox(height: 30),
            
                // login button
                SizedBox(
                  width: double.infinity,
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: ElevatedButton(
                      onPressed: () {
                        _handleLogin(_usnController.text);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.brown[400],
                      ),
                      child: Text("Login", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
