import 'cart_item.dart';

class Order {
  final String id;
  final List<CartItem> items;
  final double total;
  final String customerName;
  final String phone;
  final String address;
  final String paymentMethod;
  final DateTime createdAt;

  const Order({
    required this.id,
    required this.items,
    required this.total,
    required this.customerName,
    required this.phone,
    required this.address,
    required this.paymentMethod,
    required this.createdAt,
  });

  factory Order.fromJson(Map<String, dynamic> json) => Order(
        id: json['id'] as String,
        total: (json['total'] as num).toDouble(),
        customerName: json['customerName'] as String,
        phone: json['phone'] as String,
        address: json['address'] as String,
        paymentMethod: json['paymentMethod'] as String,
        createdAt: DateTime.parse(json['createdAt'] as String),
        items: const [],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'total': total,
        'customerName': customerName,
        'phone': phone,
        'address': address,
        'paymentMethod': paymentMethod,
        'createdAt': createdAt.toIso8601String(),
      };
}
