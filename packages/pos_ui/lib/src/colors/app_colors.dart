import 'package:flutter/material.dart';

/// Palet warna terpusat (Design Tokens) untuk seluruh aplikasi.
abstract final class AppColors {
  // Brand & Primary Structural Colors (Industrial Slate Navy)
  static const Color navy = Color(0xFF0F172A);
  static const Color navyLight = Color(0xFF1E293B);
  static const Color navyBorder = Color(0xFF334155);

  // Neutral & Surface Colors
  static const Color slateBg = Color(0xFFF8FAFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE2E8F0);
  static const Color divider = Color(0xFFF1F5F9);

  // Typography Colors
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textMuted = Color(0xFF94A3B8);
  static const Color textOnDark = Color(0xFFFFFFFF);
  static const Color textSubtleOnDark = Color(0xFFCBD5E1);

  // Brand Accent (Safety Terracotta Orange)
  static const Color accent = Color(0xFFEA580C);
  static const Color accentLight = Color(0xFFFB923C);
  static const Color accentSoft = Color(0xFFFFF7ED);
  static const Color accentDarkBg = Color(0xFF431407);
  static const Color accentMuted = Color(0xFFFDBA74);

  // Semantic Status Colors
  static const Color success = Color(0xFF15803D);
  static const Color successBright = Color(0xFF4ADE80);
  static const Color successSoft = Color(0xFFF0FDF4);

  static const Color info = Color(0xFF0284C7);
  static const Color infoBright = Color(0xFF38BDF8);
  static const Color infoSoft = Color(0xFFF0F9FF);

  static const Color warning = Color(0xFFD97706);
  static const Color warningSoft = Color(0xFFFFFBEB);

  static const Color danger = Color(0xFFDC2626);
  static const Color dangerSoft = Color(0xFFFEF2F2);
}
