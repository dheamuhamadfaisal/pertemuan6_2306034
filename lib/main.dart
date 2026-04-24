import 'package:flutter/material.dart';
import 'home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController UsernameController = TextEditingController();
  final TextEditingController PasswordController = TextEditingController();

  // Fungsi untuk login
  void login() {
    if (_formKey.currentState!.validate()) {
      String username = UsernameController.text;
      String password = PasswordController.text;

    Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => HomePage(username: username)),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login Berhasil, Selamat Datang $username! Dengan Password: $password")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Halaman Login",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: UsernameController,
                decoration: const InputDecoration(
                  labelText: "Username",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Usename Tidak Boleh Kosong";
                  }
                  if (value.length < 4) {
                    return "Username Minimal 4 Karakter";
                  }
                  return null;
                },

              ),
               const SizedBox(height: 16.0),
              TextFormField(
                controller: PasswordController,
                decoration: const InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Password Tidak Boleh Kosong";
                  }
                  if (value.length < 4) {
                    return "Password Minimal 4 Karakter";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              ElevatedButton(
                onPressed: login,
                child: const Text("Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}