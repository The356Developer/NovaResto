import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:novaresto/core/theme/app_colors.dart';
import 'package:novaresto/core/widgets/nova_header.dart';
import 'package:novaresto/features/cart/presentation/cart_cubit.dart';
import 'package:novaresto/features/order/domain/order_entity.dart';
import 'package:novaresto/features/order/presentation/order_cubit.dart';
import 'package:novaresto/features/order/presentation/order_state.dart';
import 'package:novaresto/features/profile/presentation/profile_cubit.dart';

/// Screen 06 — Commander (flat hairline-grouped options, tight radii).
class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final cartState = context.watch<CartCubit>().state;
    final profile = context.watch<ProfileCubit>().state.profile;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const NovaHeader(),
            Expanded(
              child: BlocBuilder<OrderCubit, OrderState>(
                builder: (context, orderState) {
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
                            'Panier',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.ink,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Finaliser la commande',
                        style: textTheme.displaySmall,
                      ),
                      const SizedBox(height: 18),

                      Text('Retrait', style: textTheme.titleMedium),
                      const SizedBox(height: 8),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          children: [
                            for (int i = 0;
                                i < DeliveryMode.values.length;
                                i++) ...[
                              _SelectionRow(
                                title: DeliveryMode.values[i].title,
                                subtitle: DeliveryMode.values[i] ==
                                        DeliveryMode.surPlace
                                    ? profile.tableSubtitle
                                    : DeliveryMode.values[i].subtitle,
                                selected: orderState.selectedDeliveryMode ==
                                    DeliveryMode.values[i],
                                onTap: () => context
                                    .read<OrderCubit>()
                                    .selectDeliveryMode(DeliveryMode.values[i]),
                              ),
                              if (i < DeliveryMode.values.length - 1)
                                const Divider(
                                  height: 1,
                                  color: AppColors.border,
                                ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),

                      Text('Paiement', style: textTheme.titleMedium),
                      const SizedBox(height: 8),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          children: [
                            for (int i = 0;
                                i < PaymentMethod.values.length;
                                i++) ...[
                              _SelectionRow(
                                title: PaymentMethod.values[i].title,
                                subtitle: PaymentMethod.values[i].subtitle,
                                selected: orderState.selectedPaymentMethod ==
                                    PaymentMethod.values[i],
                                onTap: () => context
                                    .read<OrderCubit>()
                                    .selectPaymentMethod(
                                      PaymentMethod.values[i],
                                    ),
                              ),
                              if (i < PaymentMethod.values.length - 1)
                                const Divider(
                                  height: 1,
                                  color: AppColors.border,
                                ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 22),

                      ElevatedButton(
                        onPressed: cartState.items.isEmpty
                            ? null
                            : () {
                                context.read<OrderCubit>().confirmOrder(
                                      items: cartState.items,
                                      totalTnd: cartState.total,
                                      tableLabel: profile.tableNumber,
                                    );
                                context.read<CartCubit>().clear();
                                context.go('/tracking');
                              },
                        child: Text(
                          'Confirmer · ${cartState.total.toStringAsFixed(2)} TND',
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

class _SelectionRow extends StatelessWidget {
  const _SelectionRow({
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              selected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_off_rounded,
              color: selected ? AppColors.primary : AppColors.textMuted,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }
}
