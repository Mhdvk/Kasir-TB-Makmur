import 'package:flutter/material.dart';
import '../colors/app_colors.dart';
import '../spacing/app_spacing.dart';
import '../typography/app_font.dart';

/// Kartu baris riwayat transaksi reusable (dipakai di Beranda & Riwayat Transaksi).
/// Menampilkan nomor invoice dengan font `JetBrains Mono` dan nominal dengan `Inter tabular-nums`.
class PosTransactionTile extends StatelessWidget {
  const PosTransactionTile({
    super.key,
    required this.customerName,
    required this.receiptNo,
    required this.timestampText,
    required this.totalText,
    required this.onTap,
    this.showPrintHint = false,
    this.compact = false,
  });

  final String customerName;
  final String receiptNo;
  final String timestampText;
  final String totalText;
  final VoidCallback onTap;
  final bool showPrintHint;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        borderRadius: AppRadius.brLg,
        onTap: onTap,
        child: Padding(
          padding: compact
              ? const EdgeInsets.symmetric(horizontal: 14, vertical: 12)
              : AppSpacing.cardPadding,
          child: Row(
            children: [
              Container(
                width: compact ? 38 : 44,
                height: compact ? 38 : 44,
                decoration: BoxDecoration(
                  color: compact ? AppColors.slateBg : AppColors.accentSoft,
                  borderRadius: compact
                      ? BorderRadius.circular(10)
                      : AppRadius.brMd,
                  border: compact
                      ? Border.all(color: AppColors.border)
                      : null,
                ),
                child: Icon(
                  compact
                      ? Icons.receipt_outlined
                      : Icons.receipt_long_outlined,
                  size: compact ? 18 : 22,
                  color: compact ? AppColors.navy : AppColors.accent,
                ),
              ),
              AppSpacing.hMd,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      customerName,
                      style: compact ? AppFont.bodySemiBold : AppFont.cardTitle,
                    ),
                    const SizedBox(height: 2),
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(receiptNo, style: AppFont.invoiceCode),
                        Text(
                          ' • $timestampText',
                          style: AppFont.caption.copyWith(
                            fontSize: compact ? 11 : 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    totalText,
                    style: AppFont.priceMedium.copyWith(fontSize: 14),
                  ),
                  if (showPrintHint) ...[
                    AppSpacing.vXxs,
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.print_outlined,
                          size: 13,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          'Nota',
                          style: AppFont.caption.copyWith(fontSize: 11),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
