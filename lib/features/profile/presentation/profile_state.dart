import 'package:equatable/equatable.dart';
import 'package:novaresto/features/profile/domain/user_profile.dart';

class ProfileState extends Equatable {
  const ProfileState({required this.profile});

  final UserProfile profile;

  @override
  List<Object?> get props => [profile];
}
