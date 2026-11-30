import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../../../core/utils/currency.dart';
import 'inventory_providers.dart';

Future<void> showProductForm(BuildContext context, {Product? product}) =>
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => ProductFormSheet(product: product),
    );

class ProductFormSheet extends ConsumerStatefulWidget {
  const ProductFormSheet({super.key, this.product});
  final Product? product;
  @override
  ConsumerState<ProductFormSheet> createState() => _State();
}

class _State extends ConsumerState<ProductFormSheet> {
  final _key = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.product?.name);
  late final _unit = TextEditingController(text: widget.product?.unit ?? 'pcs');
  late final _sell = TextEditingController(
      text: widget.product == null ? '' : '${widget.product!.sellingPrice}');
  late final _buy = TextEditingController(
      text: widget.product == null ? '' : '${widget.product!.purchasePrice}');
  late final _stock = TextEditingController(
      text: widget.product == null ? '' : '${widget.product!.stockQty}');
  late final _min = TextEditingController(
      text: widget.product == null ? '0' : '${widget.product!.minStock}');
  bool _saving = false;

  Future<void> _save() async {
    if (!_key.currentState!.validate()) return;
    setState(() => _saving = true);
    final repo = ref.read(productRepositoryProvider);
    final old = widget.product;
    if (old == null) {
      await repo.create(
        name: _name.text, unit: _unit.text,
        sellingPrice: parseRp(_sell.text), purchasePrice: parseRp(_buy.text),
        stockQty: parseQty(_stock.text), minStock: parseQty(_min.text),
      );
    } else {
      await repo.updateProduct(old.copyWith(
        name: _name.text, unit: _unit.text,
        sellingPrice: parseRp(_sell.text), purchasePrice: parseRp(_buy.text),
        stockQty: parseQty(_stock.text), minStock: parseQty(_min.text),
      ));
    }
    if (mounted) Navigator.pop(context);
  }

  String? _req(String? v) => (v == null || v.trim().isEmpty) ? 'Wajib diisi' : null;

  @override
  Widget build(BuildContext context) {
    final digits = [FilteringTextInputFormatter.digitsOnly];
    final decimals = [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))];
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, MediaQuery.of(context).viewInsets.bottom + 16),
      child: Form(
        key: _key,
        child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(widget.product == null ? 'Tambah Produk' : 'Edit Produk',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            TextFormField(controller: _name, validator: _req,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(labelText: 'Nama Barang', border: OutlineInputBorder())),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(child: TextFormField(controller: _sell, validator: _req,
                  keyboardType: TextInputType.number, inputFormatters: digits,
                  decoration: const InputDecoration(labelText: 'Harga Jual', prefixText: 'Rp ', border: OutlineInputBorder()))),
              const SizedBox(width: 12),
              Expanded(child: TextFormField(controller: _buy, validator: _req,
                  keyboardType: TextInputType.number, inputFormatters: digits,
                  decoration: const InputDecoration(labelText: 'Harga Beli (Modal)', prefixText: 'Rp ', border: OutlineInputBorder()))),
            ]),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(flex: 2, child: TextFormField(controller: _stock, validator: _req,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true), inputFormatters: decimals,
                  decoration: const InputDecoration(labelText: 'Stok', border: OutlineInputBorder()))),
              const SizedBox(width: 12),
              Expanded(child: TextFormField(controller: _unit, validator: _req,
                  decoration: const InputDecoration(labelText: 'Satuan', hintText: 'sak/kg/m', border: OutlineInputBorder()))),
              const SizedBox(width: 12),
              Expanded(child: TextFormField(controller: _min,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true), inputFormatters: decimals,
                  decoration: const InputDecoration(labelText: 'Stok Min', border: OutlineInputBorder()))),
            ]),
            const SizedBox(height: 16),
            SizedBox(width: double.infinity, child: FilledButton(
                onPressed: _saving ? null : _save, child: const Text('Simpan'))),
          ]),
        ),
      ),
    );
  }
}
