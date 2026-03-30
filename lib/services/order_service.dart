import '../models/order.dart';

class OrderService {
  final List<Order> _orders = [];

  Future<Order> createOrder({
    required List<OrderItem> items,
    required double totalAmount,
  }) async {
    await Future.delayed(const Duration(milliseconds: 600));
    final order = Order(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      items: items,
      totalAmount: totalAmount,
      createdAt: DateTime.now(),
      status: OrderStatus.pending,
    );
    _orders.add(order); 
    //edited
    return order;
  }

  Future<List<Order>> fetchOrders() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return List.from(_orders.reversed);
  }

  Future<Order> updateStatus(String id, OrderStatus status) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final index = _orders.indexWhere((o) => o.id == id);
    if (index == -1) throw Exception('Order $id not found');
    _orders[index] = _orders[index].copyWith(status: status);
    return _orders[index];
  }

  Future<void> deleteOrder(String id) async {
    await Future.delayed(const Duration(milliseconds: 400));
    _orders.removeWhere((o) => o.id == id);
  }
}
