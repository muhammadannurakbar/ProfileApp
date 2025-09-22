import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Data Diriku',
      home: const DataDirikuPage(),
    );
  }
}

class DataDirikuPage extends StatelessWidget {
  const DataDirikuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD9F1FF), // biru muda
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Foto Profil
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black26, width: 2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    "assets/profile.jpg", // ganti dengan gambar kamu
                    width: 200,
                    height: 250,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Nama Lengkap
              _buildBox("Nama Lengkapku", "Muhammad Amur Akbar"),

              // Tanggal Lahir
              _buildBox("Tanggal Lahirku", "12-DESEMBER-2004"),

              // Makanan Favorit dan Alamat Rumah → sejajar
              Row(
                children: [
                  Expanded(
                    child: _buildBox("Makanan Favoritku", "Nasi Padang\nMartabak Telor"),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildBox("Alamat Rumahku", "Jl. RAMANIA 1"),
                  ),
                ],
              ),

              // Tentangku
              _buildBox(
                "Tentangku",
                "SAYA YANG BERHOBI BERMAIN SEPEDA DAN BADMINTON DAN JUGA SUKA JALAN JALAN",
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget untuk setiap kotak
  Widget _buildBox(String title, String content) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black26, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header Label Oranye
          Container(
            decoration: const BoxDecoration(
              color: Color(0xFFF4A300), // oranye
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Center(
              child: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          // Isi Kotak
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Center(
              child: Text(
                content,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 15),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
