import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:zapas/core/theme/z_colors.dart';

abstract final class ZTypography {
  static TextStyle inter({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w400,
    double letterSpacing = 0,
    double? height,
    Color color = ZColors.ink,
    TextDecoration? decoration,
    Color? decorationColor,
  }) {
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      height: height,
      color: color,
      decoration: decoration,
      decorationColor: decorationColor,
    );
  }

  static TextStyle get screenTitle => inter(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.02 * 17,
      );

  static TextStyle get sectionTitle => inter(
        fontSize: 21,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.03 * 21,
      );

  static TextStyle get detailName => inter(
        fontSize: 27,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.04 * 27,
      );

  static TextStyle get priceLarge => inter(
        fontSize: 30,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.04 * 30,
        color: ZColors.acc,
      );

  static TextStyle get priceCard => inter(
        fontSize: 16,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.03 * 16,
        color: ZColors.acc,
      );

  static TextStyle get priceCarousel => inter(
        fontSize: 18,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.03 * 18,
        color: ZColors.acc,
      );

  static TextStyle get body => inter(
        fontSize: 13.5,
        fontWeight: FontWeight.w400,
        color: ZColors.ink2,
        height: 1.62,
      );

  static TextStyle get label => inter(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.02 * 11,
        color: ZColors.ink2,
      );

  static TextStyle get groupHeader => inter(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.1 * 11,
        color: ZColors.ink3,
      );
}
