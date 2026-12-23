import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:novaresto/features/profile/domain/profile_repository.dart';
import 'package:novaresto/features/profile/domain/user_profile.dart';
import 'package:novaresto/features/profile/presentation/profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._repository)
      : super(ProfileState(profile: _repository.getProfile()));

  final ProfileRepository _repository;

  void toggleAllergen(String allergen) {
    final updated = _repository.toggleAllergen(allergen);
    emit(ProfileState(profile: updated));
  }

  void setTableNumber(String tableNumber) {
    final updated = _repository.setTableNumber(tableNumber);
    emit(ProfileState(profile: updated));
  }

  void addReview({
    required String dishName,
    required int rating,
    required String comment,
  }) {
    final updated = _repository.addReview(
      DishReview(
        dishName: dishName,
        rating: rating,
        comment: comment,
        dateLabel: 'À l’instant',
      ),
    );
    emit(ProfileState(profile: updated));
  }
}
