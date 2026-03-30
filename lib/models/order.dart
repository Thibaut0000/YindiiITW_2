enum OrderStatus { pending, confirmed, cancelled }

class OrderItem {
  final String foodBoxId;
  final String restaurantName;
  final int quantity;
  final double unitPrice;

  const OrderItem({
    required this.foodBoxId,
    required this.restaurantName,
    required this.quantity,
    required this.unitPrice,
  });

  Map<String, dynamic> toJson() => {
        'foodBoxId': foodBoxId,
        'restaurantName': restaurantName,
        'quantity': quantity,
        'unitPrice': unitPrice,
      };

  factory OrderItem.fromJson(Map<String, dynamic> json) => OrderItem(
        foodBoxId: json['foodBoxId'] as String,
        restaurantName: json['restaurantName'] as String,
        quantity: json['quantity'] as int,
        unitPrice: (json['unitPrice'] as num).toDouble(),
      );
}

class Order {
  final String id;
  final List<OrderItem> items;
  final double totalAmount;
  final DateTime createdAt;
  final OrderStatus status;

  const Order({
    required this.id,
    required this.items,
    required this.totalAmount,
    required this.createdAt,
    required this.status,
  });

  Order copyWith({OrderStatus? status}) => Order(
        id: id,
        items: items,
        totalAmount: totalAmount,
        createdAt: createdAt,
        status: status ?? this.status,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'items': items.map((i) => i.toJson()).toList(),
        'totalAmount': totalAmount,
        'createdAt': createdAt.toIso8601String(),
        'status': status.name,
      };

  factory Order.fromJson(Map<String, dynamic> json) => Order(
        id: json['id'] as String,
        items: (json['items'] as List)
            .map((i) => OrderItem.fromJson(i as Map<String, dynamic>))
            .toList(),
        totalAmount: (json['totalAmount'] as num).toDouble(),
        createdAt: DateTime.parse(json['createdAt'] as String),
        status: OrderStatus.values.byName(json['status'] as String),
      );
}
