import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:novaresto/features/cart/domain/cart_repository.dart';
import 'package:novaresto/features/cart/presentation/cart_state.dart';
import 'package:novaresto/features/menu/domain/dish.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit(this._repository) : super(CartState(items: _repository.getItems()));

  final CartRepository _repository;

  void addDish(Dish dish, {int quantity = 1}) {
    _repository.addDish(dish, quantity: quantity);
    emit(state.copyWith(items: _repository.getItems()));
  }

  void increment(String dishId) {
    final current = state.items.firstWhere((item) => item.dish.id == dishId);
    _repository.updateQuantity(dishId, current.quantity + 1);
    emit(state.copyWith(items: _repository.getItems()));
  }

  void decrement(String dishId) {
    final current = state.items.firstWhere((item) => item.dish.id == dishId);
    _repository.updateQuantity(dishId, current.quantity - 1);
    emit(state.copyWith(items: _repository.getItems()));
  }

  void applyPromoCode(String rawCode) {
    final code = rawCode.trim().toUpperCase();
    if (code.isEmpty) {
      emit(state.copyWith(clearPromo: true));
      return;
    }
    if (code == 'NOVA10') {
      emit(state.copyWith(
        promoCode: code,
        promoValid: true,
        promoFeedback: 'Code NOVA10 appliqué : -10% sur votre commande !',
      ));
    } else {
      emit(state.copyWith(
        promoCode: code,
        promoValid: false,
        promoFeedback: 'Code invalide. Essayez NOVA10 pour -10%.',
      ));
    }
  }

  void clear() {
    _repository.clear();
    emit(const CartState());
  }
}
