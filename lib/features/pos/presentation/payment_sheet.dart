import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_ui/pos_ui.dart';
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
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xxl)),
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

    final list = <int>{total};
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
          backgroundColor: AppColors.danger,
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

      ref.read(cartProvider.notifier).clear();

      if (mounted) {
        Navigator.pop(context);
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
            backgroundColor: AppColors.danger,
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
          const PosSheetHandle(),
          AppSpacing.vLg,

          PosSummaryRow(
            label: 'Total Tagihan:',
            value: formatRp(grandTotal),
            isTotal: true,
          ),
          AppSpacing.vLg,

          const Text(
            'Pilihan Cepat Uang Diterima:',
            style: AppFont.caption,
          ),
          AppSpacing.vSm,
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: denominations.map((val) {
              final isExact = val == grandTotal;
              return ActionChip(
                backgroundColor: isExact ? AppColors.accentSoft : AppColors.slateBg,
                side: BorderSide(
                  color: isExact ? AppColors.accent : AppColors.border,
                ),
                label: Text(
                  isExact ? 'Uang Pas (${formatRp(val)})' : formatRp(val),
                  style: AppFont.quantityBadge.copyWith(
                    color: isExact ? AppColors.accent : AppColors.textPrimary,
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
          AppSpacing.vLg,

          TextFormField(
            controller: _paidController,
            style: AppFont.priceMedium.copyWith(color: AppColors.textPrimary),
            keyboardType: TextInputType.number,
            autofocus: true,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: const InputDecoration(
              labelText: 'Uang Tunai Diterima *',
              prefixText: 'Rp ',
              hintText: '0',
            ),
            onChanged: (v) => setState(() {}),
          ),
          AppSpacing.vMd,

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: change >= 0 ? AppColors.successSoft : AppColors.dangerSoft,
              borderRadius: AppRadius.brMd,
            ),
            child: PosSummaryRow(
              label: change >= 0 ? 'Kembalian:' : 'Kurang:',
              value: formatRp(change >= 0 ? change : change.abs()),
              isTotal: true,
              valueColor: change >= 0 ? AppColors.success : AppColors.danger,
            ),
          ),
          AppSpacing.vXl,

          PosPrimaryButton(
            label: 'Proses & Cetak Nota',
            loadingLabel: 'Memproses...',
            icon: Icons.print_outlined,
            isLoading: _isProcessing,
            onPressed: (currentPaid < grandTotal || grandTotal <= 0)
                ? null
                : () => _processCheckout(grandTotal),
          ),
        ],
      ),
    );
  }
}
