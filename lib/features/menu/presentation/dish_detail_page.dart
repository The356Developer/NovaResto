import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:novaresto/core/theme/app_colors.dart';
import 'package:novaresto/core/widgets/allergen_chip.dart';
import 'package:novaresto/core/widgets/nova_header.dart';
import 'package:novaresto/features/cart/presentation/cart_cubit.dart';
import 'package:novaresto/features/menu/presentation/menu_cubit.dart';
import 'package:novaresto/features/profile/domain/user_profile.dart';
import 'package:novaresto/features/profile/presentation/profile_cubit.dart';
import 'package:novaresto/features/profile/presentation/profile_state.dart';

/// Screen 03 — Fiche plat (flat document sheet, crisp radii, concise buttons).
class DishDetailPage extends StatefulWidget {
  const DishDetailPage({required this.dishId, super.key});

  final String dishId;

  @override
  State<DishDetailPage> createState() => _DishDetailPageState();
}

class _DishDetailPageState extends State<DishDetailPage> {
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    final dish = context.read<MenuCubit>().findById(widget.dishId);
    if (dish == null) {
      return Scaffold(
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Plat introuvable.'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => context.go('/menu'),
                  child: const Text('Menu'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final textTheme = Theme.of(context).textTheme;
    final totalPrice = dish.priceTnd * _quantity;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const NovaHeader(),
            Expanded(
              child: BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, profileState) {
                  final userAllergens = profileState.profile.activeAllergens;
                  final matchedAllergens = dish.allergens
                      .where(userAllergens.contains)
                      .toList();

                  return ListView(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 28),
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton.icon(
                          onPressed: () => context.pop(),
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 6,
                            ),
                          ),
                          icon: const Icon(
                            Icons.arrow_back_rounded,
                            color: AppColors.ink,
                            size: 20,
                          ),
                          label: const Text(
                            'Menu',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.ink,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),

                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          dish.imagePath,
                          height: 200,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          cacheWidth: 720,
                        ),
                      ),
                      const SizedBox(height: 16),

                      Text(dish.name, style: textTheme.headlineMedium),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Text(
                            dish.formattedPrice,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Préparé en ${dish.prepMinutes} min',
                            style: textTheme.bodyMedium,
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        dish.description,
                        style: textTheme.bodyLarge?.copyWith(
                          color: AppColors.textMuted,
                        ),
                      ),
                      if (dish.allergens.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: dish.allergens
                              .map(
                                (a) => AllergenChip(
                                  label: a,
                                  isWarning: userAllergens.contains(a),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                      const SizedBox(height: 18),

                      // Single flat sheet grouped by hairlines (MX-LAB pattern)
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Row 1: Allergies
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Allergies',
                                    style: textTheme.titleMedium,
                                  ),
                                  const SizedBox(height: 10),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    children: UserProfile.allKnownAllergens
                                        .map((allergen) {
                                      final selected =
                                          userAllergens.contains(allergen);
                                      return InkWell(
                                        onTap: () => context
                                            .read<ProfileCubit>()
                                            .toggleAllergen(allergen),
                                        borderRadius: BorderRadius.circular(6),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 14,
                                            vertical: 9,
                                          ),
                                          decoration: BoxDecoration(
                                            color: selected
                                                ? AppColors.ink
                                                : AppColors.background,
                                            borderRadius:
                                                BorderRadius.circular(6),
                                            border: Border.all(
                                              color: selected
                                                  ? AppColors.ink
                                                  : AppColors.border,
                                            ),
                                          ),
                                          child: Text(
                                            allergen,
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: selected
                                                  ? AppColors.onDark
                                                  : AppColors.ink,
                                            ),
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                  if (matchedAllergens.isNotEmpty) ...[
                                    const SizedBox(height: 12),
                                    Text(
                                      'Attention : contient ${matchedAllergens.join(", ")}.',
                                      style: const TextStyle(
                                        color: AppColors.danger,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            const Divider(height: 1, color: AppColors.border),
                            // Row 2: Quantity
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      'Quantité',
                                      style: textTheme.titleMedium,
                                    ),
                                  ),
                                  _QuantityStepper(
                                    quantity: _quantity,
                                    onDecrement: _quantity > 1
                                        ? () => setState(() => _quantity--)
                                        : null,
                                    onIncrement: () =>
                                        setState(() => _quantity++),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),

                      // Clean, short, high-contrast action buttons
                      if (dish.has3dModel) ...[
                        ElevatedButton.icon(
                          onPressed: () =>
                              context.push('/ar/view?dishId=${dish.id}'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.ink,
                            foregroundColor: AppColors.onDark,
                            minimumSize: const Size.fromHeight(52),
                          ),
                          icon: const Icon(Icons.view_in_ar_rounded, size: 20),
                          label: const Text('Voir en 3D / AR'),
                        ),
                        const SizedBox(height: 10),
                      ],
                      ElevatedButton(
                        onPressed: () {
                          context.read<CartCubit>().addDish(
                                dish,
                                quantity: _quantity,
                              );
                          context.go('/cart');
                        },
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size.fromHeight(52),
                        ),
                        child: Text(
                          'Commander · ${totalPrice.toStringAsFixed(2)} TND',
                        ),
                      ),
                    ],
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

class _QuantityStepper extends StatelessWidget {
  const _QuantityStepper({
    required this.quantity,
    required this.onDecrement,
    required this.onIncrement,
  });

  final int quantity;
  final VoidCallback? onDecrement;
  final VoidCallback onIncrement;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _StepperButton(icon: Icons.remove_rounded, onTap: onDecrement),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            '$quantity',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.ink,
            ),
          ),
        ),
        _StepperButton(icon: Icons.add_rounded, onTap: onIncrement),
      ],
    );
  }
}

class _StepperButton extends StatelessWidget {
  const _StepperButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: enabled ? AppColors.ink : AppColors.surfaceVariant,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(
          icon,
          color: enabled ? AppColors.onDark : AppColors.textMuted,
          size: 20,
        ),
      ),
    );
  }
}
