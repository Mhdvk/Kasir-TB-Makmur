import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:pos_ui/pos_ui.dart';
import '../../../core/database/app_database.dart';
import '../../../core/utils/currency.dart';
import '../../home/presentation/home_providers.dart';
import '../../inventory/presentation/inventory_providers.dart';
import '../../pos/presentation/receipt_dialog.dart';

class SalesHistoryScreen extends ConsumerWidget {
  const SalesHistoryScreen({super.key});

  static Future<void> navigate(BuildContext context) {
    return Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SalesHistoryScreen()),
    );
  }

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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final salesAsync = ref.watch(allSalesProvider);
    final dateFormat = DateFormat('dd MMM yyyy, HH:mm');

    return Scaffold(
      appBar: AppBar(
        title: const PosAppBarTitle(title: 'Riwayat Transaksi'),
      ),
      body: salesAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: AppColors.accent),
        ),
        error: (e, _) => Center(child: Text('Gagal memuat riwayat: $e')),
        data: (sales) {
          if (sales.isEmpty) {
            return const PosEmptyState(
              icon: Icons.receipt_long_outlined,
              message: 'Belum ada transaksi tersimpan',
            );
          }

          return ListView.separated(
            padding: AppSpacing.pagePadding,
            itemCount: sales.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (_, idx) {
              final sale = sales[idx];
              return PosTransactionTile(
                customerName: sale.customerName,
                receiptNo: sale.receiptNo,
                timestampText: dateFormat.format(sale.createdAt),
                totalText: formatRp(sale.total),
                showPrintHint: true,
                onTap: () => _openReceipt(context, ref, sale),
              );
            },
          );
        },
      ),
    );
  }
}
