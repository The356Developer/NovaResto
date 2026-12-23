import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:novaresto/core/theme/app_colors.dart';
import 'package:novaresto/core/widgets/nova_header.dart';
import 'package:novaresto/features/cart/presentation/cart_cubit.dart';
import 'package:novaresto/features/menu/domain/dish.dart';
import 'package:novaresto/features/menu/presentation/menu_cubit.dart';
import 'package:novaresto/features/menu/presentation/menu_state.dart';
import 'package:novaresto/features/profile/presentation/profile_cubit.dart';
import 'package:novaresto/features/profile/presentation/profile_state.dart';

/// Screen 02 — Menu (flat white sheet with 1px hairlines, fast decoded images,
/// short button labels, and quiet visual hierarchy).
class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const NovaHeader(),
            Expanded(
              child: BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, profileState) {
                  final activeAllergens = profileState.profile.activeAllergens;

                  return BlocBuilder<MenuCubit, MenuState>(
                    builder: (context, menuState) {
                      final dishes = menuState.filteredDishes;
                      return ListView(
                        padding: const EdgeInsets.fromLTRB(16, 18, 16, 28),
                        children: [
                          Text('Menu', style: textTheme.displaySmall),
                          const SizedBox(height: 4),
                          Text(
                            'Pizzas artisanales et saveurs d’Italie.',
                            style: textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 14),

                          TextField(
                            controller: _searchController,
                            onChanged: (value) =>
                                context.read<MenuCubit>().updateSearch(value),
                            style: const TextStyle(
                              fontSize: 15,
                              color: AppColors.ink,
                              fontWeight: FontWeight.w500,
                            ),
                            decoration: InputDecoration(
                              hintText: 'Rechercher un plat',
                              prefixIcon: const Icon(
                                Icons.search_rounded,
                                color: AppColors.textMuted,
                                size: 20,
                              ),
                              suffixIcon: menuState.searchQuery.isNotEmpty
                                  ? IconButton(
                                      icon: const Icon(
                                        Icons.close_rounded,
                                        color: AppColors.ink,
                                        size: 20,
                                      ),
                                      onPressed: () {
                                        _searchController.clear();
                                        context
                                            .read<MenuCubit>()
                                            .updateSearch('');
                                      },
                                    )
                                  : null,
                            ),
                          ),
                          const SizedBox(height: 12),

                          // Compact flat category tabs
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                _CategoryTab(
                                  label: 'Tous',
                                  selected: menuState.selectedCategory == null,
                                  onTap: () => context
                                      .read<MenuCubit>()
                                      .selectCategory(null),
                                ),
                                const SizedBox(width: 6),
                                ...DishCategory.values.map((category) {
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 6),
                                    child: _CategoryTab(
                                      label: category.label,
                                      selected:
                                          menuState.selectedCategory == category,
                                      onTap: () => context
                                          .read<MenuCubit>()
                                          .selectCategory(category),
                                    ),
                                  );
                                }),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),

                          if (dishes.isEmpty)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 32),
                              child: Text(
                                'Aucun plat trouvé.',
                                style: textTheme.bodyMedium,
                              ),
                            )
                          else
                            Container(
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Column(
                                children: [
                                  for (int i = 0; i < dishes.length; i++) ...[
                                    _MenuDishRow(
                                      dish: dishes[i],
                                      matchingAllergens: dishes[i]
                                          .allergens
                                          .where(activeAllergens.contains)
                                          .toList(),
                                    ),
                                    if (i < dishes.length - 1)
                                      const Divider(
                                        height: 1,
                                        color: AppColors.border,
                                      ),
                                  ],
                                ],
                              ),
                            ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryTab extends StatelessWidget {
  const _CategoryTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.ink : AppColors.surface,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: selected ? AppColors.ink : AppColors.border,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: selected ? AppColors.onDark : AppColors.ink,
          ),
        ),
      ),
    );
  }
}

class _MenuDishRow extends StatelessWidget {
  const _MenuDishRow({
    required this.dish,
    required this.matchingAllergens,
  });

  final Dish dish;
  final List<String> matchingAllergens;

  @override
  Widget build(BuildContext context) {
    final hasWarning = matchingAllergens.isNotEmpty;

    return InkWell(
      onTap: () => context.push('/dish/${dish.id}'),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: hasWarning
            ? const BoxDecoration(
                border: Border(
                  left: BorderSide(color: AppColors.danger, width: 3.5),
                ),
              )
            : null,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.asset(
                dish.imagePath,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
                cacheWidth: 240,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          dish.name,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontSize: 15,
                              ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        dish.formattedPrice,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    dish.has3dModel
                        ? '${dish.prepMinutes} min · Vue 3D / AR'
                        : '${dish.prepMinutes} min',
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textMuted,
                    ),
                  ),
                  if (hasWarning) ...[
                    const SizedBox(height: 4),
                    Text(
                      'Allergène : ${matchingAllergens.join(", ")}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.danger,
                      ),
                    ),
                  ],
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      SizedBox(
                        height: 38,
                        child: ElevatedButton(
                          onPressed: () => context.push('/dish/${dish.id}'),
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(100, 38),
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            textStyle: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          child: const Text('Choisir'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      SizedBox(
                        height: 38,
                        child: OutlinedButton(
                          onPressed: () {
                            context.read<CartCubit>().addDish(dish);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${dish.name} ajouté.'),
                                backgroundColor: AppColors.ink,
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(84, 38),
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            textStyle: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          child: const Text('Ajouter'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
