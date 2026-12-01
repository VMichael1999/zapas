import 'package:flutter/material.dart';
import 'package:zapas/core/theme/z_colors.dart';

abstract final class ZRadius {
  static const double largeCard = 26;
  static const double carouselCard = 24;
  static const double productCard = 22;
  static const double orderCard = 20;
  static const double buttonLarge = 19;
  static const double button = 18;
  static const double field = 17;
  static const double sizeChip = 15;
  static const double navBar = 31;
  static const double sheet = 28;
  static const double loginSheet = 34;
  static const double detailBody = 30;
}

abstract final class ZDuration {
  static const Duration press = Duration(milliseconds: 140);
  static const Duration screen = Duration(milliseconds: 240);
  static const Duration sheet = Duration(milliseconds: 340);
  static const Duration carouselFade = Duration(milliseconds: 500);
  static const Duration carouselSlide = Duration(milliseconds: 580);
  static const Duration carouselAutoplay = Duration(milliseconds: 2200);
  static const Duration toast = Duration(milliseconds: 2300);
  static const Duration splash = Duration(milliseconds: 2400);
}

abstract final class ZCurve {
  static const Curve standard = Cubic(0.3, 1.0, 0.35, 1.0);
  static const Curve sheet = Cubic(0.25, 1.0, 0.35, 1.0);
  static const Curve entrance = Cubic(0.22, 1.0, 0.3, 1.0);
}

abstract final class ZDecorations {
  static Border get cardBorder => Border.all(
        color: Colors.white.withValues(alpha: 0.055),
        width: 1,
      );

  static Border get panelBorder => Border.all(
        color: Colors.white.withValues(alpha: 0.06),
        width: 1,
      );

  static Border get navBarBorder => Border.all(
        color: Colors.white.withValues(alpha: 0.09),
        width: 1,
      );

  static BoxDecoration card({double radius = ZRadius.productCard, Color? color}) {
    return BoxDecoration(
      color: color ?? ZColors.card,
      borderRadius: BorderRadius.circular(radius),
      border: cardBorder,
    );
  }
}
