import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:novaresto/features/menu/domain/dish.dart';
import 'package:novaresto/features/menu/domain/get_dishes.dart';
import 'package:novaresto/features/menu/presentation/menu_state.dart';

class MenuCubit extends Cubit<MenuState> {
  MenuCubit(this._getDishes, this._getDishById) : super(const MenuState()) {
    loadMenu();
  }

  final GetDishes _getDishes;
  final GetDishById _getDishById;

  void loadMenu() {
    final all = _getDishes();
    emit(MenuState(allDishes: all, filteredDishes: all));
  }

  void selectCategory(DishCategory? category) {
    final filtered = _getDishes(
      category: category,
      query: state.searchQuery,
    );
    emit(state.copyWith(
      selectedCategory: category,
      clearCategory: category == null,
      filteredDishes: filtered,
    ));
  }

  void updateSearch(String query) {
    final filtered = _getDishes(
      category: state.selectedCategory,
      query: query,
    );
    emit(state.copyWith(
      searchQuery: query,
      filteredDishes: filtered,
    ));
  }

  Dish? findById(String id) => _getDishById(id);
}
