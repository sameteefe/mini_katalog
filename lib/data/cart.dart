import '../models/cart_item.dart';
import '../models/product.dart';

class Cart {
  static final List<CartItem> items = [];

  static int get count => items.fold(0, (sum, item) => sum + item.quantity);

  static double get total => items.fold(0, (sum, item) => sum + item.total);

  static int quantityOf(Product product) {
    for (final item in items) {
      if (item.product.id == product.id) return item.quantity;
    }
    return 0;
  }

  static void add(Product product) {
    for (final item in items) {
      if (item.product.id == product.id) {
        item.quantity++;
        return;
      }
    }
    items.add(CartItem(product: product));
  }

  static void removeOne(Product product) {
    final item = items.firstWhere((item) => item.product.id == product.id);
    item.quantity--;
    if (item.quantity == 0) items.remove(item);
  }

  static void clear() => items.clear();
}
