import 'package:get_it/get_it.dart';
import 'package:novaresto/features/cart/data/in_memory_cart_repository.dart';
import 'package:novaresto/features/cart/domain/cart_repository.dart';
import 'package:novaresto/features/cart/presentation/cart_cubit.dart';
import 'package:novaresto/features/menu/data/in_memory_menu_repository.dart';
import 'package:novaresto/features/menu/domain/get_dishes.dart';
import 'package:novaresto/features/menu/domain/menu_repository.dart';
import 'package:novaresto/features/menu/presentation/menu_cubit.dart';
import 'package:novaresto/features/order/data/in_memory_order_repository.dart';
import 'package:novaresto/features/order/domain/order_repository.dart';
import 'package:novaresto/features/order/presentation/order_cubit.dart';
import 'package:novaresto/features/profile/data/in_memory_profile_repository.dart';
import 'package:novaresto/features/profile/domain/profile_repository.dart';
import 'package:novaresto/features/profile/presentation/profile_cubit.dart';

final sl = GetIt.instance;

/// Registers all in-memory repositories, use cases, and Cubits in one place.
/// Because everything depends on Domain interfaces, swapping to a real backend later
/// only requires changing the repository lines below.
void initDependencies() {
  if (sl.isRegistered<MenuRepository>()) return;

  // Data layer (frontend-only in-memory repositories)
  sl.registerLazySingleton<MenuRepository>(() => InMemoryMenuRepository());
  sl.registerLazySingleton<CartRepository>(() => InMemoryCartRepository());
  sl.registerLazySingleton<OrderRepository>(() => InMemoryOrderRepository());
  sl.registerLazySingleton<ProfileRepository>(() => InMemoryProfileRepository());

  // Domain layer (use cases)
  sl.registerLazySingleton(() => GetDishes(sl()));
  sl.registerLazySingleton(() => GetDishById(sl()));

  // Presentation layer (shared Cubits for the active session)
  sl.registerLazySingleton(() => MenuCubit(sl(), sl()));
  sl.registerLazySingleton(() => CartCubit(sl()));
  sl.registerLazySingleton(() => OrderCubit(sl()));
  sl.registerLazySingleton(() => ProfileCubit(sl()));
}
