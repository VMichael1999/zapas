import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:zapas/core/theme/z_colors.dart';

abstract final class ZTheme {
  static ThemeData get dark {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: ZColors.bg,
      canvasColor: ZColors.bg,
      colorScheme: const ColorScheme.dark(
        primary: ZColors.acc,
        secondary: ZColors.acc2,
        surface: ZColors.card,
        onPrimary: Colors.white,
        onSurface: ZColors.ink,
        outline: ZColors.line,
      ),
      textTheme: GoogleFonts.interTextTheme(base.textTheme).apply(
        bodyColor: ZColors.ink,
        displayColor: ZColors.ink,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
    );
  }
}
