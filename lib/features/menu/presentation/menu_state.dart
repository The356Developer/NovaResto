import 'package:equatable/equatable.dart';
import 'package:novaresto/features/menu/domain/dish.dart';

class MenuState extends Equatable {
  const MenuState({
    this.allDishes = const [],
    this.filteredDishes = const [],
    this.selectedCategory,
    this.searchQuery = '',
  });

  final List<Dish> allDishes;
  final List<Dish> filteredDishes;
  final DishCategory? selectedCategory;
  final String searchQuery;

  List<Dish> get popularDishes =>
      allDishes.where((dish) => dish.isPopular).toList();

  MenuState copyWith({
    List<Dish>? allDishes,
    List<Dish>? filteredDishes,
    DishCategory? selectedCategory,
    bool clearCategory = false,
    String? searchQuery,
  }) =>
      MenuState(
        allDishes: allDishes ?? this.allDishes,
        filteredDishes: filteredDishes ?? this.filteredDishes,
        selectedCategory:
            clearCategory ? null : (selectedCategory ?? this.selectedCategory),
        searchQuery: searchQuery ?? this.searchQuery,
      );

  @override
  List<Object?> get props => [
        allDishes,
        filteredDishes,
        selectedCategory,
        searchQuery,
      ];
}
