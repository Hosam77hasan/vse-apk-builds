import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/order.dart';

class OrderProvider extends ChangeNotifier {
  final List<Order> _orders = [];
  bool _placing = false;

  List<Order> get orders => List.unmodifiable(_orders);
  bool get placing => _placing;

  Future<Order> placeOrder({
    required List<CartItem> items,
    required double total,
    required String customerName,
    required String phone,
    required String address,
    required String paymentMethod,
  }) async {
    _placing = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 900));
    final order = Order(
      id: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
      items: List.of(items),
      total: total,
      customerName: customerName,
      phone: phone,
      address: address,
      paymentMethod: paymentMethod,
      createdAt: DateTime.now(),
    );
    _orders.insert(0, order);
    _placing = false;
    notifyListeners();
    return order;
  }
}
