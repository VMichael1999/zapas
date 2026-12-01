import 'package:flutter/material.dart';

abstract final class ZColors {
  static const bg = Color(0xFF0A0A0C); // fondo de la app
  static const splashBg = Color(0xFF070709); // fondo de splash / onboarding
  static const card = Color(0xFF16151A); // tarjetas y paneles
  static const card2 = Color(0xFF1E1D24); // superficie elevada
  static const soft = Color(0xFF1C1B21); // campos, chips, botones secundarios
  static const line = Color(0xFF26252C); // separadores
  static const ink = Color(0xFFF7F5F6); // texto principal
  static const ink2 = Color(0xFF8C8992); // texto secundario
  static const ink3 = Color(0xFF58565F); // texto apagado, iconos inactivos
  static const acc = Color(0xFFFF3B46); // carmín: precios, activos, CTA
  static const acc2 = Color(0xFFFF6B73); // carmín claro: iconos sobre fondo suave
  static const accSoft = Color(0xFF2A1115); // fondo de chips de acento
  static const ok = Color(0xFF2FD98A); // confirmaciones
  static const star = Color(0xFFF5A524); // estrellas de calificación
  static const toastBg = Color(0xFF23222A); // fondo del toast
  static const dotInactive = Color(0xFF2B2A33); // punto inactivo onboarding

  // Hoja clara de ingreso (única superficie clara de la app)
  static const loginSheet = Color(0xFFF2F1F3);
  static const loginSegmentBg = Color(0xFFE2E1E4);
  static const loginInputBg = Color(0xFFE6E5E8);
  static const loginInk = Color(0xFF121114);
  static const loginInk2 = Color(0xFF6B6971);
  static const loginSegInactive = Color(0xFF5A585F);
  static const loginIcon = Color(0xFF8A888F);
  static const loginPlaceholder = Color(0xFF9A989F);

  // Degradados hero y tarjeta
  static const heroStart = Color(0xFF241016);
  static const heroMid = Color(0xFF3A121A);
  static const heroEnd = Color(0xFF1A0C10);

  static const cardPreviewStart = Color(0xFF2A1016);
  static const cardPreviewMid = Color(0xFF43141E);
  static const cardPreviewEnd = Color(0xFF1C0D11);

  static const trackingCardStart = Color(0xFF1A1A20);
  static const trackingCardEnd = Color(0xFF24242C);
}
