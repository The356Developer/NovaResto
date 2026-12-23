import 'package:novaresto/features/cart/domain/cart_item.dart';
import 'package:novaresto/features/menu/domain/dish.dart';

abstract interface class CartRepository {
  List<CartItem> getItems();
  void addDish(Dish dish, {int quantity = 1});
  void updateQuantity(String dishId, int quantity);
  void clear();
}
