import 'package:flutter/material.dart';
import '../colors/app_colors.dart';

/// Konfigurasi font terpusat (Inter + JetBrains Mono) yang dibundel 100% offline.
/// - **Inter**: Font utama UI dengan dukungan penuh angka sejajar (`tabular-nums`)
///   untuk tabel harga Rupiah, stok desimal, dan margin keuntungan.
/// - **JetBrains Mono**: Khusus untuk nomor nota/invoice (misal `TBM-20261205-0001`) atau kode SKU.
abstract final class AppFont {
  /// Font utama seluruh aplikasi (Inter bundled dari package pos_ui)
  static const String fontFamily = 'packages/pos_ui/Inter';

  /// Font khusus kode invoice / nomor nota / SKU
  static const String monoFamily = 'packages/pos_ui/JetBrainsMono';

  /// Setara dengan class `tabular-nums` di Tailwind agar digit Rupiah & stok lurus sejajar
  static const List<FontFeature> tabularNums = [FontFeature.tabularFigures()];

  // ===========================================================================
  // BRANDING & HEADINGS (Inter 600 - 800)
  // ===========================================================================

  static const TextStyle brandHero = TextStyle(
    fontFamily: fontFamily,
    fontSize: 28,
    fontWeight: FontWeight.w800,
    letterSpacing: 2.0,
    color: AppColors.textOnDark,
  );

  static const TextStyle brandTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.6,
    color: AppColors.textOnDark,
  );

  static const TextStyle appBarTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
    color: AppColors.textOnDark,
  );

  static const TextStyle appBarSubtitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textSubtleOnDark,
  );

  static const TextStyle h1 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 22,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    color: AppColors.textPrimary,
  );

  static const TextStyle h2 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 17,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
    color: AppColors.textPrimary,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 15,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.1,
    color: AppColors.textPrimary,
  );

  // ===========================================================================
  // BODY & LABELS (Inter 400, 500, 600)
  // ===========================================================================

  static const TextStyle cardTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle body = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodySemiBold = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );

  static const TextStyle captionBold = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );

  static const TextStyle microLabel = TextStyle(
    fontFamily: fontFamily,
    fontSize: 10,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.8,
    color: AppColors.textMuted,
  );

  // ===========================================================================
  // TABULAR NUMBERS: HARGA RUPIAH, STOK & KUANTITAS (Inter + tabularNums)
  // ===========================================================================

  static const TextStyle metricHero = TextStyle(
    fontFamily: fontFamily,
    fontSize: 19,
    fontWeight: FontWeight.w700,
    fontFeatures: tabularNums,
    color: AppColors.textOnDark,
  );

  static const TextStyle priceLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    fontFeatures: tabularNums,
    color: AppColors.textPrimary,
  );

  static const TextStyle priceMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 15,
    fontWeight: FontWeight.w600,
    fontFeatures: tabularNums,
    color: AppColors.success,
  );

  static const TextStyle priceSmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    fontFeatures: tabularNums,
    color: AppColors.textPrimary,
  );

  static const TextStyle quantityBadge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    fontFeatures: tabularNums,
    color: AppColors.textPrimary,
  );

  // ===========================================================================
  // INVOICE & SKU CODES (JetBrains Mono)
  // ===========================================================================

  /// Khusus untuk nomor nota (contoh: TBM-20261205-0001) di daftar riwayat
  static const TextStyle invoiceCode = TextStyle(
    fontFamily: monoFamily,
    fontSize: 11.5,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );

  /// Khusus untuk header nomor nota di dialog struk
  static const TextStyle invoiceCodeBold = TextStyle(
    fontFamily: monoFamily,
    fontSize: 12.5,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  /// TextTheme Material 3 terintegrasi dengan Inter
  static TextTheme get textTheme => const TextTheme(
        displaySmall: brandHero,
        headlineSmall: h1,
        titleLarge: appBarTitle,
        titleMedium: sectionTitle,
        titleSmall: bodySemiBold,
        bodyLarge: body,
        bodyMedium: body,
        bodySmall: caption,
        labelLarge: bodySemiBold,
        labelMedium: captionBold,
        labelSmall: microLabel,
      );
}

/// Alias kompatibilitas ke [AppFont]
typedef AppTypography = AppFont;
