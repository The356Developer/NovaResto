import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:novaresto/core/theme/app_colors.dart';
import 'package:novaresto/core/widgets/nova_header.dart';
import 'package:novaresto/features/ar_viewer/presentation/ar_viewer_page.dart';
import 'package:novaresto/features/menu/domain/dish.dart';
import 'package:novaresto/features/menu/presentation/menu_cubit.dart';
import 'package:novaresto/features/menu/presentation/menu_state.dart';
import 'package:novaresto/features/order/presentation/order_cubit.dart';
import 'package:novaresto/features/order/presentation/order_state.dart';
import 'package:novaresto/features/profile/presentation/profile_cubit.dart';
import 'package:novaresto/features/profile/presentation/profile_state.dart';

/// Screen 01 — Accueil (flat, document-like layout with tight radii & short buttons).
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const NovaHeader(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 28),
                children: [
                  BlocBuilder<ProfileCubit, ProfileState>(
                    builder: (context, profileState) {
                      final firstName =
                          profileState.profile.name.split(' ').first;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Bonjour $firstName.',
                            style: textTheme.displaySmall,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Visualisez vos plats en 3D à taille réelle avant de commander.',
                            style: textTheme.bodyMedium?.copyWith(fontSize: 15),
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 18),

                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            activeTabIndex.value = 2;
                            context.go('/ar');
                          },
                          child: const Text('Voir en 3D'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            activeTabIndex.value = 1;
                            context.go('/menu');
                          },
                          child: const Text('Voir le menu'),
                        ),
                      ),
                    ],
                  ),

                  BlocBuilder<OrderCubit, OrderState>(
                    builder: (context, orderState) {
                      final order = orderState.activeOrder;
                      if (order == null) return const SizedBox.shrink();
                      return Padding(
                        padding: const EdgeInsets.only(top: 16),
                        child: InkWell(
                          onTap: () => context.push('/tracking'),
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 14,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(8),
                              border: const Border(
                                left: BorderSide(
                                  color: AppColors.primary,
                                  width: 4,
                                ),
                                top: BorderSide(color: AppColors.border),
                                right: BorderSide(color: AppColors.border),
                                bottom: BorderSide(color: AppColors.border),
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Commande ${order.id} · ${order.status.label}',
                                        style: textTheme.titleMedium,
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        'Touchez pour suivre la préparation',
                                        style: textTheme.bodyMedium,
                                      ),
                                    ],
                                  ),
                                ),
                                const Icon(
                                  Icons.chevron_right_rounded,
                                  color: AppColors.ink,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 28),
                  Text('Plats populaires', style: textTheme.headlineSmall),
                  const SizedBox(height: 12),

                  BlocBuilder<MenuCubit, MenuState>(
                    builder: (context, state) {
                      final popular = state.popularDishes;
                      return Container(
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          children: [
                            for (int i = 0; i < popular.length; i++) ...[
                              _PopularDishRow(dish: popular[i]),
                              if (i < popular.length - 1)
                                const Divider(
                                  height: 1,
                                  color: AppColors.border,
                                ),
                            ],
                          ],
                        ),
                      );
                    },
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

class _PopularDishRow extends StatelessWidget {
  const _PopularDishRow({required this.dish});

  final Dish dish;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.push('/dish/${dish.id}'),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.asset(
                dish.imagePath,
                width: 64,
                height: 64,
                fit: BoxFit.cover,
                cacheWidth: 200,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dish.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontSize: 15,
                        ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    dish.has3dModel ? '3D / AR · ${dish.prepMinutes} min' : '${dish.prepMinutes} min',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: 13,
                        ),
                  ),
                ],
              ),
            ),
            Text(
              dish.formattedPrice,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
