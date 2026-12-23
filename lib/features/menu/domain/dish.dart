import 'package:equatable/equatable.dart';

enum DishCategory {
  entrees('Entrées'),
  pizzas('Pizzas'),
  desserts('Desserts'),
  boissons('Boissons');

  const DishCategory(this.label);
  final String label;
}

/// Pure Dart domain entity representing a dish on the NovaResto menu.
class Dish extends Equatable {
  const Dish({
    required this.id,
    required this.name,
    required this.category,
    required this.priceTnd,
    required this.prepMinutes,
    required this.description,
    required this.imagePath,
    required this.allergens,
    this.model3dPath,
    this.isPopular = false,
  });

  final String id;
  final String name;
  final DishCategory category;
  final double priceTnd;
  final int prepMinutes;
  final String description;
  final String imagePath;
  final List<String> allergens;
  final String? model3dPath;
  final bool isPopular;

  bool get has3dModel => model3dPath != null && model3dPath!.isNotEmpty;

  String get formattedPrice => '${priceTnd.toStringAsFixed(2)} TND';

  @override
  List<Object?> get props => [
        id,
        name,
        category,
        priceTnd,
        prepMinutes,
        description,
        imagePath,
        allergens,
        model3dPath,
        isPopular,
      ];
}
