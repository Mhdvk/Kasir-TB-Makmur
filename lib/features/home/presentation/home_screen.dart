import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:pos_ui/pos_ui.dart';
import '../../../core/database/app_database.dart';
import '../../../core/utils/currency.dart';
import '../../history/presentation/sales_history_screen.dart';
import '../../inventory/presentation/inventory_providers.dart';
import '../../inventory/presentation/product_form_screen.dart';
import '../../pos/presentation/receipt_dialog.dart';
import '../../settings/presentation/delivery_settings_screen.dart';
import 'home_providers.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({
    super.key,
    required this.onNavigateTab,
  });

  final ValueChanged<int> onNavigateTab;

  Future<void> _openReceipt(
    BuildContext context,
    WidgetRef ref,
    Sale sale,
  ) async {
    final items =
        await ref.read(checkoutRepositoryProvider).getSaleItems(sale.id);
    if (!context.mounted) return;
    await showDialog(
      context: context,
      builder: (_) => ReceiptDialog(sale: sale, items: items),
    );
  }

  void _showLowStockSheet(BuildContext context, List<Product> lowStockItems) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xxl)),
      ),
      builder: (ctx) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.5,
          maxChildSize: 0.85,
          builder: (_, scrollController) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const PosSheetHandle(),
                  AppSpacing.vLg,
                  PosSectionHeader(
                    title: 'Peringatan Stok Menipis',
                    actionLabel: 'Kelola Stok',
                    onActionTap: () {
                      Navigator.pop(ctx);
                      onNavigateTab(2);
                    },
                  ),
                  const Divider(),
                  if (lowStockItems.isEmpty)
                    const Expanded(
                      child: PosEmptyState(
                        icon: Icons.check_circle_outline,
                        message: 'Semua stok gudang aman!',
                      ),
                    )
                  else
                    Expanded(
                      child: ListView.separated(
                        controller: scrollController,
                        itemCount: lowStockItems.length,
                        separatorBuilder: (_, __) => const Divider(height: 1),
                        itemBuilder: (_, idx) {
                          final p = lowStockItems[idx];
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(p.name, style: AppFont.bodySemiBold),
                            subtitle: Text(
                              'Batas aman: ${formatNum(p.minStock)} ${p.unit}',
                              style: AppFont.caption,
                            ),
                            trailing: PosStatusBadge(
                              label: '${formatNum(p.stockQty)} ${p.unit}',
                              foregroundColor: AppColors.danger,
                              backgroundColor: AppColors.dangerSoft,
                            ),
                            onTap: () {
                              Navigator.pop(ctx);
                              ProductFormScreen.navigate(context, product: p);
                            },
                          );
                        },
                      ),
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todaySales = ref.watch(todaySalesProvider).valueOrNull ?? [];
    final recentSales = ref.watch(recentSalesProvider).valueOrNull ?? [];
    final lowStockItems = ref.watch(lowStockProductsProvider).valueOrNull ?? [];

    final todayRevenue = todaySales.fold<int>(0, (sum, s) => sum + s.total);
    final dateStr = DateFormat('EEE, dd MMM yyyy').format(DateTime.now());
    final timeFormat = DateFormat('HH:mm');

    return Scaffold(
      backgroundColor: AppColors.slateBg,
      body: CustomScrollView(
        slivers: [
          // Header Industrial Navy + Reusable Metric Cards
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.fromLTRB(
                20,
                MediaQuery.of(context).padding.top + 18,
                20,
                24,
              ),
              decoration: const BoxDecoration(
                color: AppColors.navy,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(24),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const PosSvgIcon(AppSvgIcons.brandLogo, size: 40),
                      AppSpacing.hMd,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'TB MAKMUR',
                              style: AppFont.brandTitle,
                            ),
                            Text(
                              'Jl. Raya Semampir No.81, Surabaya',
                              style: AppFont.caption.copyWith(
                                color: AppColors.textMuted,
                                fontSize: 11,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.navyLight,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppColors.navyBorder),
                        ),
                        child: Text(
                          dateStr,
                          style: AppFont.captionBold.copyWith(
                            color: AppColors.textSubtleOnDark,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                  AppSpacing.vXl,

                  // Kartu Metrik Ringkas Reusable
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: PosMetricCard(
                          label: 'OMZET HARI INI',
                          value: formatRp(todayRevenue),
                          subLabel: '${todaySales.length} transaksi selesai',
                          subLabelColor: AppColors.infoBright,
                          onTap: () => SalesHistoryScreen.navigate(context),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 2,
                        child: PosMetricCard(
                          label: 'STOK KRITIS',
                          value: '${lowStockItems.length}',
                          subLabel: lowStockItems.isNotEmpty
                              ? 'Perlu restock'
                              : 'Semua aman',
                          subLabelColor: AppColors.successBright,
                          isAlert: lowStockItems.isNotEmpty,
                          onTap: () =>
                              _showLowStockSheet(context, lowStockItems),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Quick Access Icon-Only SVG Buttons Reusable
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  PosQuickActionButton(
                    svgString: AppSvgIcons.addProduct,
                    tooltip: 'Tambah Produk Baru',
                    onTap: () => ProductFormScreen.navigate(context),
                  ),
                  PosQuickActionButton(
                    svgString: AppSvgIcons.historyReceipt,
                    tooltip: 'Riwayat Transaksi',
                    onTap: () => SalesHistoryScreen.navigate(context),
                  ),
                  PosQuickActionButton(
                    svgString: AppSvgIcons.deliveryTruck,
                    tooltip: 'Pengaturan Tarif Ongkir',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const DeliverySettingsScreen(),
                      ),
                    ),
                  ),
                  PosQuickActionButton(
                    svgString: AppSvgIcons.lowStockAlert,
                    tooltip: 'Cek Stok Menipis',
                    badgeCount: lowStockItems.length,
                    onTap: () => _showLowStockSheet(context, lowStockItems),
                  ),
                ],
              ),
            ),
          ),

          // Header Transaksi Terakhir
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 12, 6),
              child: PosSectionHeader(
                title: 'Transaksi Terakhir',
                actionLabel: 'Lihat Semua',
                onActionTap: () => SalesHistoryScreen.navigate(context),
              ),
            ),
          ),

          // Daftar 5 Transaksi Terakhir menggunakan PosTransactionTile
          if (recentSales.isEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: AppRadius.brXl,
                    border: Border.all(color: AppColors.border),
                  ),
                  child: PosEmptyState(
                    icon: Icons.point_of_sale_outlined,
                    message: 'Belum ada transaksi hari ini',
                    actionLabel: 'Buka Kasir Sekarang',
                    onAction: () => onNavigateTab(0),
                  ),
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
              sliver: SliverList.separated(
                itemCount: recentSales.length,
                separatorBuilder: (_, __) => AppSpacing.vSm,
                itemBuilder: (_, idx) {
                  final sale = recentSales[idx];
                  return PosTransactionTile(
                    customerName: sale.customerName,
                    receiptNo: sale.receiptNo,
                    timestampText: timeFormat.format(sale.createdAt),
                    totalText: formatRp(sale.total),
                    compact: true,
                    onTap: () => _openReceipt(context, ref, sale),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
