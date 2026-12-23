import 'package:novaresto/features/menu/domain/dish.dart';
import 'package:novaresto/features/menu/domain/menu_repository.dart';

/// Frontend-only in-memory implementation of [MenuRepository].
/// All photos and the 3D pizza model are bundled locally in assets/ for 100% offline reliability.
class InMemoryMenuRepository implements MenuRepository {
  static const String _pizzaModel = 'assets/models/pizza.glb';

  final List<Dish> _dishes = const [
    Dish(
      id: 'pizza-margherita',
      name: 'Pizza Margherita artisanale',
      category: DishCategory.pizzas,
      priceTnd: 24.00,
      prepMinutes: 15,
      description:
          'Pâte maturée 48h au feu de bois, sauce tomate San Marzano, mozzarella fior di latte fondante, feuilles de basilic frais et huile d’olive vierge.',
      imagePath: 'assets/images/pizza_margherita.jpg',
      allergens: ['Gluten', 'Lait'],
      model3dPath: _pizzaModel,
      isPopular: true,
    ),
    Dish(
      id: 'pizza-diavola',
      name: 'Pizza Diavola piquante',
      category: DishCategory.pizzas,
      priceTnd: 29.00,
      prepMinutes: 16,
      description:
          'Base tomate relevée, mozzarella fondante, tranches de pepperoni croustillant, pointe de piment doux et origan méditerranéen.',
      imagePath: 'assets/images/pizza_diavola.jpg',
      allergens: ['Gluten', 'Lait'],
      model3dPath: _pizzaModel,
      isPopular: true,
    ),
    Dish(
      id: 'pizza-4-fromages',
      name: 'Pizza Quattro Formaggi',
      category: DishCategory.pizzas,
      priceTnd: 31.00,
      prepMinutes: 16,
      description:
          'Harmonie crémeuse de mozzarella, gorgonzola doux, parmesan affiné 24 mois et provolone, poivre noir fraîchement concassé.',
      imagePath: 'assets/images/pizza_quattro_formaggi.jpg',
      allergens: ['Gluten', 'Lait', 'Noix'],
      model3dPath: _pizzaModel,
      isPopular: true,
    ),
    Dish(
      id: 'pizza-frutti-di-mare',
      name: 'Pizza Frutti di Mare',
      category: DishCategory.pizzas,
      priceTnd: 35.00,
      prepMinutes: 18,
      description:
          'Sauce tomate légère, crevettes saisies à l’ail, calamars tendres, persil frais et filet de citron jaune.',
      imagePath: 'assets/images/pizza_margherita.jpg',
      allergens: ['Gluten', 'Crustacés'],
      model3dPath: _pizzaModel,
      isPopular: false,
    ),
    Dish(
      id: 'bruschetta-classica',
      name: 'Bruschetta tomate & basilic',
      category: DishCategory.entrees,
      priceTnd: 14.00,
      prepMinutes: 8,
      description:
          'Trois tranches de pain au levain grillé, dés de tomates mûres, ail doux, basilic frais et filet d’huile d’olive extra vierge.',
      imagePath: 'assets/images/bruschetta.jpg',
      allergens: ['Gluten'],
      isPopular: false,
    ),
    Dish(
      id: 'tiramisu-maison',
      name: 'Tiramisu della Casa',
      category: DishCategory.desserts,
      priceTnd: 16.00,
      prepMinutes: 5,
      description:
          'Biscuits cuillère imbibés au café expresso, crème mascarpone onctueuse et voile de cacao amer.',
      imagePath: 'assets/images/tiramisu.jpg',
      allergens: ['Gluten', 'Lait', 'Noix'],
      isPopular: true,
    ),
    Dish(
      id: 'limonade-italienne',
      name: 'Limonade italienne maison',
      category: DishCategory.boissons,
      priceTnd: 9.00,
      prepMinutes: 3,
      description:
          'Citrons frais pressés minute, feuilles de menthe fraîche, eau pétillante fine et glace pilée.',
      imagePath: 'assets/images/limonade.jpg',
      allergens: [],
      isPopular: false,
    ),
  ];

  @override
  List<Dish> getAllDishes() => List.unmodifiable(_dishes);

  @override
  Dish? getDishById(String id) {
    for (final dish in _dishes) {
      if (dish.id == id) return dish;
    }
    return null;
  }
}
