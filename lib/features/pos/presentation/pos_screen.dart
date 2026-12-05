import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_ui/pos_ui.dart';
import '../../../core/database/app_database.dart';
import '../../../core/utils/currency.dart';
import '../../inventory/presentation/inventory_providers.dart';
import 'payment_sheet.dart';
import 'pos_providers.dart';

class PosScreen extends ConsumerStatefulWidget {
  const PosScreen({super.key});

  @override
  ConsumerState<PosScreen> createState() => _PosScreenState();
}

class _PosScreenState extends ConsumerState<PosScreen> {
  final _searchController = TextEditingController();
  final _kmController = TextEditingController(text: '0');
  final _addressController = TextEditingController();
  final _customerController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    _kmController.dispose();
    _addressController.dispose();
    _customerController.dispose();
    super.dispose();
  }

  void _showCartModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xxl)),
      ),
      builder: (_) => const _CartDetailSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final productsAsync = ref.watch(productsProvider);
    final cartState = ref.watch(cartProvider);
    final deliveryConfig = ref.watch(deliveryConfigStreamProvider).value;
    final shippingFee = cartState.calculateShippingFee(deliveryConfig);
    final grandTotal = cartState.grandTotal(deliveryConfig);
    final isFreeShipping = deliveryConfig != null &&
        deliveryConfig.freeShippingMinSpend > 0 &&
        cartState.subtotalItems >= deliveryConfig.freeShippingMinSpend;

    return Scaffold(
      appBar: AppBar(
        title: const PosAppBarTitle(
          title: 'Kasir Penjualan',
          subtitle: 'TB Makmur - POS Material',
        ),
        actions: [
          if (cartState.items.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep_outlined),
              tooltip: 'Kosongkan Keranjang',
              onPressed: () {
                ref.read(cartProvider.notifier).clear();
                _customerController.clear();
              },
            ),
        ],
        bottom: PosSearchAppBarBottom(
          controller: _searchController,
          hintText: 'Cari material...',
          onChanged: (val) {
            setState(() => _searchQuery = val.trim().toLowerCase());
          },
        ),
      ),
      body: Column(
        children: [
          // Panel Mode Pengiriman & Nama Customer
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: const BoxDecoration(
              color: AppColors.surface,
              border: Border(bottom: BorderSide(color: AppColors.border)),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: SegmentedButton<String>(
                        segments: const [
                          ButtonSegment(
                            value: 'pickup',
                            label: Text('Bawa Sendiri'),
                            icon: Icon(Icons.shopping_bag_outlined),
                          ),
                          ButtonSegment(
                            value: 'delivery',
                            label: Text('Kirim Armada'),
                            icon: Icon(Icons.local_shipping_outlined),
                          ),
                        ],
                        selected: {cartState.deliveryMode},
                        onSelectionChanged: (selected) {
                          ref
                              .read(cartProvider.notifier)
                              .setDeliveryMode(selected.first);
                        },
                      ),
                    ),
                  ],
                ),
                AppSpacing.vSm,

                TextFormField(
                  controller: _customerController,
                  style: AppFont.body,
                  decoration: const InputDecoration(
                    isDense: true,
                    labelText: 'Nama Customer',
                    hintText: 'Nama Customer...',
                    prefixIcon: Icon(Icons.person_outline, size: 20),
                  ),
                  onChanged: (val) {
                    ref
                        .read(cartProvider.notifier)
                        .setCustomerName(val.trim().isEmpty ? 'Umum' : val.trim());
                  },
                ),

                if (cartState.isDelivery) ...[
                  AppSpacing.vSm,
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: TextFormField(
                          controller: _kmController,
                          style: AppFont.body.copyWith(
                            fontFeatures: AppFont.tabularNums,
                          ),
                          keyboardType:
                              const TextInputType.numberWithOptions(decimal: true),
                          decoration: const InputDecoration(
                            isDense: true,
                            labelText: 'Jarak (KM)',
                            suffixText: 'km',
                            prefixIcon: Icon(Icons.route_outlined, size: 20),
                          ),
                          onChanged: (val) {
                            final km = parseQty(val);
                            ref.read(cartProvider.notifier).setDistanceKm(km);
                          },
                        ),
                      ),
                      AppSpacing.hSm,
                      Expanded(
                        flex: 3,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: isFreeShipping
                                ? AppColors.successSoft
                                : AppColors.accentSoft,
                            borderRadius: AppRadius.brSm,
                            border: Border.all(
                              color: isFreeShipping
                                  ? AppColors.success
                                  : AppColors.accent,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isFreeShipping
                                    ? 'GRATIS ONGKIR TOKO'
                                    : 'Ongkir: ${formatRp(shippingFee)}',
                                style: AppFont.priceSmall.copyWith(
                                  color: isFreeShipping
                                      ? AppColors.success
                                      : AppColors.accent,
                                ),
                              ),
                              Text(
                                isFreeShipping
                                    ? 'Belanja >= Rp 1,5 Jt'
                                    : (deliveryConfig != null
                                        ? 'Radius ${cartState.distanceKm} km'
                                        : 'Tarif armada toko'),
                                style: AppFont.caption.copyWith(fontSize: 10.5),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),

          // Daftar Produk Katalog menggunakan PosItemCard
          Expanded(
            child: productsAsync.when(
              loading: () => const Center(
                child: CircularProgressIndicator(color: AppColors.accent),
              ),
              error: (e, _) => Center(child: Text('Gagal memuat barang: $e')),
              data: (allProducts) {
                final filtered = _searchQuery.isEmpty
                    ? allProducts
                    : allProducts
                        .where((p) => p.name.toLowerCase().contains(_searchQuery))
                        .toList();

                if (filtered.isEmpty) {
                  return PosEmptyState(
                    icon: Icons.search_off,
                    message: 'Barang "$_searchQuery" tidak ditemukan',
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
                  itemCount: filtered.length,
                  separatorBuilder: (_, __) => AppSpacing.vSm,
                  itemBuilder: (_, i) {
                    final product = filtered[i];
                    final inCart = cartState.items.firstWhere(
                      (item) => item.product.id == product.id,
                      orElse: () => CartItem(product: product, qty: 0),
                    );
                    final isOutOfStock = product.stockQty <= 0;
                    final isLowStock = product.stockQty <= product.minStock;

                    return PosItemCard(
                      title: product.name,
                      priceText: formatRp(product.sellingPrice),
                      unit: product.unit,
                      wholesaleInfo: (product.wholesaleMinQty > 0 &&
                              product.wholesalePrice > 0)
                          ? 'Grosir: ${formatRp(product.wholesalePrice)} (>= ${formatNum(product.wholesaleMinQty)} ${product.unit})'
                          : null,
                      inlineStockText: isOutOfStock
                          ? 'Stok Habis'
                          : 'Sisa: ${formatNum(product.stockQty)} ${product.unit}',
                      isOutOfStock: isOutOfStock,
                      isLowStock: isLowStock,
                      onTap: isOutOfStock
                          ? null
                          : () => _showCustomQtyDialog(
                                context,
                                product,
                                inCart.qty,
                              ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (inCart.qty > 0) ...[
                            PosCartQtyChip(
                              label: '${formatNum(inCart.qty)} ${product.unit}',
                              onTap: () => _showCustomQtyDialog(
                                context,
                                product,
                                inCart.qty,
                              ),
                            ),
                            AppSpacing.hXs,
                          ],
                          PosAddIconButton(
                            disabled: isOutOfStock,
                            onPressed: () {
                              if (product.stockQty <= inCart.qty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Stok ${product.name} telah mencapai batas!',
                                    ),
                                    backgroundColor: AppColors.warning,
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                                return;
                              }
                              ref
                                  .read(cartProvider.notifier)
                                  .addProduct(product, 1.0);
                            },
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),

      // Bottom Bar Keranjang & Checkout
      bottomSheet: cartState.items.isEmpty
          ? null
          : Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(top: BorderSide(color: AppColors.border)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, -3),
                  ),
                ],
              ),
              child: SafeArea(
                child: Row(
                  children: [
                    InkWell(
                      onTap: () => _showCartModal(context),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                '${cartState.items.length} Barang',
                                style: AppFont.bodySemiBold,
                              ),
                              AppSpacing.hXxs,
                              const Icon(Icons.expand_less, size: 18),
                            ],
                          ),
                          Text(
                            formatRp(grandTotal),
                            style: AppFont.priceLarge.copyWith(
                              color: AppColors.accent,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    PosPrimaryButton(
                      label: 'Bayar Tunai',
                      icon: Icons.payments_outlined,
                      height: 46,
                      onPressed: () => PaymentSheet.show(context),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Future<void> _showCustomQtyDialog(
    BuildContext context,
    Product product,
    double currentQty,
  ) async {
    final controller = TextEditingController(
      text: currentQty > 0 ? formatNum(currentQty) : '1',
    );

    final qty = await showDialog<double>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Kuantitas ${product.name}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Sisa stok fisik: ${formatNum(product.stockQty)} ${product.unit}',
              style: AppFont.caption.copyWith(
                fontFeatures: AppFont.tabularNums,
              ),
            ),
            AppSpacing.vMd,
            TextField(
              controller: controller,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              autofocus: true,
              decoration: InputDecoration(
                labelText: 'Jumlah Beli (${product.unit})',
                helperText: 'Bisa desimal, misal 0.5 m3 atau 2.5 kg',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, parseQty(controller.text)),
            child: const Text('Terapkan'),
          ),
        ],
      ),
    );

    if (qty != null && qty > 0) {
      if (qty > product.stockQty) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Kuantitas melebihi stok tersedia (${formatNum(product.stockQty)} ${product.unit})',
              ),
              backgroundColor: AppColors.danger,
            ),
          );
        }
        return;
      }
      ref.read(cartProvider.notifier).updateQty(product.id, qty);
    }
  }
}

class _CartDetailSheet extends ConsumerWidget {
  const _CartDetailSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartState = ref.watch(cartProvider);
    final deliveryConfig = ref.watch(deliveryConfigStreamProvider).value;
    final shippingFee = cartState.calculateShippingFee(deliveryConfig);
    final grandTotal = cartState.grandTotal(deliveryConfig);

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.75,
      ),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const PosSheetHandle(),
          AppSpacing.vMd,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Keranjang Belanja (${cartState.items.length})',
                style: AppFont.h2,
              ),
              TextButton(
                onPressed: () {
                  ref.read(cartProvider.notifier).clear();
                  Navigator.pop(context);
                },
                child: Text(
                  'Hapus Semua',
                  style: AppFont.captionBold.copyWith(color: AppColors.danger),
                ),
              ),
            ],
          ),
          const Divider(),

          Expanded(
            child: ListView.separated(
              itemCount: cartState.items.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (_, i) {
                final item = cartState.items[i];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.product.name, style: AppFont.bodySemiBold),
                            AppSpacing.vXxs,
                            InkWell(
                              onTap: () =>
                                  _showPriceNegoDialog(context, ref, item),
                              child: Wrap(
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 6,
                                children: [
                                  Text(
                                    '${formatRp(item.unitPrice)} / ${item.product.unit}',
                                    style: AppFont.caption.copyWith(
                                      color: item.customUnitPrice != null
                                          ? AppColors.info
                                          : (item.isWholesaleApplied
                                              ? AppColors.success
                                              : AppColors.textSecondary),
                                      fontWeight: (item.isWholesaleApplied ||
                                              item.customUnitPrice != null)
                                          ? FontWeight.w600
                                          : FontWeight.w400,
                                      fontFeatures: AppFont.tabularNums,
                                    ),
                                  ),
                                  if (item.isWholesaleApplied)
                                    const PosStatusBadge(
                                      label: 'Grosir',
                                      foregroundColor: AppColors.success,
                                      backgroundColor: AppColors.successSoft,
                                    ),
                                  if (item.customUnitPrice != null)
                                    const PosStatusBadge(
                                      label: 'Nego',
                                      foregroundColor: AppColors.info,
                                      backgroundColor: AppColors.infoSoft,
                                    ),
                                  const Icon(
                                    Icons.edit_outlined,
                                    size: 13,
                                    color: AppColors.textSecondary,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(
                              Icons.remove_circle_outline,
                              size: 22,
                            ),
                            onPressed: () {
                              ref
                                  .read(cartProvider.notifier)
                                  .updateQty(item.product.id, item.qty - 1.0);
                            },
                          ),
                          Text(
                            '${formatNum(item.qty)} ${item.product.unit}',
                            style: AppFont.quantityBadge,
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.add_circle_outline,
                              size: 22,
                            ),
                            onPressed: () {
                              if (item.qty >= item.product.stockQty) return;
                              ref
                                  .read(cartProvider.notifier)
                                  .updateQty(item.product.id, item.qty + 1.0);
                            },
                          ),
                        ],
                      ),
                      AppSpacing.hSm,
                      Text(
                        formatRp(item.subtotal),
                        style: AppFont.priceSmall,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          const Divider(),
          AppSpacing.vSm,
          PosSummaryRow(
            label: 'Subtotal Material:',
            value: formatRp(cartState.subtotalItems),
          ),
          if (cartState.isDelivery) ...[
            AppSpacing.vXxs,
            PosSummaryRow(
              label: 'Ongkir Armada (${cartState.distanceKm} km):',
              value: shippingFee == 0 ? 'GRATIS' : formatRp(shippingFee),
              valueColor:
                  shippingFee == 0 ? AppColors.success : AppColors.textPrimary,
            ),
          ],
          AppSpacing.vXs,
          PosSummaryRow(
            label: 'Total Tagihan:',
            value: formatRp(grandTotal),
            isTotal: true,
          ),
          AppSpacing.vMd,

          PosPrimaryButton(
            label: 'Lanjut ke Pembayaran',
            icon: Icons.payments_outlined,
            onPressed: () {
              Navigator.pop(context);
              PaymentSheet.show(context);
            },
          ),
        ],
      ),
    );
  }

  Future<void> _showPriceNegoDialog(
    BuildContext context,
    WidgetRef ref,
    CartItem item,
  ) async {
    final controller = TextEditingController(
      text: formatNum(item.unitPrice),
    );

    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Nego Harga ${item.product.name}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Harga Normal: ${formatRp(item.product.sellingPrice)} / ${item.product.unit}',
              style: AppFont.body.copyWith(fontFeatures: AppFont.tabularNums),
            ),
            if (item.product.wholesaleMinQty > 0)
              Text(
                'Harga Grosir: ${formatRp(item.product.wholesalePrice)} (min ${formatNum(item.product.wholesaleMinQty)} ${item.product.unit})',
                style: AppFont.captionBold.copyWith(
                  color: AppColors.success,
                  fontFeatures: AppFont.tabularNums,
                ),
              ),
            Text(
              'Batas Modal Toko: ${formatRp(item.product.purchasePrice)} (Rahasia)',
              style: AppFont.caption.copyWith(
                fontStyle: FontStyle.italic,
                fontFeatures: AppFont.tabularNums,
              ),
            ),
            AppSpacing.vMd,
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Harga Satuan Disepakati *',
                prefixText: 'Rp ',
                helperText: 'Tidak boleh di bawah modal toko',
              ),
            ),
          ],
        ),
        actions: [
          if (item.customUnitPrice != null)
            TextButton(
              onPressed: () {
                ref
                    .read(cartProvider.notifier)
                    .updateCustomPrice(item.product.id, null);
                Navigator.pop(ctx);
              },
              child: const Text(
                'Reset Standar',
                style: TextStyle(color: AppColors.warning),
              ),
            ),
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              final newPrice = parseRp(controller.text);
              if (newPrice < item.product.purchasePrice) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Harga Rp ${formatNum(newPrice)} di bawah modal toko (${formatRp(item.product.purchasePrice)})! Toko akan rugi.',
                    ),
                    backgroundColor: AppColors.danger,
                  ),
                );
                return;
              }
              ref
                  .read(cartProvider.notifier)
                  .updateCustomPrice(item.product.id, newPrice);
              Navigator.pop(ctx);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }
}
