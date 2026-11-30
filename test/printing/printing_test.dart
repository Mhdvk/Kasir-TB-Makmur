import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_toko/core/database/app_database.dart';
import 'package:pos_toko/features/pos/presentation/receipt_dialog.dart';
import 'package:pos_toko/features/printing/data/pdf_receipt_service.dart';
import 'package:pos_toko/features/printing/data/receipt_generator.dart';

void main() {
  final testSale = Sale(
    id: 1,
    receiptNo: 'TBM-20261126-0001',
    customerName: 'Bpk. Bambang',
    createdAt: DateTime(2026, 11, 26, 14, 30),
    deliveryMode: 'delivery',
    deliveryAddress: 'Jl. Merpati No. 10',
    deliveryKm: 3.5,
    shippingFee: 35000,
    subtotal: 116000,
    total: 151000,
    paid: 160000,
    change: 9000,
    notes: 'Kirim sore hari',
  );

  final testItems = [
    SaleItem(
      id: 1,
      saleId: 1,
      productId: 1,
      productName: 'Semen Gresik 40kg',
      unit: 'sak',
      unitPrice: 58000,
      unitCost: 52000,
      qty: 2.0,
      subtotal: 116000,
    ),
  ];

  group('Printing & ESC/POS Unit Tests', () {
    test('ReceiptGenerator menghasilkan byte array ESC/POS valid', () async {
      final bytes = await ReceiptGenerator.generateBytes(
        sale: testSale,
        items: testItems,
      );

      expect(bytes, isNotEmpty);
      expect(bytes.length, greaterThan(50));
    });

    test('PdfReceiptService menghasilkan byte dokumen PDF valid (%PDF header)', () async {
      final pdfBytes = await PdfReceiptService.generatePdfBytes(
        sale: testSale,
        items: testItems,
      );

      expect(pdfBytes, isNotEmpty);
      // Validasi magic number header dokumen PDF: %PDF (0x25, 0x50, 0x44, 0x46)
      expect(pdfBytes.sublist(0, 4), equals(Uint8List.fromList([0x25, 0x50, 0x44, 0x46])));
    });

    testWidgets('ReceiptDialog menampilkan tombol Cetak Thermal dan PDF / Share', (tester) async {
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: ReceiptDialog(sale: testSale, items: testItems),
        ),
      ));
      await tester.pumpAndSettle();

      expect(find.text('Cetak Thermal'), findsOneWidget);
      expect(find.text('PDF / Share'), findsOneWidget);
      expect(find.text('Transaksi Selesai'), findsOneWidget);
    });
  });
}
