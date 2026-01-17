import '../models/product_model.dart';

class CartItem {
  final ProductModel product;
  int qty;

  CartItem({required this.product, this.qty = 1});
}

class CartStorage {
  static final List<CartItem> _items = [];

  static List<CartItem> get items => _items;

  static void add(ProductModel product) {
    final index =
        _items.indexWhere((item) => item.product.id == product.id);

    if (index >= 0) {
      _items[index].qty++;
    } else {
      _items.add(CartItem(product: product));
    }
  }

  static void increase(ProductModel product) {
    final index =
        _items.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      _items[index].qty++;
    }
  }

  static void decrease(ProductModel product) {
    final index =
        _items.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      if (_items[index].qty > 1) {
        _items[index].qty--;
      } else {
        _items.removeAt(index);
      }
    }
  }

  static void remove(ProductModel product) {
    _items.removeWhere((item) => item.product.id == product.id);
  }

  static int get total {
    return _items.fold(
      0,
      (sum, item) => sum + (item.product.price * item.qty),
    );
  }

  static void clear() {
    _items.clear();
  }

  static int get totalItems {
  return _items.fold(0, (sum, item) => sum + item.qty);
}

}
