import 'package:equatable/equatable.dart';

class DishReview extends Equatable {
  const DishReview({
    required this.dishName,
    required this.rating,
    required this.comment,
    required this.dateLabel,
  });

  final String dishName;
  final int rating;
  final String comment;
  final String dateLabel;

  @override
  List<Object?> get props => [dishName, rating, comment, dateLabel];
}

/// Pure Dart entity for the customer's profile, active table (from QR), and allergies.
class UserProfile extends Equatable {
  const UserProfile({
    required this.name,
    required this.visitsCount,
    required this.tableNumber,
    required this.restaurantName,
    required this.activeAllergens,
    required this.reviews,
  });

  static const List<String> allKnownAllergens = [
    'Crustacés',
    'Noix',
    'Gluten',
    'Lait',
  ];

  final String name;
  final int visitsCount;
  final String tableNumber;
  final String restaurantName;
  final Set<String> activeAllergens;
  final List<DishReview> reviews;

  String get tableSubtitle => '$tableNumber · $restaurantName';

  UserProfile copyWith({
    String? tableNumber,
    Set<String>? activeAllergens,
    List<DishReview>? reviews,
  }) =>
      UserProfile(
        name: name,
        visitsCount: visitsCount,
        tableNumber: tableNumber ?? this.tableNumber,
        restaurantName: restaurantName,
        activeAllergens: activeAllergens ?? this.activeAllergens,
        reviews: reviews ?? this.reviews,
      );

  @override
  List<Object?> get props => [
        name,
        visitsCount,
        tableNumber,
        restaurantName,
        activeAllergens,
        reviews,
      ];
}
