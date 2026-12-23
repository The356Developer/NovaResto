import 'package:novaresto/features/profile/domain/user_profile.dart';

abstract interface class ProfileRepository {
  UserProfile getProfile();
  UserProfile toggleAllergen(String allergen);
  UserProfile setTableNumber(String tableNumber);
  UserProfile addReview(DishReview review);
}
