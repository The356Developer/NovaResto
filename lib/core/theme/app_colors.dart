import 'package:flutter/material.dart';

/// NovaResto color palette matching the Figma mockups with high contrast
/// so buttons and text remain clear and easy to read for all ages.
abstract final class AppColors {
  /// Warm cream background (#F8F3EA)
  static const Color background = Color(0xFFF8F3EA);

  /// Pure white card and bottom navigation surface
  static const Color surface = Color(0xFFFFFFFF);

  /// Warm soft tint for secondary pills / active tabs
  static const Color surfaceVariant = Color(0xFFF1E9DC);

  /// Warm terracotta for primary call-to-action buttons (#C65D43)
  static const Color primary = Color(0xFFC65D43);

  /// Dark plum charcoal for headings and secondary dark buttons (#39243A)
  static const Color ink = Color(0xFF39243A);

  /// Soft sage green for completed steps and safe badges (#9BAE91)
  static const Color sage = Color(0xFF9BAE91);

  /// Deeper sage for readable text on light backgrounds
  static const Color sageDark = Color(0xFF47633B);

  /// Accessible muted text (WCAG AA on cream/white)
  static const Color textMuted = Color(0xFF5D5258);

  /// Subtle card divider / border
  static const Color border = Color(0xFFE5DDD0);

  /// High-contrast warning red for active allergen alerts
  static const Color danger = Color(0xFFB3261E);
  static const Color dangerSoft = Color(0xFFFDECEB);

  /// Pure white text for dark/terracotta buttons (never dark-on-dark)
  static const Color onDark = Color(0xFFFFFFFF);
}
