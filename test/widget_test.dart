import 'package:flutter_test/flutter_test.dart';
import 'package:novaresto/features/cart/data/in_memory_cart_repository.dart';
import 'package:novaresto/features/cart/presentation/cart_cubit.dart';
import 'package:novaresto/features/menu/data/in_memory_menu_repository.dart';
import 'package:novaresto/features/menu/domain/dish.dart';
import 'package:novaresto/features/menu/domain/get_dishes.dart';
import 'package:novaresto/features/menu/presentation/menu_cubit.dart';
import 'package:novaresto/features/order/data/in_memory_order_repository.dart';
import 'package:novaresto/features/order/domain/order_entity.dart';
import 'package:novaresto/features/order/presentation/order_cubit.dart';
import 'package:novaresto/features/profile/data/in_memory_profile_repository.dart';
import 'package:novaresto/features/profile/presentation/profile_cubit.dart';

void main() {
  group('MenuCubit', () {
    test('loads dishes and filters by category and search query', () {
      final repo = InMemoryMenuRepository();
      final cubit = MenuCubit(GetDishes(repo), GetDishById(repo));

      expect(cubit.state.allDishes, isNotEmpty);

      cubit.selectCategory(DishCategory.pizzas);
      expect(
        cubit.state.filteredDishes.every((d) => d.category == DishCategory.pizzas),
        isTrue,
      );

      cubit.updateSearch('margherita');
      expect(cubit.state.filteredDishes.length, 1);
      expect(cubit.state.filteredDishes.first.id, 'pizza-margherita');
    });
  });

  group('CartCubit', () {
    test('adds dishes, updates quantity, and applies NOVA10 promo code', () {
      final menuRepo = InMemoryMenuRepository();
      final pizza = menuRepo.getDishById('pizza-margherita')!;
      final cubit = CartCubit(InMemoryCartRepository());

      cubit.addDish(pizza, quantity: 2);
      expect(cubit.state.totalCount, 2);
      expect(cubit.state.subtotal, 48.0);

      cubit.applyPromoCode('NOVA10');
      expect(cubit.state.promoValid, isTrue);
      expect(cubit.state.discountAmount, closeTo(4.8, 0.001));
      expect(cubit.state.total, closeTo(43.2, 0.001));

      cubit.decrement(pizza.id);
      expect(cubit.state.totalCount, 1);
    });
  });

  group('ProfileCubit & OrderCubit', () {
    test('toggles allergens and advances order status step by step', () {
      final profileCubit = ProfileCubit(InMemoryProfileRepository());
      expect(profileCubit.state.profile.activeAllergens.contains('Gluten'), isFalse);

      profileCubit.toggleAllergen('Gluten');
      expect(profileCubit.state.profile.activeAllergens.contains('Gluten'), isTrue);

      final orderCubit = OrderCubit(InMemoryOrderRepository());
      final order = orderCubit.confirmOrder(
        items: const [],
        totalTnd: 24.0,
        tableLabel: 'Table 04',
      );
      expect(order.status, OrderStatus.enCuisine);

      orderCubit.advanceOrderStatus();
      expect(orderCubit.state.activeOrder?.status, OrderStatus.prete);

      orderCubit.advanceOrderStatus();
      expect(orderCubit.state.activeOrder?.status, OrderStatus.servie);
    });
  });
}
