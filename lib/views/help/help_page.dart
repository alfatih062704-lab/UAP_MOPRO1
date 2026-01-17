import 'package:flutter/material.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text("Cara Belanja"),
        centerTitle: true,
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [

          _HelpStep(
            number: "1",
            title: "Pilih Makanan",
            description:
                "Pilih makanan favoritmu dari daftar produk yang tersedia.",
            icon: Icons.fastfood,
          ),

          _HelpStep(
            number: "2",
            title: "Masukkan ke Keranjang",
            description:
                "Tekan tombol tambah untuk memasukkan produk ke keranjang.",
            icon: Icons.add_shopping_cart,
          ),

          _HelpStep(
            number: "3",
            title: "Cek Keranjang",
            description:
                "Periksa kembali pesananmu di halaman keranjang.",
            icon: Icons.shopping_bag,
          ),

          _HelpStep(
            number: "4",
            title: "Checkout",
            description:
                "Lakukan pembayaran dan konfirmasi pesanan.",
            icon: Icons.payment,
          ),

          _HelpStep(
            number: "5",
            title: "Tunggu Pesanan",
            description:
                "Pesananmu akan segera diproses dan dikirim.",
            icon: Icons.delivery_dining,
          ),
        ],
      ),
    );
  }
}

class _HelpStep extends StatelessWidget {
  final String number;
  final String title;
  final String description;
  final IconData icon;

  const _HelpStep({
    required this.number,
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          CircleAvatar(
            backgroundColor: Colors.brown,
            child: Text(
              number,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icon, color: Colors.brown, size: 20),
                    const SizedBox(width: 6),
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: const TextStyle(color: Colors.black54),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
