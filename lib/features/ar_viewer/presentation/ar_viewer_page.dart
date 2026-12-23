import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import 'package:novaresto/core/theme/app_colors.dart';
import 'package:novaresto/core/widgets/allergen_chip.dart';
import 'package:novaresto/features/cart/presentation/cart_cubit.dart';
import 'package:novaresto/features/menu/presentation/menu_cubit.dart';
import 'package:novaresto/features/profile/presentation/profile_cubit.dart';
import 'package:novaresto/features/profile/presentation/profile_state.dart';

/// Tracks which bottom tab is active so the heavy 3D WebView is ONLY mounted
/// while the user is actually viewing the 3D / AR tab (eliminates background lag).
final ValueNotifier<int> activeTabIndex = ValueNotifier<int>(1);

/// Screen 04 — Vue 3D & Réalité Augmentée (Google Scene Viewer + 360° fallback).
/// Uses `model_viewer_plus` with `arScale: ArScale.fixed` so the 32cm pizza.glb
/// appears at exact real-life restaurant size when placed on a table.
class ArViewerPage extends StatefulWidget {
  const ArViewerPage({this.dishId, this.showBackButton = false, super.key});

  final String? dishId;
  final bool showBackButton;

  @override
  State<ArViewerPage> createState() => _ArViewerPageState();
}

class _ArViewerPageState extends State<ArViewerPage> {
  // Default to false so the GPU isn't hammered continuously until the user taps "360°".
  bool _autoRotate = false;

  @override
  Widget build(BuildContext context) {
    final menuCubit = context.read<MenuCubit>();
    final dish =
        (widget.dishId != null ? menuCubit.findById(widget.dishId!) : null) ??
            menuCubit.state.allDishes.firstWhere(
              (d) => d.has3dModel,
              orElse: () => menuCubit.state.allDishes.first,
            );

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Clean flat top bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(
                  bottom: BorderSide(color: AppColors.border, width: 1),
                ),
              ),
              child: Row(
                children: [
                  if (widget.showBackButton) ...[
                    InkWell(
                      onTap: () => context.pop(),
                      borderRadius: BorderRadius.circular(6),
                      child: const Padding(
                        padding: EdgeInsets.all(6),
                        child: Icon(
                          Icons.arrow_back_rounded,
                          color: AppColors.ink,
                          size: 22,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          dish.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const Text(
                          'Aperçu 3D · Taille réelle (32 cm)',
                          style: TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    dish.formattedPrice,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink,
                    ),
                  ),
                ],
              ),
            ),

            // 3D Stage — only mounted when actually visible!
            Expanded(
              child: ValueListenableBuilder<int>(
                valueListenable: activeTabIndex,
                builder: (context, tabIndex, _) {
                  final shouldMountWebView =
                      widget.showBackButton || tabIndex == 2;
                  if (!shouldMountWebView) {
                    return const SizedBox.shrink();
                  }
                  return ModelViewer(
                    backgroundColor: AppColors.background,
                    src: dish.model3dPath ?? 'assets/models/pizza.glb',
                    alt: 'Modèle 3D de ${dish.name}',
                    ar: true,
                    arModes: const ['scene-viewer', 'webxr', 'quick-look'],
                    arScale: ArScale.fixed,
                    autoRotate: _autoRotate,
                    cameraControls: true,
                    disableZoom: false,
                  );
                },
              ),
            ),

            // Flat bottom panel separated by a hairline
            Container(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(
                  top: BorderSide(color: AppColors.border, width: 1),
                ),
              ),
              child: BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, profileState) {
                  final activeAllergens = profileState.profile.activeAllergens;
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Glissez pour tourner, ou touchez l’icône AR sur le modèle.',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textMuted,
                        ),
                      ),
                      if (dish.allergens.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: dish.allergens
                              .map(
                                (a) => AllergenChip(
                                  label: a,
                                  isWarning: activeAllergens.contains(a),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () =>
                                  setState(() => _autoRotate = !_autoRotate),
                              child: Text(_autoRotate ? 'Pause' : '360°'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 2,
                            child: ElevatedButton(
                              onPressed: () {
                                context.read<CartCubit>().addDish(dish);
                                context.go('/cart');
                              },
                              child: const Text('Commander'),
                            ),
                          ),
                        ],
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
