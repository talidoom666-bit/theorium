import 'package:material_ui/material_ui.dart';

class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.surface,
    required this.surfaceMuted,
    required this.textPrimary,
    required this.textSecondary,
    required this.divider,
    required this.accent,
    required this.success,
    required this.failure,
    required this.uncertain,
    required this.neutral,
    required this.overdue,
  });

  final Color background;
  final Color surface;
  final Color surfaceMuted;
  final Color textPrimary;
  final Color textSecondary;
  final Color divider;
  final Color accent;
  final Color success;
  final Color failure;
  final Color uncertain;
  final Color neutral;
  final Color overdue;

  static const AppPalette light = AppPalette(
    background: Color(0xFFF5F7FA),
    surface: Color(0xFFFFFFFF),
    surfaceMuted: Color(0xFFEDF1F5),
    textPrimary: Color(0xFF1C2430),
    textSecondary: Color(0xFF5B6775),
    divider: Color(0xFFDFE4EA),
    accent: Color(0xFF2F6BA8),
    success: Color(0xFF2C7A5B),
    failure: Color(0xFFB0453D),
    uncertain: Color(0xFF9A7228),
    neutral: Color(0xFF5B6775),
    overdue: Color(0xFF8E3B34),
  );

  static const AppPalette dark = AppPalette(
    background: Color(0xFF12161B),
    surface: Color(0xFF1B2027),
    surfaceMuted: Color(0xFF232A32),
    textPrimary: Color(0xFFE6EAEE),
    textSecondary: Color(0xFF9AA5B1),
    divider: Color(0xFF2C333B),
    accent: Color(0xFF7BA9DB),
    success: Color(0xFF63BE96),
    failure: Color(0xFFE08B82),
    uncertain: Color(0xFFD9B36B),
    neutral: Color(0xFF9AA5B1),
    overdue: Color(0xFFE08B82),
  );

  @override
  AppPalette copyWith({
    Color? background,
    Color? surface,
    Color? surfaceMuted,
    Color? textPrimary,
    Color? textSecondary,
    Color? divider,
    Color? accent,
    Color? success,
    Color? failure,
    Color? uncertain,
    Color? neutral,
    Color? overdue,
  }) {
    return AppPalette(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceMuted: surfaceMuted ?? this.surfaceMuted,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      divider: divider ?? this.divider,
      accent: accent ?? this.accent,
      success: success ?? this.success,
      failure: failure ?? this.failure,
      uncertain: uncertain ?? this.uncertain,
      neutral: neutral ?? this.neutral,
      overdue: overdue ?? this.overdue,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) {
      return this;
    }
    return AppPalette(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceMuted: Color.lerp(surfaceMuted, other.surfaceMuted, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      success: Color.lerp(success, other.success, t)!,
      failure: Color.lerp(failure, other.failure, t)!,
      uncertain: Color.lerp(uncertain, other.uncertain, t)!,
      neutral: Color.lerp(neutral, other.neutral, t)!,
      overdue: Color.lerp(overdue, other.overdue, t)!,
    );
  }
}

abstract final class AppColors {
  static AppPalette of(BuildContext context) {
    return Theme.of(context).extension<AppPalette>() ?? AppPalette.light;
  }
}
