import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/currency.dart';
import '../../inventory/presentation/inventory_providers.dart';
import '../data/checkout_repository.dart';
import 'pos_providers.dart';
import 'receipt_dialog.dart';

class PaymentSheet extends ConsumerStatefulWidget {
  const PaymentSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => const PaymentSheet(),
    );
  }

  @override
  ConsumerState<PaymentSheet> createState() => _PaymentSheetState();
}

class _PaymentSheetState extends ConsumerState<PaymentSheet> {
  final _paidController = TextEditingController();
  bool _isProcessing = false;

  @override
  void dispose() {
    _paidController.dispose();
    super.dispose();
  }

  List<int> _generateDenominations(int total) {
    if (total <= 0) return [10000, 20000, 50000, 100000];

    final list = <int>{total}; // Uang pas

    // Tambahkan nominal bulat terdekat di atas total
    final steps = [20000, 50000, 100000, 200000, 500000, 1000000, 2000000, 5000000];
    for (final s in steps) {
      if (s > total) {
        list.add(s);
      } else {
        final roundUp = ((total / s).ceil()) * s;
        if (roundUp > total) list.add(roundUp);
      }
    }

    final sorted = list.toList()..sort();
    return sorted.take(5).toList();
  }

  Future<void> _processCheckout(int grandTotal) async {
    final paid = parseRp(_paidController.text);
    if (paid < grandTotal) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Uang tunai diterima masih kurang!'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _isProcessing = true);
    final cartState = ref.read(cartProvider);
    final deliveryConfig = ref.read(deliveryConfigStreamProvider).value;
    final shippingFee = cartState.calculateShippingFee(deliveryConfig);

    final lines = cartState.items
        .map((item) => CartLine(item.product.id, item.qty, item.customUnitPrice))
        .toList();

    try {
      final checkoutRepo = ref.read(checkoutRepositoryProvider);
      final result = await checkoutRepo.checkout(
        lines: lines,
        paid: paid,
        customerName: cartState.customerName,
        deliveryMode: cartState.deliveryMode,
        deliveryAddress: cartState.deliveryAddress.isEmpty ? null : cartState.deliveryAddress,
        deliveryKm: cartState.isDelivery ? cartState.distanceKm : null,
        shippingFee: shippingFee,
        notes: cartState.notes.isEmpty ? null : cartState.notes,
      );

      // Bersihkan keranjang kasir
      ref.read(cartProvider.notifier).clear();

      if (mounted) {
        Navigator.pop(context); // Tutup payment sheet

        // Tampilkan struk nota resmi TB Makmur
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => ReceiptDialog(
            sale: result.sale,
            items: result.items,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal checkout: $e'),
            backgroundColor: Colors.red.shade800,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isProcessing = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final cartState = ref.watch(cartProvider);
    final deliveryConfig = ref.watch(deliveryConfigStreamProvider).value;
    final grandTotal = cartState.grandTotal(deliveryConfig);
    final currentPaid = parseRp(_paidController.text);
    final change = currentPaid - grandTotal;
    final denominations = _generateDenominations(grandTotal);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        16,
        20,
        MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Total Tagihan
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total Tagihan:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              Text(
                formatRp(grandTotal),
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.amber.shade900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Pilihan Cepat Nominal Uang
          const Text(
            'Pilihan Cepat Uang Diterima:',
            style: TextStyle(fontSize: 13, color: Colors.grey),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: denominations.map((val) {
              final isExact = val == grandTotal;
              return ActionChip(
                backgroundColor: isExact ? Colors.amber.shade100 : Colors.grey.shade100,
                label: Text(
                  isExact ? 'Uang Pas (${formatRp(val)})' : formatRp(val),
                  style: TextStyle(
                    fontWeight: isExact ? FontWeight.bold : FontWeight.w500,
                    color: isExact ? Colors.amber.shade900 : Colors.black87,
                  ),
                ),
                onPressed: () {
                  setState(() {
                    _paidController.text = formatNum(val);
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 16),

          // Input Manual Uang Diterima
          TextFormField(
            controller: _paidController,
            keyboardType: TextInputType.number,
            autofocus: true,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              labelText: 'Uang Tunai Diterima *',
              prefixText: 'Rp ',
              hintText: '0',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            ),
            onChanged: (v) => setState(() {}),
          ),
          const SizedBox(height: 12),

          // Kembalian
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: change >= 0 ? Colors.green.shade50 : Colors.red.shade50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  change >= 0 ? 'Kembalian:' : 'Kurang:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: change >= 0 ? Colors.green.shade800 : Colors.red.shade800,
                  ),
                ),
                Text(
                  formatRp(change >= 0 ? change : change.abs()),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: change >= 0 ? Colors.green.shade800 : Colors.red.shade800,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Tombol Proses
          SizedBox(
            height: 50,
            child: FilledButton.icon(
              onPressed: (_isProcessing || currentPaid < grandTotal || grandTotal <= 0)
                  ? null
                  : () => _processCheckout(grandTotal),
              style: FilledButton.styleFrom(
                backgroundColor: Colors.amber.shade800,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              icon: _isProcessing
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                    )
                  : const Icon(Icons.print_outlined),
              label: Text(
                _isProcessing ? 'Memproses...' : 'Proses & Cetak Nota',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
