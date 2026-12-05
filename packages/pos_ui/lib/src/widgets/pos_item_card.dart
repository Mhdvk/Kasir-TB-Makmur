import 'package:flutter/material.dart';
import '../colors/app_colors.dart';
import '../spacing/app_spacing.dart';
import '../typography/app_font.dart';

/// Kartu barang/material reusable untuk halaman Kasir (POS) maupun Inventaris (Stok).
class PosItemCard extends StatelessWidget {
  const PosItemCard({
    super.key,
    required this.title,
    required this.priceText,
    required this.unit,
    this.subtitle,
    this.subtitleItalic = false,
    this.wholesaleInfo,
    this.inlineStockText,
    this.isOutOfStock = false,
    this.isLowStock = false,
    this.trailing,
    this.onTap,
  });

  final String title;
  final String priceText;
  final String unit;
  final String? subtitle;
  final bool subtitleItalic;
  final String? wholesaleInfo;
  final String? inlineStockText;
  final bool isOutOfStock;
  final bool isLowStock;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Color iconBg = isOutOfStock
        ? AppColors.dangerSoft
        : (isLowStock ? AppColors.warningSoft : AppColors.accentSoft);

    final Color iconColor = isOutOfStock
        ? AppColors.danger
        : (isLowStock ? AppColors.warning : AppColors.accent);

    final Color borderColor = isOutOfStock
        ? AppColors.danger.withValues(alpha: 0.45)
        : (isLowStock ? AppColors.warning : AppColors.border);

    final IconData leadingIcon = isOutOfStock
        ? Icons.block_outlined
        : (isLowStock ? Icons.warning_amber_rounded : Icons.category_outlined);

    return Card(
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.brLg,
        side: BorderSide(
          color: borderColor,
          width: (isLowStock || isOutOfStock) ? 1.4 : 1.0,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.brLg,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Ikon Status Material
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(leadingIcon, color: iconColor, size: 22),
              ),
              AppSpacing.hMd,

              // Informasi Utama Material (Inter + Tabular Figures)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppFont.cardTitle),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        Text(priceText, style: AppFont.priceMedium),
                        Text(' / $unit', style: AppFont.caption),
                      ],
                    ),
                    if (wholesaleInfo != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        wholesaleInfo!,
                        style: AppFont.captionBold.copyWith(
                          fontSize: 11,
                          color: AppColors.accent,
                          fontFeatures: AppFont.tabularNums,
                        ),
                      ),
                    ],
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        style: AppFont.caption.copyWith(
                          fontStyle: subtitleItalic
                              ? FontStyle.italic
                              : FontStyle.normal,
                          fontFeatures: AppFont.tabularNums,
                        ),
                      ),
                    ],
                    if (inlineStockText != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        inlineStockText!,
                        style: AppFont.caption.copyWith(
                          fontSize: 11.5,
                          fontWeight: (isLowStock || isOutOfStock)
                              ? FontWeight.w600
                              : FontWeight.w400,
                          color: isOutOfStock
                              ? AppColors.danger
                              : (isLowStock
                                  ? AppColors.warning
                                  : AppColors.textSecondary),
                          fontFeatures: AppFont.tabularNums,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              if (trailing != null) ...[
                AppSpacing.hSm,
                trailing!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Chip indikator kuantitas di keranjang pada kartu produk POS.
class PosCartQtyChip extends StatelessWidget {
  const PosCartQtyChip({
    super.key,
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.brSm,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.accentSoft,
          borderRadius: AppRadius.brSm,
          border: Border.all(color: AppColors.accent),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.shopping_cart_outlined,
              size: 15,
              color: AppColors.accent,
            ),
            AppSpacing.hXxs,
            Text(
              label,
              style: AppFont.quantityBadge.copyWith(color: AppColors.accent),
            ),
          ],
        ),
      ),
    );
  }
}

/// Tombol bulat/kotak tambah item cepat pada kartu produk POS.
class PosAddIconButton extends StatelessWidget {
  const PosAddIconButton({
    super.key,
    required this.onPressed,
    this.disabled = false,
  });

  final VoidCallback? onPressed;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    return IconButton.filledTonal(
      onPressed: disabled ? null : onPressed,
      icon: const Icon(Icons.add, size: 20),
      style: IconButton.styleFrom(
        backgroundColor: disabled ? AppColors.divider : AppColors.accentSoft,
        foregroundColor: disabled ? AppColors.textMuted : AppColors.accent,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.brSm),
      ),
    );
  }
}
