import 'package:flutter/material.dart';

void main() {
  runApp(const LatihanSatu());
}

class LatihanSatu extends StatelessWidget {
  const LatihanSatu({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Hello Flutter!',
                style: TextStyle(
                  fontSize: 40, // Modul: Ubah ke 40
                  fontWeight: FontWeight.w900, // Modul: Ubah sangat tebal
                  color: Colors.red, // Modul: Ganti ke merah
                  letterSpacing: 2, // Modul: Tambah jarak huruf
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Ini teks biasa dengan ukuran kecil',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}