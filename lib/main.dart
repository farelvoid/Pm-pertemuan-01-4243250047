import 'package:flutter/material.dart';

// Titik masuk utama program Dart/Flutter
void main() {
  runApp(const HelloApp());
}

// Widget akar aplikasi menggunakan StatelessWidget
class HelloApp extends StatelessWidget {
  const HelloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas Rutin 1 - Hello Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const HelloPage(),
    );
  }
}

// Halaman utama yang menampilkan identitas mahasiswa dan widget tambahan
class HelloPage extends StatelessWidget {
  const HelloPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pemrograman Mobile - Pertemuan 1'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Logo bawaan Flutter
              const FlutterLogo(size: 88),
              const SizedBox(height: 20),

              // Judul utama
              const Text(
                'Hello, World!',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // Identitas Mahasiswa
              const Text('Nama  : M. Farel Revansha Buulolo', style: TextStyle(fontSize: 16)),
              const Text('NIM   : 4243250047', style: TextStyle(fontSize: 16)),
              const Text('Kelas : PSIK-24D', style: TextStyle(fontSize: 16)),
              const SizedBox(height: 24),

              // Widget Tambahan Icon
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.school, color: Colors.green, size: 28),
                  SizedBox(width: 8),
                  Text(
                    'Universitas Negeri Medan',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Widget TambahanElevatedButton dengan SnackBar
              ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Halo! Environment Flutter siap digunakan.'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('Cek Status Praktikum'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}