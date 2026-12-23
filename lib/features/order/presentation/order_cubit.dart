import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:novaresto/features/cart/domain/cart_item.dart';
import 'package:novaresto/features/order/domain/order_entity.dart';
import 'package:novaresto/features/order/domain/order_repository.dart';
import 'package:novaresto/features/order/presentation/order_state.dart';

class OrderCubit extends Cubit<OrderState> {
  OrderCubit(this._repository)
      : super(OrderState(activeOrder: _repository.getActiveOrder()));

  final OrderRepository _repository;
  int _counter = 8429;

  void selectDeliveryMode(DeliveryMode mode) {
    emit(state.copyWith(selectedDeliveryMode: mode));
  }

  void selectPaymentMethod(PaymentMethod method) {
    emit(state.copyWith(selectedPaymentMethod: method));
  }

  OrderEntity confirmOrder({
    required List<CartItem> items,
    required double totalTnd,
    required String tableLabel,
  }) {
    final order = OrderEntity(
      id: 'NR-${_counter++}',
      tableLabel: tableLabel,
      items: List.unmodifiable(items),
      totalTnd: totalTnd,
      deliveryMode: state.selectedDeliveryMode,
      paymentMethod: state.selectedPaymentMethod,
      status: OrderStatus.enCuisine,
    );
    _repository.saveOrder(order);
    emit(state.copyWith(activeOrder: order));
    return order;
  }

  void advanceOrderStatus() {
    final updated = _repository.advanceStatus();
    if (updated != null) {
      emit(state.copyWith(activeOrder: updated));
    }
  }
}
