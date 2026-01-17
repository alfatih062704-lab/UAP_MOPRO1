import 'package:flutter/material.dart';
import '../../data/transaction_storage.dart';

class TransactionPage extends StatelessWidget {
  const TransactionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daftar Transaksi")),
      body: TransactionStorage.transactions.isEmpty
          ? const Center(child: Text("Belum ada transaksi"))
          : ListView.builder(
              itemCount: TransactionStorage.transactions.length,
              itemBuilder: (context, index) {
                final trx = TransactionStorage.transactions[index];
                return Card(
                  margin: const EdgeInsets.all(12),
                  child: ListTile(
                    title: Text("Total: Rp ${trx.total}"),
                    subtitle: Text(trx.date.toString()),
                  ),
                );
              },
            ),
    );
  }
}
