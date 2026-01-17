import 'package:flutter/material.dart';
import '../../data/cart_storage.dart';
import '../../data/transaction_storage.dart';
import '../../widgets/app_bar_custom.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      appBar: const AppBarCustom(title: "Checkout"),
      body: Column(
        children: [
          Expanded(child: _content()),
          _bottomBar(context),
        ],
      ),
    );
  }

  Widget _content() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _title("Alamat Pengiriman"),
        _addressCard(),

        const SizedBox(height: 24),

        _title("Ringkasan Pesanan"),
        const SizedBox(height: 12),
        ...CartStorage.items.map((e) {
          return _orderItem(
            name: e.product.name,
            qty: e.qty,
            price: e.product.price,
          );
        }).toList(),

        const SizedBox(height: 24),

        _title("Metode Pembayaran"),
        _paymentCard(),
      ],
    );
  }

  Widget _title(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    );
  }

  Widget _addressCard() {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(16),
      decoration: _box(),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Fatih", style: TextStyle(fontWeight: FontWeight.w600)),
          SizedBox(height: 6),
          Text(
            "Jl. Contoh No.123, Jakarta",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _orderItem({
    required String name,
    required int qty,
    required int price,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("$name x$qty"),
          Text(
            "Rp ${price * qty}",
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _paymentCard() {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(16),
      decoration: _box(),
      child: const Row(
        children: [
          Icon(Icons.payments_outlined),
          SizedBox(width: 12),
          Text(
            "Cash on Delivery",
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _bottomBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Total Pembayaran"),
              Text(
                "Rp ${CartStorage.total}",
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () {
                // 🔥 SIMPAN KE TRANSAKSI
                TransactionStorage.add(
                  TransactionItem(
                    items: List.from(CartStorage.items),
                    total: CartStorage.total,
                    date: DateTime.now(),
                  ),
                );

                // 🔥 KOSONGKAN CART
                CartStorage.clear();

                // 🔥 BALIK KE HOME
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Konfirmasi Pesanan",
                style:
                    TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          )
        ],
      ),
    );
  }

  BoxDecoration _box() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 8,
          offset: const Offset(0, 4),
        )
      ],
    );
  }
}
