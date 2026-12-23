import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:novaresto/core/theme/app_colors.dart';
import 'package:novaresto/core/widgets/nova_header.dart';
import 'package:novaresto/features/cart/domain/cart_item.dart';
import 'package:novaresto/features/cart/presentation/cart_cubit.dart';
import 'package:novaresto/features/cart/presentation/cart_state.dart';

/// Screen 05 — Mon panier (flat sheet, tight radii, short buttons).
class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final TextEditingController _promoController = TextEditingController();

  @override
  void dispose() {
    _promoController.dispose();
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
              child: BlocBuilder<CartCubit, CartState>(
                builder: (context, state) {
                  if (state.items.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.all(24),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Votre panier est vide',
                              style: textTheme.headlineSmall,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Choisissez un plat depuis le menu.',
                              textAlign: TextAlign.center,
                              style: textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 20),
                            SizedBox(
                              width: 180,
                              child: ElevatedButton(
                                onPressed: () => context.go('/menu'),
                                child: const Text('Voir le menu'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return ListView(
                    padding: const EdgeInsets.fromLTRB(16, 18, 16, 28),
                    children: [
                      Text('Mon panier', style: textTheme.displaySmall),
                      const SizedBox(height: 14),

                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          children: [
                            for (int i = 0; i < state.items.length; i++) ...[
                              _CartRow(item: state.items[i]),
                              if (i < state.items.length - 1)
                                const Divider(
                                  height: 1,
                                  color: AppColors.border,
                                ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),

                      Text('Code promo', style: textTheme.titleMedium),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _promoController,
                              textCapitalization: TextCapitalization.characters,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColors.ink,
                              ),
                              decoration: const InputDecoration(
                                hintText: 'Ex : NOVA10',
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: () => context
                                .read<CartCubit>()
                                .applyPromoCode(_promoController.text),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.ink,
                              foregroundColor: AppColors.onDark,
                              minimumSize: const Size(104, 48),
                            ),
                            child: const Text('Appliquer'),
                          ),
                        ],
                      ),
                      if (state.promoFeedback != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          state.promoFeedback!,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: state.promoValid
                                ? AppColors.sageDark
                                : AppColors.danger,
                          ),
                        ),
                      ],
                      const SizedBox(height: 18),

                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          children: [
                            _TotalRow(
                              label: 'Sous-total · ${state.totalCount} plat(s)',
                              value: '${state.subtotal.toStringAsFixed(2)} TND',
                            ),
                            if (state.discountAmount > 0) ...[
                              const SizedBox(height: 8),
                              _TotalRow(
                                label: 'Réduction (${state.promoCode})',
                                value:
                                    '-${state.discountAmount.toStringAsFixed(2)} TND',
                                valueColor: AppColors.sageDark,
                              ),
                            ],
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 12),
                              child: Divider(
                                height: 1,
                                color: AppColors.border,
                              ),
                            ),
                            _TotalRow(
                              label: 'Total',
                              value: '${state.total.toStringAsFixed(2)} TND',
                              isGrandTotal: true,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),

                      ElevatedButton(
                        onPressed: () => context.push('/checkout'),
                        child: const Text('Continuer'),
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

class _CartRow extends StatelessWidget {
  const _CartRow({required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.asset(
              item.dish.imagePath,
              width: 56,
              height: 56,
              fit: BoxFit.cover,
              cacheWidth: 160,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.dish.name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 15,
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.dish.formattedPrice,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              _MiniStepButton(
                icon: Icons.remove_rounded,
                onTap: () => context.read<CartCubit>().decrement(item.dish.id),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  '${item.quantity}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.ink,
                  ),
                ),
              ),
              _MiniStepButton(
                icon: Icons.add_rounded,
                onTap: () => context.read<CartCubit>().increment(item.dish.id),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniStepButton extends StatelessWidget {
  const _MiniStepButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: AppColors.ink,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icon, color: AppColors.onDark, size: 18),
      ),
    );
  }
}

class _TotalRow extends StatelessWidget {
  const _TotalRow({
    required this.label,
    required this.value,
    this.isGrandTotal = false,
    this.valueColor,
  });

  final String label;
  final String value;
  final bool isGrandTotal;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: isGrandTotal ? 17 : 14,
              fontWeight: isGrandTotal ? FontWeight.w800 : FontWeight.w500,
              color: isGrandTotal ? AppColors.ink : AppColors.textMuted,
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isGrandTotal ? 18 : 15,
            fontWeight: FontWeight.w800,
            color: valueColor ?? AppColors.ink,
          ),
        ),
      ],
    );
  }
}
