import 'product_model.dart';

class TransactionModel {
  final String id;
  final DateTime date;
  final List<ProductModel> items;
  final int total;

  TransactionModel({
    required this.id,
    required this.date,
    required this.items,
    required this.total,
  });
}
