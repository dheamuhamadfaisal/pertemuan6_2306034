import 'package:flutter/material.dart';

// Halaman Utama (Home Page) dengan background pada teks
class HomePage extends StatelessWidget {
  final String username;

  const HomePage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Home Page",
          style: TextStyle(
            color: Color.fromARGB(255, 13, 0, 0),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 240, 241, 244),
      ),
      body: Center(
        child: Container(
          // Memberikan jarak antara teks dan tepi background
          padding: const EdgeInsets.all(20.0), 
          // Memberikan dekorasi untuk background
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 130, 68, 255), // Warna background
            borderRadius: BorderRadius.circular(15), // Sudut melengkung
            border: Border.all(color: const Color.fromARGB(255, 130, 68, 255)), // (Opsional) Garis pinggir
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min, // Agar ukuran container mengikuti isi teks
            children: [
              Text(
                "Selamat Datang, $username!",
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 255, 255, 255),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Anda berhasil login ke\nhalaman home!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: const Color.fromARGB(255, 255, 255, 255),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}