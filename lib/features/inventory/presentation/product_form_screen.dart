import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/currency.dart';
import 'inventory_providers.dart';

class ProductFormScreen extends ConsumerStatefulWidget {
  const ProductFormScreen({super.key, this.product});
  final Product? product;

  static Future<void> navigate(BuildContext context, {Product? product}) {
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductFormScreen(product: product),
      ),
    );
  }

  @override
  ConsumerState<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends ConsumerState<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _unitController;
  late final TextEditingController _sellingPriceController;
  late final TextEditingController _purchasePriceController;
  late final TextEditingController _stockController;
  late final TextEditingController _wholesaleMinQtyController;
  late final TextEditingController _wholesalePriceController;

  bool _isSaving = false;

  final List<String> _commonUnits = [
    'sak',
    'kg',
    'm3',
    'batang',
    'lembar',
    'pail',
    'meter',
    'pcs',
  ];

  @override
  void initState() {
    super.initState();
    final p = widget.product;
    _nameController = TextEditingController(text: p?.name ?? '');
    _unitController = TextEditingController(text: p?.unit ?? 'sak');
    _sellingPriceController = TextEditingController(
      text: p == null ? '' : formatNum(p.sellingPrice),
    );
    _purchasePriceController = TextEditingController(
      text: p == null ? '' : formatNum(p.purchasePrice),
    );
    _stockController = TextEditingController(
      text: p == null ? '' : (p.stockQty % 1 == 0 ? p.stockQty.toInt().toString() : p.stockQty.toString()),
    );
    _wholesaleMinQtyController = TextEditingController(
      text: (p != null && p.wholesaleMinQty > 0)
          ? (p.wholesaleMinQty % 1 == 0 ? p.wholesaleMinQty.toInt().toString() : p.wholesaleMinQty.toString())
          : '',
    );
    _wholesalePriceController = TextEditingController(
      text: (p != null && p.wholesalePrice > 0) ? formatNum(p.wholesalePrice) : '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _unitController.dispose();
    _sellingPriceController.dispose();
    _purchasePriceController.dispose();
    _stockController.dispose();
    _wholesaleMinQtyController.dispose();
    _wholesalePriceController.dispose();
    super.dispose();
  }

  Future<void> _saveProduct() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);
    final repo = ref.read(productRepositoryProvider);
    final current = widget.product;

    try {
      final name = _nameController.text.trim();
      final unit = _unitController.text.trim().isEmpty ? 'pcs' : _unitController.text.trim();
      final sellPrice = parseRp(_sellingPriceController.text);
      final buyPrice = parseRp(_purchasePriceController.text);
      final stockQty = parseQty(_stockController.text);
      final wsMinQty = parseQty(_wholesaleMinQtyController.text);
      final wsPrice = parseRp(_wholesalePriceController.text);

      if (wsPrice > 0 && wsPrice < buyPrice) {
        throw StateError(
          'Harga grosir (${formatRp(wsPrice)}) tidak boleh lebih rendah dari harga modal (${formatRp(buyPrice)}). Toko akan rugi!',
        );
      }

      if (current == null) {
        await repo.create(
          name: name,
          unit: unit,
          sellingPrice: sellPrice,
          purchasePrice: buyPrice,
          stockQty: stockQty,
          minStock: 5.0, // Default batas aman
          wholesaleMinQty: wsMinQty,
          wholesalePrice: wsPrice,
        );
      } else {
        await repo.updateProduct(
          current.copyWith(
            name: name,
            unit: unit,
            sellingPrice: sellPrice,
            purchasePrice: buyPrice,
            stockQty: stockQty,
            wholesaleMinQty: wsMinQty,
            wholesalePrice: wsPrice,
          ),
        );
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              current == null
                  ? 'Produk "$name" berhasil ditambahkan'
                  : 'Produk "$name" berhasil diperbarui',
            ),
            backgroundColor: Colors.green.shade700,
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal menyimpan: $e'),
            backgroundColor: Colors.red.shade700,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.product != null;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Produk' : 'Tambah Produk Baru'),
        backgroundColor: AppColors.navy,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Nama Barang
            Text(
              'Informasi Material',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.amber.shade900,
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: 'Nama Barang *',
                hintText: 'Contoh: Semen Gresik 40kg',
                prefixIcon: const Icon(Icons.inventory_2_outlined),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Nama barang tidak boleh kosong' : null,
            ),
            const SizedBox(height: 16),

            // Satuan Barang & Chip Pilihan Cepat
            TextFormField(
              controller: _unitController,
              decoration: InputDecoration(
                labelText: 'Satuan Barang *',
                hintText: 'sak, kg, m3, batang, pcs',
                prefixIcon: const Icon(Icons.straighten_outlined),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Satuan wajib diisi' : null,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: _commonUnits.map((unit) {
                final isSelected = _unitController.text.toLowerCase() == unit.toLowerCase();
                return ChoiceChip(
                  label: Text(unit),
                  selected: isSelected,
                  selectedColor: Colors.amber.shade200,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _unitController.text = unit;
                      });
                    }
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 24),

            // Harga Jual & Harga Beli/Modal
            Text(
              'Harga & Keuntungan',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.amber.shade900,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _sellingPriceController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      labelText: 'Harga Jual *',
                      prefixText: 'Rp ',
                      hintText: '58.000',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return 'Harga jual wajib';
                      final numVal = parseRp(v);
                      if (numVal <= 0) return 'Harus > 0';
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _purchasePriceController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      labelText: 'Harga Modal *',
                      prefixText: 'Rp ',
                      hintText: '52.000',
                      helperText: 'Rahasia toko',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return 'Harga modal wajib';
                      final numVal = parseRp(v);
                      if (numVal < 0) return 'Tidak boleh negatif';
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Harga Grosir / Partai Besar (Opsional)
            Row(
              children: [
                Icon(Icons.discount_outlined, size: 20, color: Colors.amber.shade900),
                const SizedBox(width: 8),
                Text(
                  'Harga Grosir / Partai Besar (Opsional)',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.amber.shade900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _wholesaleMinQtyController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                    ],
                    decoration: InputDecoration(
                      labelText: 'Min. Beli Grosir',
                      hintText: 'Misal: 500',
                      helperText: 'Kuantitas dapat grosir',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _wholesalePriceController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      labelText: 'Harga Grosir/Satuan',
                      prefixText: 'Rp ',
                      hintText: '750',
                      helperText: 'Lebih murah dari eceran',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Stok Fisik
            Text(
              'Persediaan Stok',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.amber.shade900,
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _stockController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
              ],
              decoration: InputDecoration(
                labelText: 'Jumlah Stok Saat Ini *',
                hintText: 'Contoh: 150 atau 2.5',
                helperText: 'Mendukung pecahan desimal (sak, kg, kubik m3)',
                prefixIcon: const Icon(Icons.shelves),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Stok wajib diisi';
                final qty = parseQty(v);
                if (qty < 0) return 'Stok tidak boleh negatif';
                return null;
              },
            ),
            const SizedBox(height: 32),

            // Tombol Simpan
            SizedBox(
              height: 50,
              child: FilledButton.icon(
                onPressed: _isSaving ? null : _saveProduct,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.accent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                icon: _isSaving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                      )
                    : const Icon(Icons.save),
                label: Text(
                  _isSaving ? 'Menyimpan...' : (isEdit ? 'Simpan Perubahan' : 'Tambahkan Produk'),
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
