import 'package:novaresto/features/menu/domain/dish.dart';

/// Repository contract in the Domain layer.
/// The UI and Use Cases depend only on this interface, never on how data is stored.
abstract interface class MenuRepository {
  List<Dish> getAllDishes();
  Dish? getDishById(String id);
}
