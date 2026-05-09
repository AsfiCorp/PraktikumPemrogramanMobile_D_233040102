import 'package:flutter/material.dart';

void main() {
  runApp(const LatihanTiga());
}

class LatihanTiga extends StatelessWidget {
  const LatihanTiga({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Latihan 3: Row & Column')),
        body: Container(
          color: Colors.grey.shade200, // Background abu-abu agar batas layar terlihat
          child: Center(
            child: Row(
              // Modul: Bereksperimen dengan MainAxisAlignment
              // Coba ganti kata 'spaceEvenly' menjadi 'spaceBetween' atau 'center'
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(width: 50, height: 50, color: Colors.red),
                Container(width: 50, height: 50, color: Colors.green),
                Container(width: 50, height: 50, color: Colors.blue),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

