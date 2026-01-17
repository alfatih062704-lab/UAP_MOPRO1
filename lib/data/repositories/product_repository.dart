import '../../models/product_model.dart';
import '../datasources/product_dummy_data.dart';

class ProductRepository {
  List<ProductModel> getAll() {
    return ProductDummyData.products;
  }

  List<ProductModel> byCategory(String category) {
    return ProductDummyData.products
        .where((e) => e.category == category)
        .toList();
  }
}
