import 'package:equatable/equatable.dart';
import 'package:novaresto/features/cart/domain/cart_item.dart';

enum DeliveryMode {
  surPlace('Sur place', 'Table 04 · Carthage Lounge'),
  aEmporter('À emporter', 'Retrait au comptoir du restaurant'),
  livraison('Livraison', 'Adresse de livraison à renseigner');

  const DeliveryMode(this.title, this.subtitle);
  final String title;
  final String subtitle;
}

enum PaymentMethod {
  cardOrWallet('Carte / Apple Pay / Google Pay', 'Paiement sécurisé avant confirmation'),
  cashOnSite('Espèces sur place', 'Paiement à la fin du repas');

  const PaymentMethod(this.title, this.subtitle);
  final String title;
  final String subtitle;
}

enum OrderStatus {
  recue('Reçue', 'Commande reçue.'),
  enCuisine('En cuisine', 'C’est en cuisine.'),
  prete('Prête', 'Votre commande est prête !'),
  servie('Servie', 'Bon appétit !');

  const OrderStatus(this.label, this.headline);
  final String label;
  final String headline;

  OrderStatus? get next {
    final nextIndex = index + 1;
    if (nextIndex >= OrderStatus.values.length) return null;
    return OrderStatus.values[nextIndex];
  }
}

/// Pure Dart entity representing a confirmed customer order.
class OrderEntity extends Equatable {
  const OrderEntity({
    required this.id,
    required this.tableLabel,
    required this.items,
    required this.totalTnd,
    required this.deliveryMode,
    required this.paymentMethod,
    required this.status,
  });

  final String id;
  final String tableLabel;
  final List<CartItem> items;
  final double totalTnd;
  final DeliveryMode deliveryMode;
  final PaymentMethod paymentMethod;
  final OrderStatus status;

  OrderEntity copyWith({OrderStatus? status}) => OrderEntity(
        id: id,
        tableLabel: tableLabel,
        items: items,
        totalTnd: totalTnd,
        deliveryMode: deliveryMode,
        paymentMethod: paymentMethod,
        status: status ?? this.status,
      );

  @override
  List<Object?> get props => [
        id,
        tableLabel,
        items,
        totalTnd,
        deliveryMode,
        paymentMethod,
        status,
      ];
}
