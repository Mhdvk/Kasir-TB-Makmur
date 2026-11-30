import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

/// Tabel Katalog & Stok Bahan Bangunan
@TableIndex(name: 'idx_products_name', columns: {#name})
class Products extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 120)();
  TextColumn get unit => text().withDefault(const Constant('pcs'))();
  IntColumn get sellingPrice => integer()(); // Harga jual dalam Rupiah
  IntColumn get purchasePrice => integer()(); // Harga modal/kulakan (rahasia toko)
  RealColumn get stockQty => real().withDefault(const Constant(0.0))(); // Stok fisik desimal
  RealColumn get minStock => real().withDefault(const Constant(5.0))(); // Batas peringatan stok menipis
  RealColumn get wholesaleMinQty => real().withDefault(const Constant(0.0))(); // Minimal kuantitas grosir (0 jika tidak ada)
  IntColumn get wholesalePrice => integer().withDefault(const Constant(0))(); // Harga grosir per unit (0 jika tidak ada)
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

/// Tabel Pengaturan Tarif Pengiriman Toko (Singleton baris tunggal)
class DeliveryConfigs extends Table {
  IntColumn get id => integer().autoIncrement()();
  RealColumn get tier1MaxKm => real().withDefault(const Constant(3.0))();
  IntColumn get tier1Fee => integer().withDefault(const Constant(20000))();
  RealColumn get tier2MaxKm => real().withDefault(const Constant(5.0))();
  IntColumn get tier2Fee => integer().withDefault(const Constant(35000))();
  RealColumn get tier3MaxKm => real().withDefault(const Constant(10.0))();
  IntColumn get tier3Fee => integer().withDefault(const Constant(55000))();
  IntColumn get extraPerKm => integer().withDefault(const Constant(5000))();
  IntColumn get freeShippingMinSpend => integer().withDefault(const Constant(1500000))();
  TextColumn get storeAddress => text().withDefault(const Constant('Jl. Raya Semampir No.81, Medokan Semampir, Kec. Sukolilo, Kota SBY, Jawa Timur 60119'))();
  RealColumn get storeLat => real().nullable()();
  RealColumn get storeLng => real().nullable()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

/// Tabel Header Transaksi Penjualan
@TableIndex(name: 'idx_sales_created', columns: {#createdAt})
class Sales extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get receiptNo => text().withDefault(const Constant(''))();
  TextColumn get customerName => text().withDefault(const Constant('Umum'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  TextColumn get deliveryMode => text().withDefault(const Constant('pickup'))(); // 'pickup' atau 'delivery'
  TextColumn get deliveryAddress => text().nullable()();
  RealColumn get deliveryKm => real().nullable()();
  IntColumn get shippingFee => integer().withDefault(const Constant(0))();
  IntColumn get subtotal => integer()();
  IntColumn get total => integer()();
  IntColumn get paid => integer()();
  IntColumn get change => integer()();
  TextColumn get notes => text().nullable()();
}

/// Tabel Detail Item Transaksi (Snapshot)
class SaleItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get saleId => integer().references(Sales, #id, onDelete: KeyAction.cascade)();
  IntColumn get productId => integer()();
  TextColumn get productName => text()();
  TextColumn get unit => text()();
  IntColumn get unitPrice => integer()();
  IntColumn get unitCost => integer()();
  RealColumn get qty => real()();
  IntColumn get subtotal => integer()();
}

@DriftDatabase(tables: [Products, DeliveryConfigs, Sales, SaleItems])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _open());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
        onCreate: (m) async {
          await m.createAll();
          // Seed konfigurasi pengiriman awal
          await into(deliveryConfigs).insert(
            const DeliveryConfigsCompanion(
              id: Value(1),
              tier1MaxKm: Value(3.0),
              tier1Fee: Value(20000),
              tier2MaxKm: Value(5.0),
              tier2Fee: Value(35000),
              tier3MaxKm: Value(10.0),
              tier3Fee: Value(55000),
              extraPerKm: Value(5000),
              freeShippingMinSpend: Value(1500000),
              storeAddress: Value('Jl. Raya Semampir No.81, Medokan Semampir, Kec. Sukolilo, Kota SBY, Jawa Timur 60119'),
            ),
          );

          // Seed produk awal bahan bangunan TB Makmur
          final sampleProducts = [
            ProductsCompanion.insert(
              name: 'Bata Merah Press',
              unit: const Value('pcs'),
              sellingPrice: 850,
              purchasePrice: 650,
              stockQty: const Value(15000.0),
              minStock: const Value(1000.0),
              wholesaleMinQty: const Value(500.0),
              wholesalePrice: const Value(750),
            ),
            ProductsCompanion.insert(
              name: 'Semen Gresik 40kg',
              unit: const Value('sak'),
              sellingPrice: 58000,
              purchasePrice: 52000,
              stockQty: const Value(150.0),
              minStock: const Value(10.0),
              wholesaleMinQty: const Value(20.0),
              wholesalePrice: const Value(55000),
            ),
            ProductsCompanion.insert(
              name: 'Pasir Pasang Super',
              unit: const Value('m3'),
              sellingPrice: 280000,
              purchasePrice: 230000,
              stockQty: const Value(12.0),
              minStock: const Value(3.0),
            ),
            ProductsCompanion.insert(
              name: 'Cat Tembok Dulux 5kg',
              unit: const Value('pail'),
              sellingPrice: 145000,
              purchasePrice: 120000,
              stockQty: const Value(25.0),
              minStock: const Value(5.0),
            ),
            ProductsCompanion.insert(
              name: 'Pipa PVC Wavin 3/4"',
              unit: const Value('batang'),
              sellingPrice: 32000,
              purchasePrice: 25000,
              stockQty: const Value(60.0),
              minStock: const Value(10.0),
            ),
            ProductsCompanion.insert(
              name: 'Paku Kayu 5cm',
              unit: const Value('kg'),
              sellingPrice: 18000,
              purchasePrice: 14000,
              stockQty: const Value(40.0),
              minStock: const Value(5.0),
            ),
            ProductsCompanion.insert(
              name: 'Triplek 9mm 122x244',
              unit: const Value('lembar'),
              sellingPrice: 85000,
              purchasePrice: 72000,
              stockQty: const Value(30.0),
              minStock: const Value(5.0),
            ),
          ];

          for (final item in sampleProducts) {
            await into(products).insert(item);
          }
        },
      );

  static QueryExecutor _open() => LazyDatabase(() async {
        final dir = await getApplicationDocumentsDirectory();
        return NativeDatabase.createInBackground(
          File(p.join(dir.path, 'pos_toko.sqlite')),
        );
      });
}
