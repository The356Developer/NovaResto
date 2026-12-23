import 'package:novaresto/features/order/domain/order_entity.dart';

abstract interface class OrderRepository {
  OrderEntity? getActiveOrder();
  OrderEntity saveOrder(OrderEntity order);
  OrderEntity? advanceStatus();
}
