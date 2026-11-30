import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_toko/core/database/app_database.dart';
import 'package:pos_toko/features/inventory/data/product_repository.dart';
import 'package:pos_toko/features/inventory/presentation/inventory_providers.dart';
import 'package:pos_toko/features/pos/data/checkout_repository.dart';
import 'package:pos_toko/features/pos/presentation/pos_providers.dart';
import 'package:pos_toko/features/pos/presentation/receipt_dialog.dart';
import 'package:pos_toko/features/settings/data/delivery_config_repository.dart';

void main() {
  late AppDatabase db;
  late ProductRepository productRepo;
  late DeliveryConfigRepository deliveryRepo;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    productRepo = ProductRepository(db);
    deliveryRepo = DeliveryConfigRepository(db);
    await db.customSelect('SELECT 1').get();
  });

  tearDown(() async {
    await db.close();
  });

  group('CartState & Calculation Unit Tests', () {
    test('Kalkulasi subtotal keranjang dan kuantitas desimal material', () async {
      final semen = (await productRepo.watchProducts().first).firstWhere((p) => p.name.contains('Semen'));
      final pasir = (await productRepo.watchProducts().first).firstWhere((p) => p.name.contains('Pasir'));

      final container = ProviderContainer(
        overrides: [
          databaseProvider.overrideWithValue(db),
        ],
      );

      final notifier = container.read(cartProvider.notifier);
      notifier.addProduct(semen, 2.0); // 2 * 58000 = 116000
      notifier.addProduct(pasir, 0.5); // 0.5 * 280000 = 140000

      final state = container.read(cartProvider);
      expect(state.items.length, equals(2));
      expect(state.subtotalItems, equals(256000));
      expect(state.totalItemsCount, equals(2.5));

      // Test Delivery calculation
      final config = await deliveryRepo.getDeliveryConfig();
      notifier.setDeliveryMode('delivery');
      notifier.setDistanceKm(4.0); // Tier 2 (3.1 - 5 km) -> Rp 35.000

      final stateDeliv = container.read(cartProvider);
      expect(stateDeliv.calculateShippingFee(config), equals(35000));
      expect(stateDeliv.grandTotal(config), equals(256000 + 35000));
    });

    test('Gratis ongkir jika subtotal melebihi minimal belanja', () async {
      final container = ProviderContainer(
        overrides: [databaseProvider.overrideWithValue(db)],
      );

      final config = await deliveryRepo.getDeliveryConfig();
      final pasir = (await productRepo.watchProducts().first).firstWhere((p) => p.name.contains('Pasir'));

      final notifier = container.read(cartProvider.notifier);
      notifier.addProduct(pasir, 6.0); // 6 * 280000 = 1.680.000 >= 1.500.000
      notifier.setDeliveryMode('delivery');
      notifier.setDistanceKm(8.0); // Radius 8 km

      final state = container.read(cartProvider);
      expect(state.subtotalItems, equals(1680000));
      expect(state.calculateShippingFee(config), equals(0)); // Gratis Ongkir!
      expect(state.grandTotal(config), equals(1680000));
    });

    test('Harga grosir otomatis berlaku saat beli bata merah >= 500 pcs', () async {
      final container = ProviderContainer(
        overrides: [databaseProvider.overrideWithValue(db)],
      );

      final bata = (await productRepo.watchProducts().first)
          .firstWhere((p) => p.name.contains('Bata Merah'));

      final notifier = container.read(cartProvider.notifier);

      // 1. Beli eceran 100 pcs (< 500 pcs) -> Harga normal Rp 850 / pcs
      notifier.addProduct(bata, 100.0);
      var item = container.read(cartProvider).items.first;
      expect(item.isWholesaleApplied, isFalse);
      expect(item.unitPrice, equals(850));
      expect(item.subtotal, equals(85000));

      // 2. Tambah jadi 1.000 pcs (>= 500 pcs) -> Otomatis harga grosir Rp 750 / pcs
      notifier.updateQty(bata.id, 1000.0);
      item = container.read(cartProvider).items.first;
      expect(item.isWholesaleApplied, isTrue);
      expect(item.unitPrice, equals(750));
      expect(item.subtotal, equals(750000));

      // 3. Kasir nego khusus Rp 730 / pcs
      notifier.updateCustomPrice(bata.id, 730);
      item = container.read(cartProvider).items.first;
      expect(item.unitPrice, equals(730));
      expect(item.subtotal, equals(730000));

      // 4. Safety Guard di Checkout: Jika nego di bawah modal (Rp 500 < Rp 650) -> Gagal!
      final checkoutRepo = CheckoutRepository(db);
      expect(
        () => checkoutRepo.checkout(
          lines: [CartLine(bata.id, 1000.0, 500)],
          paid: 1000000,
        ),
        throwsA(isA<CheckoutException>()),
      );
    });
  });

  group('PosScreen & Receipt Tests', () {
    testWidgets('ReceiptDialog merender rincian nota TB Makmur dengan benar', (tester) async {
      final sale = Sale(
        id: 1,
        receiptNo: 'TBM-20261126-0001',
        customerName: 'Bpk. Bambang',
        createdAt: DateTime.now(),
        deliveryMode: 'delivery',
        deliveryAddress: 'Jl. Melati No. 12',
        deliveryKm: 4.5,
        shippingFee: 35000,
        subtotal: 280000,
        total: 315000,
        paid: 350000,
        change: 35000,
        notes: 'Titip di depan pagar',
      );

      final items = [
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

      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: ReceiptDialog(sale: sale, items: items),
        ),
      ));
      await tester.pumpAndSettle();

      expect(find.text('TB MAKMUR'), findsOneWidget);
      expect(find.text('TBM-20261126-0001'), findsOneWidget);
      expect(find.text('Ongkos Kirim Armada:'), findsOneWidget);
      expect(find.text('Pelanggan: Bpk. Bambang'), findsOneWidget);
      expect(find.textContaining('Semampir'), findsOneWidget);
      expect(find.text('Semen Gresik 40kg'), findsOneWidget);
      expect(find.text('Transaksi Selesai'), findsOneWidget);
    });
  });
}
