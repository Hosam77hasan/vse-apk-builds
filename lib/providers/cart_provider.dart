import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();
  int get itemCount =>
      _items.values.fold(0, (sum, item) => sum + item.quantity);
  double get subtotal =>
      _items.values.fold(0.0, (sum, item) => sum + item.total);
  double get shipping => _items.isEmpty ? 0.0 : 25.0;
  double get total => subtotal + shipping;
  bool get isEmpty => _items.isEmpty;

  int quantityOf(String productId) => _items[productId]?.quantity ?? 0;

  void add(Product product, {int quantity = 1}) {
    final existing = _items[product.id];
    final newQty = (existing?.quantity ?? 0) + quantity;
    if (newQty > product.stock) return;
    _items[product.id] = CartItem(product: product, quantity: newQty);
    notifyListeners();
  }

  void increment(String productId) {
    final item = _items[productId];
    if (item == null) return;
    if (item.quantity >= item.product.stock) return;
    _items[productId] = item.copyWith(quantity: item.quantity + 1);
    notifyListeners();
  }

  void decrement(String productId) {
    final item = _items[productId];
    if (item == null) return;
    if (item.quantity <= 1) {
      _items.remove(productId);
    } else {
      _items[productId] = item.copyWith(quantity: item.quantity - 1);
    }
    notifyListeners();
  }

  void remove(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
