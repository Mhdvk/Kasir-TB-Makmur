import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../../../core/theme/app_theme.dart';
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
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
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
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Kasir Penjualan',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text(
              'TB Makmur - POS Material',
              style: TextStyle(fontSize: 12, color: Colors.white70),
            ),
          ],
        ),
        backgroundColor: AppColors.navy,
        foregroundColor: Colors.white,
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
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(68),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: SearchBar(
              controller: _searchController,
              hintText: 'Cari material / semen / pasir...',
              leading: const Icon(Icons.search, color: Colors.amber),
              trailing: _searchQuery.isNotEmpty
                  ? [
                      IconButton(
                        icon: const Icon(Icons.clear, size: 20),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                      ),
                    ]
                  : null,
              elevation: const WidgetStatePropertyAll(1.0),
              backgroundColor: const WidgetStatePropertyAll(Colors.white),
              onChanged: (val) {
                setState(() => _searchQuery = val.trim().toLowerCase());
              },
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          // Segmented Control: Pilihan Mode Pengiriman (Bawa Sendiri vs Kirim Armada)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: const BoxDecoration(
              color: Colors.white,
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
                const SizedBox(height: 8),

                // Input Nama Pelanggan (Opsional)
                TextFormField(
                  controller: _customerController,
                  decoration: InputDecoration(
                    isDense: true,
                    labelText: 'Nama Pelanggan (Opsional)',
                    hintText: 'Contoh: Bpk. Bambang / Toko Cahaya',
                    prefixIcon: const Icon(Icons.person_outline, size: 20),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  onChanged: (val) {
                    ref.read(cartProvider.notifier).setCustomerName(val.trim().isEmpty ? 'Umum' : val.trim());
                  },
                ),

                // Jika mode Kirim Armada, munculkan input jarak km & banner gratis ongkir
                if (cartState.isDelivery) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      // Input Jarak (KM)
                      Expanded(
                        flex: 2,
                        child: TextFormField(
                          controller: _kmController,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          decoration: InputDecoration(
                            isDense: true,
                            labelText: 'Jarak (KM)',
                            suffixText: 'km',
                            prefixIcon: const Icon(Icons.route_outlined, size: 20),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                          onChanged: (val) {
                            final km = parseQty(val);
                            ref.read(cartProvider.notifier).setDistanceKm(km);
                          },
                        ),
                      ),
                      const SizedBox(width: 8),

                      // Badge Ongkir
                      Expanded(
                        flex: 3,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                          decoration: BoxDecoration(
                            color: isFreeShipping ? Colors.green.shade100 : Colors.amber.shade100,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: isFreeShipping ? Colors.green : Colors.amber.shade400,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isFreeShipping
                                    ? 'GRATIS ONGKIR TOKO'
                                    : 'Ongkir: ${formatRp(shippingFee)}',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  color: isFreeShipping ? Colors.green.shade900 : Colors.amber.shade900,
                                ),
                              ),
                              Text(
                                isFreeShipping
                                    ? 'Belanja >= Rp 1,5 Jt'
                                    : (deliveryConfig != null
                                        ? 'Radius ${cartState.distanceKm} km'
                                        : 'Tarif armada toko'),
                                style: TextStyle(
                                  fontSize: 10,
                                  color: isFreeShipping ? Colors.green.shade800 : Colors.black54,
                                ),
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

          // Daftar Produk Katalog
          Expanded(
            child: productsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator(color: Colors.amber)),
              error: (e, _) => Center(child: Text('Gagal memuat barang: $e')),
              data: (allProducts) {
                final filtered = _searchQuery.isEmpty
                    ? allProducts
                    : allProducts
                        .where((p) => p.name.toLowerCase().contains(_searchQuery))
                        .toList();

                if (filtered.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off, size: 56, color: Colors.grey.shade400),
                        const SizedBox(height: 8),
                        Text(
                          'Barang "$_searchQuery" tidak ditemukan',
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
                  itemCount: filtered.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (_, i) {
                    final product = filtered[i];
                    final inCart = cartState.items.firstWhere(
                      (item) => item.product.id == product.id,
                      orElse: () => CartItem(product: product, qty: 0),
                    );

                    return _PosProductCard(
                      product: product,
                      cartQty: inCart.qty,
                      onAdd: () {
                        if (product.stockQty <= inCart.qty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Stok ${product.name} telah mencapai batas!'),
                              backgroundColor: Colors.orange.shade800,
                              duration: const Duration(seconds: 1),
                            ),
                          );
                          return;
                        }
                        ref.read(cartProvider.notifier).addProduct(product, 1.0);
                      },
                      onCustomQty: () => _showCustomQtyDialog(context, product, inCart.qty),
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
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: const Offset(0, -3),
                  ),
                ],
              ),
              child: SafeArea(
                child: Row(
                  children: [
                    // Info Ringkasan Keranjang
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
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(Icons.expand_less, size: 18),
                            ],
                          ),
                          Text(
                            formatRp(grandTotal),
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.amber.shade900,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),

                    // Tombol Bayar
                    FilledButton.icon(
                      onPressed: () => PaymentSheet.show(context),
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.amber.shade800,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      icon: const Icon(Icons.payments_outlined),
                      label: const Text(
                        'Bayar Tunai',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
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
            Text('Sisa stok fisik: ${formatNum(product.stockQty)} ${product.unit}'),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              autofocus: true,
              decoration: InputDecoration(
                labelText: 'Jumlah Beli (${product.unit})',
                helperText: 'Bisa desimal, misal 0.5 m3 atau 2.5 kg',
                border: const OutlineInputBorder(),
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
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Kuantitas melebihi stok tersedia (${formatNum(product.stockQty)} ${product.unit})',
              ),
              backgroundColor: Colors.red.shade800,
            ),
          );
        }
        return;
      }
      ref.read(cartProvider.notifier).updateQty(product.id, qty);
    }
  }
}

class _PosProductCard extends StatelessWidget {
  const _PosProductCard({
    required this.product,
    required this.cartQty,
    required this.onAdd,
    required this.onCustomQty,
  });

  final Product product;
  final double cartQty;
  final VoidCallback onAdd;
  final VoidCallback onCustomQty;

  @override
  Widget build(BuildContext context) {
    final isOutOfStock = product.stockQty <= 0;
    final isLowStock = product.stockQty <= product.minStock;

    return Card(
      elevation: 0.8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            // Ikon
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isOutOfStock
                    ? Colors.red.shade50
                    : (isLowStock ? Colors.orange.shade50 : Colors.amber.shade50),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.category_outlined,
                color: isOutOfStock
                    ? Colors.red
                    : (isLowStock ? Colors.orange.shade800 : Colors.amber.shade800),
              ),
            ),
            const SizedBox(width: 12),

            // Nama & Harga
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Text(
                        formatRp(product.sellingPrice),
                        style: TextStyle(
                          color: Colors.green.shade800,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                      Text(
                        ' / ${product.unit}',
                        style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                      ),
                    ],
                  ),
                  if (product.wholesaleMinQty > 0 && product.wholesalePrice > 0) ...[
                    const SizedBox(height: 2),
                    Text(
                      'Grosir: ${formatRp(product.wholesalePrice)} (>= ${formatNum(product.wholesaleMinQty)} ${product.unit})',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.amber.shade900,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                  const SizedBox(height: 2),
                  Text(
                    isOutOfStock
                        ? 'Stok Habis'
                        : 'Sisa: ${formatNum(product.stockQty)} ${product.unit}',
                    style: TextStyle(
                      fontSize: 11,
                      color: isOutOfStock
                          ? Colors.red
                          : (isLowStock ? Colors.orange.shade800 : Colors.grey.shade600),
                      fontWeight: isLowStock ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),

            // Tombol Tambah / Edit Qty
            if (cartQty > 0) ...[
              InkWell(
                onTap: onCustomQty,
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade100,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.amber.shade600),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.shopping_cart, size: 16, color: Colors.amber),
                      const SizedBox(width: 4),
                      Text(
                        '${formatNum(cartQty)} ${product.unit}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.amber.shade900,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 6),
            ],

            IconButton.filledTonal(
              onPressed: isOutOfStock ? null : onAdd,
              icon: const Icon(Icons.add, size: 20),
              style: IconButton.styleFrom(
                backgroundColor: isOutOfStock ? Colors.grey.shade200 : Colors.amber.shade100,
                foregroundColor: isOutOfStock ? Colors.grey : Colors.amber.shade900,
              ),
            ),
          ],
        ),
      ),
    );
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
          // Drag handle
          Center(
            child: Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Keranjang Belanja (${cartState.items.length})',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              TextButton(
                onPressed: () {
                  ref.read(cartProvider.notifier).clear();
                  Navigator.pop(context);
                },
                child: const Text('Hapus Semua', style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
          const Divider(),

          // Daftar Item Keranjang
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
                            Text(
                              item.product.name,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            InkWell(
                              onTap: () => _showPriceNegoDialog(context, ref, item),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '${formatRp(item.unitPrice)} / ${item.product.unit}',
                                    style: TextStyle(
                                      color: item.customUnitPrice != null
                                          ? Colors.blue.shade800
                                          : (item.isWholesaleApplied
                                              ? Colors.green.shade800
                                              : Colors.grey.shade600),
                                      fontWeight: (item.isWholesaleApplied || item.customUnitPrice != null)
                                          ? FontWeight.bold
                                          : FontWeight.normal,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  if (item.isWholesaleApplied)
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                                      decoration: BoxDecoration(
                                        color: Colors.green.shade100,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: const Text(
                                        'Grosir',
                                        style: TextStyle(fontSize: 10, color: Colors.green, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  if (item.customUnitPrice != null)
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                                      decoration: BoxDecoration(
                                        color: Colors.blue.shade100,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: const Text(
                                        'Nego',
                                        style: TextStyle(fontSize: 10, color: Colors.blue, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  const SizedBox(width: 4),
                                  const Icon(Icons.edit, size: 12, color: Colors.grey),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Stepper Qty
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove_circle_outline, size: 22),
                            onPressed: () {
                              ref
                                  .read(cartProvider.notifier)
                                  .updateQty(item.product.id, item.qty - 1.0);
                            },
                          ),
                          Text(
                            '${formatNum(item.qty)} ${item.product.unit}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          IconButton(
                            icon: const Icon(Icons.add_circle_outline, size: 22),
                            onPressed: () {
                              if (item.qty >= item.product.stockQty) return;
                              ref
                                  .read(cartProvider.notifier)
                                  .updateQty(item.product.id, item.qty + 1.0);
                            },
                          ),
                        ],
                      ),

                      const SizedBox(width: 8),
                      Text(
                        formatRp(item.subtotal),
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          const Divider(),
          // Rincian Ongkir & Subtotal
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Subtotal Material:'),
              Text(formatRp(cartState.subtotalItems)),
            ],
          ),
          if (cartState.isDelivery) ...[
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Ongkir Armada (${cartState.distanceKm} km):'),
                Text(
                  shippingFee == 0 ? 'GRATIS' : formatRp(shippingFee),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: shippingFee == 0 ? Colors.green : Colors.black87,
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total Tagihan:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Text(
                formatRp(grandTotal),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.amber.shade900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              PaymentSheet.show(context);
            },
            style: FilledButton.styleFrom(
              backgroundColor: Colors.amber.shade800,
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            child: const Text('Lanjut ke Pembayaran', style: TextStyle(fontWeight: FontWeight.bold)),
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
            Text('Harga Normal: ${formatRp(item.product.sellingPrice)} / ${item.product.unit}'),
            if (item.product.wholesaleMinQty > 0)
              Text(
                'Harga Grosir: ${formatRp(item.product.wholesalePrice)} (min ${formatNum(item.product.wholesaleMinQty)} ${item.product.unit})',
                style: const TextStyle(color: Colors.green),
              ),
            Text(
              'Batas Modal Toko: ${formatRp(item.product.purchasePrice)} (Rahasia)',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              autofocus: true,
              decoration: InputDecoration(
                labelText: 'Harga Satuan Disepakati *',
                prefixText: 'Rp ',
                border: const OutlineInputBorder(),
                helperText: 'Tidak boleh di bawah modal toko',
              ),
            ),
          ],
        ),
        actions: [
          if (item.customUnitPrice != null)
            TextButton(
              onPressed: () {
                ref.read(cartProvider.notifier).updateCustomPrice(item.product.id, null);
                Navigator.pop(ctx);
              },
              child: const Text('Reset Standar', style: TextStyle(color: Colors.orange)),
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
                    backgroundColor: Colors.red.shade800,
                  ),
                );
                return;
              }
              ref.read(cartProvider.notifier).updateCustomPrice(item.product.id, newPrice);
              Navigator.pop(ctx);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }
}
