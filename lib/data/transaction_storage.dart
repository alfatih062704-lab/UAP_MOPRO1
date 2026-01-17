import 'cart_storage.dart';

class TransactionItem {
  final List<CartItem> items;
  final int total;
  final DateTime date;

  TransactionItem({
    required this.items,
    required this.total,
    required this.date,
  });
}

class TransactionStorage {
  static List<TransactionItem> transactions = [];

  static void add(TransactionItem item) {
    transactions.insert(0, item);
  }
}
