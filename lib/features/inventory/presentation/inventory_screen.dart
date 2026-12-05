import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_ui/pos_ui.dart';
import '../../../core/database/app_database.dart';
import '../../../core/utils/currency.dart';
import 'inventory_providers.dart';
import 'product_form_screen.dart';

class InventoryScreen extends ConsumerWidget {
  const InventoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsAsync = ref.watch(productsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const PosAppBarTitle(
          title: 'Katalog & Stok',
          subtitle: 'TB Makmur',
        ),
        bottom: PosSearchAppBarBottom(
          hintText: 'Cari material / barang...',
          onChanged: ref.read(searchQueryProvider.notifier).set,
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => ProductFormScreen.navigate(context),
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.textOnDark,
        icon: const Icon(Icons.add),
        label: Text(
          'Tambah Produk',
          style: AppFont.bodySemiBold.copyWith(color: AppColors.textOnDark),
        ),
      ),
      body: productsAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: AppColors.accent),
        ),
        error: (e, _) => Center(child: Text('Terjadi kesalahan: $e')),
        data: (list) {
          if (list.isEmpty) {
            return PosEmptyState(
              icon: Icons.inventory_2_outlined,
              message: 'Belum ada data barang',
              actionLabel: 'Tambah Produk Pertama',
              onAction: () => ProductFormScreen.navigate(context),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
            itemCount: list.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (_, i) => ProductCard(product: list[i]),
          );
        },
      ),
    );
  }
}

class ProductCard extends ConsumerWidget {
  const ProductCard({super.key, required this.product});
  final Product product;

  bool get _isLowStock => product.stockQty <= product.minStock;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = product;

    return PosItemCard(
      title: p.name,
      priceText: formatRp(p.sellingPrice),
      unit: p.unit,
      subtitle: 'Modal: ${formatRp(p.purchasePrice)}',
      subtitleItalic: true,
      isOutOfStock: p.stockQty <= 0,
      isLowStock: _isLowStock,
      onTap: () => ProductFormScreen.navigate(context, product: p),
      trailing: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: AppColors.textSecondary),
            tooltip: 'Menu opsi',
            onSelected: (action) {
              if (action == 'edit') {
                ProductFormScreen.navigate(context, product: p);
              } else if (action == 'delete') {
                _confirmDelete(context, ref, p);
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem(
                value: 'edit',
                child: Row(
                  children: [
                    Icon(Icons.edit_outlined, size: 20, color: AppColors.info),
                    SizedBox(width: 10),
                    Text('Edit Produk'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    Icon(Icons.delete_outline, size: 20, color: AppColors.danger),
                    SizedBox(width: 10),
                    Text('Hapus Produk', style: TextStyle(color: AppColors.danger)),
                  ],
                ),
              ),
            ],
          ),
          PosStatusBadge(
            label: '${formatNum(p.stockQty)} ${p.unit}',
            icon: _isLowStock ? Icons.error_outline : null,
            foregroundColor: _isLowStock ? AppColors.warning : AppColors.success,
            backgroundColor: _isLowStock ? AppColors.warningSoft : AppColors.successSoft,
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    Product p,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Produk?'),
        content: Text(
          'Yakin ingin menghapus "${p.name}" dari katalog?\n\nRiwayat nota transaksi lama tetap aman dan tidak akan hilang.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(productRepositoryProvider).delete(p.id);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Produk "${p.name}" telah dihapus'),
            backgroundColor: AppColors.navy,
          ),
        );
      }
    }
  }
}
