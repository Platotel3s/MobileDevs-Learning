import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(title: "Login", home: Login()));
}

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 240, 240, 240),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 34, 119, 37),
        title: Text("Login page"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Email / username : "),
        ],
      ),
    );
  }
}
