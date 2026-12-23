import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:novaresto/core/theme/app_colors.dart';
import 'package:novaresto/core/widgets/nova_header.dart';
import 'package:novaresto/features/profile/domain/user_profile.dart';
import 'package:novaresto/features/profile/presentation/profile_cubit.dart';
import 'package:novaresto/features/profile/presentation/profile_state.dart';

/// Screen 08 — Profil (flat sheet, tight radii, short buttons).
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const NovaHeader(),
            Expanded(
              child: BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, state) {
                  final profile = state.profile;
                  return ListView(
                    padding: const EdgeInsets.fromLTRB(16, 18, 16, 28),
                    children: [
                      Text('Profil', style: textTheme.displaySmall),
                      const SizedBox(height: 4),
                      Text(
                        '${profile.name} · ${profile.visitsCount} visites',
                        style: textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 18),

                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
                              child: Text(
                                'Allergies',
                                style: textTheme.titleMedium,
                              ),
                            ),
                            for (int i = 0;
                                i < UserProfile.allKnownAllergens.length;
                                i++) ...[
                              _AllergenSwitchRow(
                                allergen: UserProfile.allKnownAllergens[i],
                                value: profile.activeAllergens.contains(
                                  UserProfile.allKnownAllergens[i],
                                ),
                                onChanged: (_) => context
                                    .read<ProfileCubit>()
                                    .toggleAllergen(
                                      UserProfile.allKnownAllergens[i],
                                    ),
                              ),
                              if (i < UserProfile.allKnownAllergens.length - 1)
                                const Divider(
                                  height: 1,
                                  color: AppColors.border,
                                ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      InkWell(
                        onTap: () => _showReviewsSheet(context, profile),
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Mes avis (${profile.reviews.length})',
                                  style: textTheme.titleMedium,
                                ),
                              ),
                              const Icon(
                                Icons.chevron_right_rounded,
                                color: AppColors.ink,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),

                      ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              backgroundColor: AppColors.ink,
                              content: Text('Préférences enregistrées.'),
                            ),
                          );
                        },
                        child: const Text('Enregistrer'),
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

  void _showReviewsSheet(BuildContext context, UserProfile profile) {
    final commentController = TextEditingController();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            20,
            20,
            MediaQuery.of(sheetContext).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Mes avis', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 12),
              ...profile.reviews.map(
                (review) => Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              review.dishName,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: AppColors.ink,
                              ),
                            ),
                          ),
                          Text(
                            '${review.rating}/5',
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        review.comment,
                        style: const TextStyle(color: AppColors.textMuted),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: commentController,
                decoration: const InputDecoration(
                  hintText: 'Écrire un avis...',
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  final text = commentController.text.trim();
                  if (text.isNotEmpty) {
                    context.read<ProfileCubit>().addReview(
                          dishName: 'Pizza Margherita artisanale',
                          rating: 5,
                          comment: text,
                        );
                    Navigator.of(sheetContext).pop();
                  }
                },
                child: const Text('Publier'),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _AllergenSwitchRow extends StatelessWidget {
  const _AllergenSwitchRow({
    required this.allergen,
    required this.value,
    required this.onChanged,
  });

  final String allergen;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              allergen,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.ink,
              ),
            ),
          ),
          Switch(
            value: value,
            activeThumbColor: AppColors.onDark,
            activeTrackColor: AppColors.primary,
            inactiveThumbColor: AppColors.surface,
            inactiveTrackColor: AppColors.border,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
