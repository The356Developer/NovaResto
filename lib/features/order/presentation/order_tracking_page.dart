import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:novaresto/core/theme/app_colors.dart';
import 'package:novaresto/core/widgets/nova_header.dart';
import 'package:novaresto/features/order/domain/order_entity.dart';
import 'package:novaresto/features/order/presentation/order_cubit.dart';
import 'package:novaresto/features/order/presentation/order_state.dart';

/// Screen 07 — Suivi de commande (flat timeline sheet, tight radii).
class OrderTrackingPage extends StatelessWidget {
  const OrderTrackingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const NovaHeader(),
            Expanded(
              child: BlocBuilder<OrderCubit, OrderState>(
                builder: (context, state) {
                  final order = state.activeOrder;
                  if (order == null) {
                    return Padding(
                      padding: const EdgeInsets.all(24),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Aucune commande en cours',
                              style: textTheme.headlineSmall,
                            ),
                            const SizedBox(height: 16),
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
                      Text(
                        order.status.headline,
                        style: textTheme.displaySmall,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Commande ${order.id} · ${order.tableLabel}',
                        style: textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 18),

                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            for (int i = 0;
                                i < OrderStatus.values.length;
                                i++) ...[
                              _StatusStepRow(
                                step: OrderStatus.values[i],
                                isCompleted: i < order.status.index,
                                isCurrent: i == order.status.index,
                              ),
                              if (i < OrderStatus.values.length - 1)
                                const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 10),
                                  child: Divider(
                                    height: 1,
                                    color: AppColors.border,
                                  ),
                                ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Détails',
                              style: textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            ...order.items.map(
                              (item) => Padding(
                                padding: const EdgeInsets.only(bottom: 6),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        '${item.quantity} × ${item.dish.name}',
                                        style: const TextStyle(
                                          fontSize: 14,
                                          color: AppColors.ink,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      '${item.lineTotal.toStringAsFixed(2)} TND',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.ink,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const Divider(height: 18, color: AppColors.border),
                            Row(
                              children: [
                                const Expanded(
                                  child: Text(
                                    'Total',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.ink,
                                    ),
                                  ),
                                ),
                                Text(
                                  '${order.totalTnd.toStringAsFixed(2)} TND',
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),

                      if (order.status.next != null) ...[
                        ElevatedButton(
                          onPressed: () =>
                              context.read<OrderCubit>().advanceOrderStatus(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.ink,
                            foregroundColor: AppColors.onDark,
                          ),
                          child: const Text('Étape suivante'),
                        ),
                        const SizedBox(height: 10),
                      ],
                      OutlinedButton(
                        onPressed: () => context.go('/menu'),
                        child: const Text('Retour au menu'),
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

class _StatusStepRow extends StatelessWidget {
  const _StatusStepRow({
    required this.step,
    required this.isCompleted,
    required this.isCurrent,
  });

  final OrderStatus step;
  final bool isCompleted;
  final bool isCurrent;

  @override
  Widget build(BuildContext context) {
    final Color indicatorColor;
    if (isCompleted) {
      indicatorColor = AppColors.sageDark;
    } else if (isCurrent) {
      indicatorColor = AppColors.primary;
    } else {
      indicatorColor = AppColors.border;
    }

    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: indicatorColor,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            step.label,
            style: TextStyle(
              fontSize: 15,
              fontWeight:
                  (isCurrent || isCompleted) ? FontWeight.w700 : FontWeight.w500,
              color: (isCurrent || isCompleted)
                  ? AppColors.ink
                  : AppColors.textMuted,
            ),
          ),
        ),
        if (isCurrent)
          const Text(
            'En cours',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          )
        else if (isCompleted)
          const Text(
            'Fait',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.sageDark,
            ),
          ),
      ],
    );
  }
}
