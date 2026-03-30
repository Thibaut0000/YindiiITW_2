import 'package:flutter/foundation.dart';
import '../models/food_box.dart';

class CartItem {
  final FoodBox foodBox;
  int quantity;

  CartItem({required this.foodBox, this.quantity = 1});
}

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  bool addItem(FoodBox box) {
    final index = _items.indexWhere((item) => item.foodBox.id == box.id);
    if (index >= 0) {
      if (_items[index].quantity >= box.availableCount) {
        return false;
      }
      _items[index].quantity++;
    } else {
      if (box.availableCount <= 0) {
        return false;
      }
      _items.add(CartItem(foodBox: box));
    }
    notifyListeners();
    return true;
  }

  void removeItem(String id) {
    _items.removeWhere((item) => item.foodBox.id == id);
    notifyListeners();
  }

  int get totalItemCount =>
      _items.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice => _items.fold(
      0.0, (sum, item) => sum + item.foodBox.discountedPrice * item.quantity);

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
