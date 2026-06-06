import 'package:flutter/material.dart';

void main() {
  runApp(const LatihanEmpat());
}
class LatihanEmpat extends StatelessWidget {
  const LatihanEmpat({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey.shade100, // Warna latar belakang halaman
        appBar: AppBar(
          title: const Text('Latihan 4: Icon & Bottom Bar'),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: const Center(
          child: Text(
            'Area Konten Utama',
            style: TextStyle(fontSize: 20, color: Colors.grey),
          ),
        ),

        // --- INI ADALAH MOCK-UP BOTTOM BAR ---
        bottomNavigationBar: Container(
          height: 80, // Tinggi bar bawah
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 10,
                offset: const Offset(0, -5), // Bayangan ke arah atas
              )
            ],
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Jarak ikon sama rata
            children: [
              // Ikon 1: Warna Merah, Ukuran 64 (Eksperimen Modul)
              Icon(Icons.home, size: 64, color: Colors.red),

              // Ikon 2: Warna Hijau, Ukuran 48 (Eksperimen Modul)
              Icon(Icons.receipt_long, size: 48, color: Colors.green),

              // Ikon 3: Warna Ungu, Ukuran 32 (Eksperimen Modul)
              Icon(Icons.shopping_cart, size: 32, color: Colors.purple),

              // Ikon 4: Warna Default, Ukuran 24 (Eksperimen Modul)
              Icon(Icons.person, size: 24, color: Colors.black87),
            ],
          ),
        ),
      ),
    );
  }
}