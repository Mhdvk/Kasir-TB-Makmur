import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_toko/core/database/app_database.dart';
import 'package:pos_toko/features/inventory/data/product_repository.dart';
import 'package:pos_toko/features/pos/data/checkout_repository.dart';
import 'package:pos_toko/features/settings/data/delivery_config_repository.dart';

void main() {
  late AppDatabase db;
  late ProductRepository productRepo;
  late DeliveryConfigRepository deliveryRepo;
  late CheckoutRepository checkoutRepo;

  setUp(() async {
    // Database in-memory terisolasi untuk unit test
    db = AppDatabase(NativeDatabase.memory());
    productRepo = ProductRepository(db);
    deliveryRepo = DeliveryConfigRepository(db);
    checkoutRepo = CheckoutRepository(db);

    // Memicu onCreate hook untuk inisialisasi schema dan seed data
    await db.customSelect('SELECT 1').get();
  });

  tearDown(() async {
    await db.close();
  });

  group('AppDatabase & Seeds Tests', () {
    test('Database terinisialisasi dengan seed produk bahan bangunan TB Makmur', () async {
      final products = await productRepo.watchProducts().first;
      expect(products.isNotEmpty, isTrue);
      expect(products.any((p) => p.name.contains('Semen Gresik')), isTrue);
      expect(products.any((p) => p.name.contains('Pasir Pasang')), isTrue);
    });

    test('Database terinisialisasi dengan konfigurasi pengiriman default', () async {
      final config = await deliveryRepo.getDeliveryConfig();
      expect(config.tier1MaxKm, equals(3.0));
      expect(config.tier1Fee, equals(20000));
      expect(config.tier2MaxKm, equals(5.0));
      expect(config.tier2Fee, equals(35000));
      expect(config.tier3MaxKm, equals(10.0));
      expect(config.tier3Fee, equals(55000));
      expect(config.extraPerKm, equals(5000));
      expect(config.freeShippingMinSpend, equals(1500000));
    });
  });

  group('ProductRepository Tests', () {
    test('Dapat menambah, membaca, dan mengubah harga produk', () async {
      final id = await productRepo.create(
        name: 'Bata Ringan Hebel 7.5cm',
        unit: 'm3',
        sellingPrice: 650000,
        purchasePrice: 580000,
        stockQty: 8.0,
        minStock: 2.0,
      );

      var p = await productRepo.getProductById(id);
      expect(p, isNotNull);
      expect(p!.sellingPrice, equals(650000));

      // User ganti harga jual dan modal sendiri
      await productRepo.updateProduct(
        p.copyWith(sellingPrice: 670000, purchasePrice: 590000),
      );

      p = await productRepo.getProductById(id);
      expect(p!.sellingPrice, equals(670000));
      expect(p.purchasePrice, equals(590000));
    });

    test('Filter produk stok menipis (watchLowStockProducts)', () async {
      await productRepo.create(
        name: 'Cat Anti Bocor No Drop',
        unit: 'kaleng',
        sellingPrice: 85000,
        purchasePrice: 70000,
        stockQty: 2.0,
        minStock: 5.0, // 2 <= 5 -> low stock
      );

      final lowStock = await productRepo.watchLowStockProducts().first;
      expect(lowStock.any((p) => p.name == 'Cat Anti Bocor No Drop'), isTrue);
    });

    test('adjustStock menambah dan mengurangi stok dengan batas >= 0', () async {
      final id = await productRepo.create(
        name: 'Kawat Bendrat',
        unit: 'kg',
        sellingPrice: 22000,
        purchasePrice: 17000,
        stockQty: 10.0,
      );

      await productRepo.adjustStock(id, 5.0); // +5 -> 15.0
      var p = await productRepo.getProductById(id);
      expect(p!.stockQty, equals(15.0));

      await productRepo.adjustStock(id, -10.0); // -10 -> 5.0
      p = await productRepo.getProductById(id);
      expect(p!.stockQty, equals(5.0));

      // Error jika pengurangan membuat stok negatif
      expect(
        () => productRepo.adjustStock(id, -10.0),
        throwsA(isA<StateError>()),
      );
    });
  });

  group('DeliveryConfigRepository Fee Calculation Tests', () {
    test('Kalkulasi ongkir sesuai radius tier dan gratis ongkir belanja besar', () async {
      final config = await deliveryRepo.getDeliveryConfig();

      // Radius 2.5 km (Tier 1 <= 3 km) -> Rp 20.000
      final feeTier1 = DeliveryConfigRepository.calculateFee(
        distanceKm: 2.5,
        subtotalItems: 300000,
        config: config,
      );
      expect(feeTier1, equals(20000));

      // Radius 4.5 km (Tier 2 <= 5 km) -> Rp 35.000
      final feeTier2 = DeliveryConfigRepository.calculateFee(
        distanceKm: 4.5,
        subtotalItems: 300000,
        config: config,
      );
      expect(feeTier2, equals(35000));

      // Radius 8.0 km (Tier 3 <= 10 km) -> Rp 55.000
      final feeTier3 = DeliveryConfigRepository.calculateFee(
        distanceKm: 8.0,
        subtotalItems: 300000,
        config: config,
      );
      expect(feeTier3, equals(55000));

      // Radius 12.0 km (> 10 km: 55.000 + 2 km * 5.000) -> Rp 65.000
      final feeExtra = DeliveryConfigRepository.calculateFee(
        distanceKm: 12.0,
        subtotalItems: 300000,
        config: config,
      );
      expect(feeExtra, equals(65000));

      // Belanja >= 1.500.000 -> Gratis Ongkir (Rp 0)
      final feeFree = DeliveryConfigRepository.calculateFee(
        distanceKm: 8.0,
        subtotalItems: 1800000,
        config: config,
      );
      expect(feeFree, equals(0));
    });
  });

  group('CheckoutRepository Atomic Transactions Tests', () {
    test('Checkout berhasil: stok berkurang tepat, nota diawali TBM-', () async {
      final pId = await productRepo.create(
        name: 'Semen Holcim 40kg',
        unit: 'sak',
        sellingPrice: 56000,
        purchasePrice: 50000,
        stockQty: 20.0,
      );

      final result = await checkoutRepo.checkout(
        lines: [CartLine(pId, 3.5)], // Beli 3.5 sak = 196.000
        paid: 200000,
        deliveryMode: 'pickup',
      );

      // Cek nomor struk diawali TBM-
      expect(result.sale.receiptNo.startsWith('TBM-'), isTrue);
      expect(result.sale.subtotal, equals(196000));
      expect(result.sale.total, equals(196000));
      expect(result.sale.change, equals(4000));

      // Cek detail snapshot item
      expect(result.items.length, equals(1));
      expect(result.items.first.productName, equals('Semen Holcim 40kg'));
      expect(result.items.first.qty, equals(3.5));

      // Cek stok fisik berkurang tepat: 20 - 3.5 = 16.5 sak
      final p = await productRepo.getProductById(pId);
      expect(p!.stockQty, equals(16.5));
    });

    test('Rollback atomik saat stok tidak cukup: tidak ada data tersimpan & stok utuh', () async {
      final pId1 = await productRepo.create(
        name: 'Paku Payung Seng',
        unit: 'kg',
        sellingPrice: 25000,
        purchasePrice: 20000,
        stockQty: 5.0,
      );
      final pId2 = await productRepo.create(
        name: 'Papan Gypsum Jaya',
        unit: 'lembar',
        sellingPrice: 70000,
        purchasePrice: 60000,
        stockQty: 2.0,
      );

      // Transaksi mencoba beli 10 lembar Gypsum padahal stok cuma 2
      expect(
        () => checkoutRepo.checkout(
          lines: [
            CartLine(pId1, 2.0), // Paku cukup
            CartLine(pId2, 10.0), // Gypsum kurang!
          ],
          paid: 1000000,
        ),
        throwsA(isA<CheckoutException>()),
      );

      // Pastikan paku TIDAK berkurang (stok tetap utuh 5.0 karena seluruh transaksi di-rollback)
      final p1 = await productRepo.getProductById(pId1);
      expect(p1!.stockQty, equals(5.0));

      final p2 = await productRepo.getProductById(pId2);
      expect(p2!.stockQty, equals(2.0));
    });
  });
}
