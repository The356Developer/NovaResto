import 'package:equatable/equatable.dart';
import 'package:novaresto/features/menu/domain/dish.dart';

/// Pure Dart entity representing one line item in the customer's cart.
class CartItem extends Equatable {
  const CartItem({
    required this.dish,
    required this.quantity,
  });

  final Dish dish;
  final int quantity;

  double get lineTotal => dish.priceTnd * quantity;

  CartItem copyWith({int? quantity}) => CartItem(
        dish: dish,
        quantity: quantity ?? this.quantity,
      );

  @override
  List<Object?> get props => [dish, quantity];
}
