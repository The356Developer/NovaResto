import 'package:novaresto/features/profile/domain/profile_repository.dart';
import 'package:novaresto/features/profile/domain/user_profile.dart';

class InMemoryProfileRepository implements ProfileRepository {
  UserProfile _profile = const UserProfile(
    name: 'Camille Ben Amor',
    visitsCount: 6,
    tableNumber: 'Table 04',
    restaurantName: 'Carthage Lounge',
    activeAllergens: {'Crustacés'},
    reviews: [
      DishReview(
        dishName: 'Pizza Margherita artisanale',
        rating: 5,
        comment: 'La taille en 3D sur la table correspondait exactement à la vraie pizza !',
        dateLabel: 'Il y a 4 jours',
      ),
      DishReview(
        dishName: 'Tiramisu della Casa',
        rating: 5,
        comment: 'Très léger et délicieux, service rapide à la table 04.',
        dateLabel: 'Il y a 2 semaines',
      ),
    ],
  );

  @override
  UserProfile getProfile() => _profile;

  @override
  UserProfile toggleAllergen(String allergen) {
    final updated = Set<String>.from(_profile.activeAllergens);
    if (updated.contains(allergen)) {
      updated.remove(allergen);
    } else {
      updated.add(allergen);
    }
    _profile = _profile.copyWith(activeAllergens: updated);
    return _profile;
  }

  @override
  UserProfile setTableNumber(String tableNumber) {
    _profile = _profile.copyWith(tableNumber: tableNumber);
    return _profile;
  }

  @override
  UserProfile addReview(DishReview review) {
    _profile = _profile.copyWith(reviews: [review, ..._profile.reviews]);
    return _profile;
  }
}
