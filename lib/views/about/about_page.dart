import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text("Tentang Dapoerin"),
        centerTitle: true,
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          // ===== LOGO / ICON =====
          Center(
            child: Column(
              children: const [
                CircleAvatar(
                  radius: 45,
                  backgroundColor: Colors.brown,
                  child: Icon(Icons.restaurant, color: Colors.white, size: 40),
                ),
                SizedBox(height: 12),
                Text(
                  "Dapoerin",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  "Aplikasi Pemesanan Makanan",
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ===== DESKRIPSI =====
          _infoCard(
            title: "Tentang Aplikasi",
            content:
                "Dapoerin adalah aplikasi pemesanan makanan yang memudahkan pengguna dalam memilih, memesan, dan menikmati makanan favorit secara cepat dan praktis.",
          ),

          _infoCard(
            title: "Tujuan",
            content:
                "Aplikasi ini dibuat untuk membantu pengguna mendapatkan layanan pemesanan makanan dengan tampilan sederhana, modern, dan mudah digunakan.",
          ),

          _infoCard(
            title: "Fitur Utama",
            content:
                "• Pemesanan makanan\n• Keranjang belanja\n• Checkout\n• Riwayat transaksi\n• Pengaturan akun",
          ),

          const SizedBox(height: 10),

          // ===== DEVELOPER =====
          _infoCard(
            title: "Dikembangkan Oleh",
            content:
                "SEKANDUNG BOYS\nMahasiswa Informatika\nUniversitas Pakuan",
          ),

          const SizedBox(height: 20),

          // ===== VERSION =====
          Center(
            child: Text(
              "Versi Aplikasi 1.0.0",
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoCard({required String title, required String content}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: Colors.brown,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: const TextStyle(color: Colors.black87, height: 1.4),
          ),
        ],
      ),
    );
  }
}
