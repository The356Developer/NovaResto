import 'package:novaresto/features/order/domain/order_entity.dart';
import 'package:novaresto/features/order/domain/order_repository.dart';

class InMemoryOrderRepository implements OrderRepository {
  OrderEntity? _activeOrder;

  @override
  OrderEntity? getActiveOrder() => _activeOrder;

  @override
  OrderEntity saveOrder(OrderEntity order) {
    _activeOrder = order;
    return order;
  }

  @override
  OrderEntity? advanceStatus() {
    final current = _activeOrder;
    if (current == null) return null;
    final next = current.status.next;
    if (next == null) return current;
    _activeOrder = current.copyWith(status: next);
    return _activeOrder;
  }
}
