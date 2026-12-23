import 'package:equatable/equatable.dart';
import 'package:novaresto/features/cart/domain/cart_item.dart';

class CartState extends Equatable {
  const CartState({
    this.items = const [],
    this.promoCode,
    this.promoFeedback,
    this.promoValid = false,
  });

  final List<CartItem> items;
  final String? promoCode;
  final String? promoFeedback;
  final bool promoValid;

  int get totalCount => items.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal => items.fold(0.0, (sum, item) => sum + item.lineTotal);

  double get discountAmount => promoValid ? subtotal * 0.10 : 0.0;

  double get total => (subtotal - discountAmount).clamp(0.0, double.infinity);

  CartState copyWith({
    List<CartItem>? items,
    String? promoCode,
    String? promoFeedback,
    bool? promoValid,
    bool clearPromo = false,
  }) =>
      CartState(
        items: items ?? this.items,
        promoCode: clearPromo ? null : (promoCode ?? this.promoCode),
        promoFeedback: clearPromo ? null : (promoFeedback ?? this.promoFeedback),
        promoValid: clearPromo ? false : (promoValid ?? this.promoValid),
      );

  @override
  List<Object?> get props => [items, promoCode, promoFeedback, promoValid];
}
