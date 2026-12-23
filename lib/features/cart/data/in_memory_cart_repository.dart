import 'package:novaresto/features/cart/domain/cart_item.dart';
import 'package:novaresto/features/cart/domain/cart_repository.dart';
import 'package:novaresto/features/menu/domain/dish.dart';

/// Frontend-only in-memory cart storage.
class InMemoryCartRepository implements CartRepository {
  final List<CartItem> _items = [];

  @override
  List<CartItem> getItems() => List.unmodifiable(_items);

  @override
  void addDish(Dish dish, {int quantity = 1}) {
    final index = _items.indexWhere((item) => item.dish.id == dish.id);
    if (index >= 0) {
      final existing = _items[index];
      _items[index] = existing.copyWith(quantity: existing.quantity + quantity);
    } else {
      _items.add(CartItem(dish: dish, quantity: quantity));
    }
  }

  @override
  void updateQuantity(String dishId, int quantity) {
    final index = _items.indexWhere((item) => item.dish.id == dishId);
    if (index < 0) return;
    if (quantity <= 0) {
      _items.removeAt(index);
    } else {
      _items[index] = _items[index].copyWith(quantity: quantity);
    }
  }

  @override
  void clear() => _items.clear();
}
