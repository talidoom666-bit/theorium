import 'package:material_ui/material_ui.dart';

abstract final class AppTypography {
  static const TextStyle display = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    height: 1.2,
  );

  static const TextStyle screenTitle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    height: 1.25,
  );

  static const TextStyle blockTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );

  static const TextStyle body = TextStyle(fontSize: 16, height: 1.35);

  static const TextStyle bodySmall = TextStyle(fontSize: 14, height: 1.35);

  static const TextStyle caption = TextStyle(fontSize: 12, height: 1.3);

  static const TextStyle label = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );

  static const TextStyle metric = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 1.2,
    fontFeatures: <FontFeature>[FontFeature.tabularFigures()],
  );

  static const TextStyle numeric = TextStyle(
    fontSize: 16,
    height: 1.3,
    fontFeatures: <FontFeature>[FontFeature.tabularFigures()],
  );

  static TextTheme textTheme(Color color) {
    return TextTheme(
      displaySmall: display.copyWith(color: color),
      titleLarge: screenTitle.copyWith(color: color),
      titleMedium: blockTitle.copyWith(color: color),
      bodyLarge: body.copyWith(color: color),
      bodyMedium: bodySmall.copyWith(color: color),
      bodySmall: caption.copyWith(color: color),
      labelLarge: label.copyWith(color: color),
    );
  }
}
