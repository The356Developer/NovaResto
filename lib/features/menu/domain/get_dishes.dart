import 'package:novaresto/features/menu/domain/dish.dart';
import 'package:novaresto/features/menu/domain/menu_repository.dart';

/// Use case: retrieve dishes from the menu, optionally filtered by category and query.
class GetDishes {
  const GetDishes(this._repository);
  final MenuRepository _repository;

  List<Dish> call({DishCategory? category, String query = ''}) {
    final normalized = query.trim().toLowerCase();
    return _repository.getAllDishes().where((dish) {
      final matchesCategory = category == null || dish.category == category;
      final matchesQuery = normalized.isEmpty ||
          dish.name.toLowerCase().contains(normalized) ||
          dish.description.toLowerCase().contains(normalized);
      return matchesCategory && matchesQuery;
    }).toList();
  }
}

/// Use case: retrieve a single dish by its unique ID.
class GetDishById {
  const GetDishById(this._repository);
  final MenuRepository _repository;

  Dish? call(String id) => _repository.getDishById(id);
}
