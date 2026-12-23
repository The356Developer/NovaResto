import 'package:equatable/equatable.dart';
import 'package:novaresto/features/order/domain/order_entity.dart';

class OrderState extends Equatable {
  const OrderState({
    this.activeOrder,
    this.selectedDeliveryMode = DeliveryMode.surPlace,
    this.selectedPaymentMethod = PaymentMethod.cardOrWallet,
  });

  final OrderEntity? activeOrder;
  final DeliveryMode selectedDeliveryMode;
  final PaymentMethod selectedPaymentMethod;

  OrderState copyWith({
    OrderEntity? activeOrder,
    DeliveryMode? selectedDeliveryMode,
    PaymentMethod? selectedPaymentMethod,
  }) =>
      OrderState(
        activeOrder: activeOrder ?? this.activeOrder,
        selectedDeliveryMode:
            selectedDeliveryMode ?? this.selectedDeliveryMode,
        selectedPaymentMethod:
            selectedPaymentMethod ?? this.selectedPaymentMethod,
      );

  @override
  List<Object?> get props => [
        activeOrder,
        selectedDeliveryMode,
        selectedPaymentMethod,
      ];
}
