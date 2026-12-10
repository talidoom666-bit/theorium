import 'package:material_ui/material_ui.dart';

abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
}

abstract final class AppRadius {
  static const double field = 8;
  static const double card = 12;
  static const double sheet = 16;

  static const BorderRadius fieldBorder = BorderRadius.all(
    Radius.circular(field),
  );
  static const BorderRadius cardBorder = BorderRadius.all(
    Radius.circular(card),
  );
  static const BorderRadius sheetBorder = BorderRadius.all(
    Radius.circular(sheet),
  );
}

abstract final class AppSizes {
  static const double minTapTarget = 48;
  static const double navigationIcon = 22;
  static const double createButton = 44;
  static const double bannerHeight = 56;
  static const double borderWidth = 1;
}
