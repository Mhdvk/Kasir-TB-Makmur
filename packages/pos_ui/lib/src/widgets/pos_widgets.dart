import 'package:flutter/material.dart';
import '../colors/app_colors.dart';
import '../icons/app_svg_icons.dart';
import '../spacing/app_spacing.dart';
import '../typography/app_font.dart';

/// Judul AppBar 1 atau 2 baris reusable dengan tipografi Inter standar.
class PosAppBarTitle extends StatelessWidget {
  const PosAppBarTitle({
    super.key,
    required this.title,
    this.subtitle,
  });

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    if (subtitle == null) {
      return Text(title, style: AppFont.appBarTitle);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppFont.appBarTitle),
        Text(subtitle!, style: AppFont.appBarSubtitle),
      ],
    );
  }
}

/// Drag handle standar untuk bagian atas semua Modal Bottom Sheet.
class PosSheetHandle extends StatelessWidget {
  const PosSheetHandle({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: AppColors.border,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}

/// Tombol aksi utama (Primary CTA) reusable dengan dukungan state loading otomatis.
class PosPrimaryButton extends StatelessWidget {
  const PosPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.loadingLabel = 'Memproses...',
    this.height = 50.0,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;
  final String loadingLabel;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: FilledButton.icon(
        onPressed: isLoading ? null : onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.accent,
          foregroundColor: AppColors.textOnDark,
          shape: RoundedRectangleBorder(borderRadius: AppRadius.brMd),
        ),
        icon: isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  color: AppColors.textOnDark,
                  strokeWidth: 2,
                ),
              )
            : (icon != null ? Icon(icon, size: 20) : const SizedBox.shrink()),
        label: Text(
          isLoading ? loadingLabel : label,
          style: AppFont.bodySemiBold.copyWith(
            fontSize: 15.5,
            color: AppColors.textOnDark,
          ),
        ),
      ),
    );
  }
}

/// Kartu metrik ringkas pada header dashboard (mendukung mode normal & alert).
class PosMetricCard extends StatelessWidget {
  const PosMetricCard({
    super.key,
    required this.label,
    required this.value,
    required this.subLabel,
    this.subLabelColor = AppColors.infoBright,
    this.isAlert = false,
    this.onTap,
  });

  final String label;
  final String value;
  final String subLabel;
  final Color subLabelColor;
  final bool isAlert;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: AppSpacing.cardPadding,
        decoration: BoxDecoration(
          color: isAlert ? AppColors.accentDarkBg : AppColors.navyLight,
          borderRadius: AppRadius.brXl,
          border: Border.all(
            color: isAlert ? AppColors.accent : AppColors.navyBorder,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: AppFont.microLabel),
            AppSpacing.vXs,
            Text(
              value,
              style: AppFont.metricHero.copyWith(
                color: isAlert ? AppColors.accentLight : AppColors.textOnDark,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              subLabel,
              style: AppFont.caption.copyWith(
                color: isAlert ? AppColors.accentMuted : subLabelColor,
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Baris ringkasan nominal (Label di kiri, Angka Tabular di kanan) untuk Keranjang, Pembayaran, & Struk.
class PosSummaryRow extends StatelessWidget {
  const PosSummaryRow({
    super.key,
    required this.label,
    required this.value,
    this.isTotal = false,
    this.valueColor,
  });

  final String label;
  final String value;
  final bool isTotal;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: isTotal ? AppFont.sectionTitle : AppFont.body,
          ),
        ),
        Text(
          value,
          style: isTotal
              ? AppFont.priceLarge.copyWith(
                  color: valueColor ?? AppColors.accent,
                )
              : AppFont.priceSmall.copyWith(
                  color: valueColor ?? AppColors.textPrimary,
                ),
        ),
      ],
    );
  }
}

/// Tombol Quick Access kecil reusable berbasis ikon SVG + Tooltip + Badge notifikasi.
class PosQuickActionButton extends StatelessWidget {
  const PosQuickActionButton({
    super.key,
    required this.svgString,
    required this.tooltip,
    required this.onTap,
    this.badgeCount = 0,
    this.size = 62.0,
  });

  final String svgString;
  final String tooltip;
  final VoidCallback onTap;
  final int badgeCount;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Material(
            color: AppColors.surface,
            borderRadius: AppRadius.brXl,
            child: InkWell(
              onTap: onTap,
              borderRadius: AppRadius.brXl,
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  borderRadius: AppRadius.brXl,
                  border: Border.all(color: AppColors.border, width: 1.2),
                ),
                child: Center(
                  child: PosSvgIcon(
                    svgString,
                    size: 28,
                    primaryColor: AppColors.navy,
                  ),
                ),
              ),
            ),
          ),
          if (badgeCount > 0)
            Positioned(
              top: -4,
              right: -4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.danger,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.surface, width: 1.5),
                ),
                child: Text(
                  badgeCount > 99 ? '99+' : '$badgeCount',
                  style: const TextStyle(
                    fontFamily: AppFont.fontFamily,
                    color: AppColors.textOnDark,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    fontFeatures: AppFont.tabularNums,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Header bagian halaman (Section Header) dengan tombol aksi opsional di kanan.
class PosSectionHeader extends StatelessWidget {
  const PosSectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onActionTap,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppFont.sectionTitle),
        if (actionLabel != null && onActionTap != null)
          TextButton(
            onPressed: onActionTap,
            child: Text(
              actionLabel!,
              style: AppFont.captionBold.copyWith(
                color: AppColors.accent,
                fontSize: 13,
              ),
            ),
          ),
      ],
    );
  }
}

/// Badge status kecil reusable (misal untuk stok aman, stok menipis, atau grosir).
class PosStatusBadge extends StatelessWidget {
  const PosStatusBadge({
    super.key,
    required this.label,
    required this.foregroundColor,
    required this.backgroundColor,
    this.icon,
  });

  final String label;
  final Color foregroundColor;
  final Color backgroundColor;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: AppRadius.brXs,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: foregroundColor),
            AppSpacing.hXxs,
          ],
          Text(
            label,
            style: AppFont.quantityBadge.copyWith(
              color: foregroundColor,
            ),
          ),
        ],
      ),
    );
  }
}

/// Komponen Empty State reusable ketika daftar kosong.
class PosEmptyState extends StatelessWidget {
  const PosEmptyState({
    super.key,
    required this.icon,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: AppSpacing.pagePadding,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 56, color: AppColors.textMuted),
            AppSpacing.vMd,
            Text(
              message,
              style: AppFont.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            if (actionLabel != null && onAction != null) ...[
              AppSpacing.vMd,
              FilledButton(
                onPressed: onAction,
                child: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
