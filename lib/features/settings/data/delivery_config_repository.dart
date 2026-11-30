import 'package:drift/drift.dart';
import '../../../core/database/app_database.dart';

class DeliveryConfigRepository {
  DeliveryConfigRepository(this._db);
  final AppDatabase _db;

  /// Stream konfigurasi pengiriman aktif (baris tunggal).
  Stream<DeliveryConfig?> watchDeliveryConfig() {
    return (_db.select(_db.deliveryConfigs)..where((t) => t.id.equals(1)))
        .watchSingleOrNull();
  }

  /// Ambil konfigurasi pengiriman aktif.
  Future<DeliveryConfig> getDeliveryConfig() async {
    final config = await (_db.select(_db.deliveryConfigs)
          ..where((t) => t.id.equals(1)))
        .getSingleOrNull();
    if (config != null) return config;

    // Jika belum ada baris id 1, masukkan default
    await _db.into(_db.deliveryConfigs).insert(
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
          mode: InsertMode.insertOrReplace,
        );
    return (_db.select(_db.deliveryConfigs)..where((t) => t.id.equals(1)))
        .getSingle();
  }

  /// Perbarui konfigurasi pengiriman toko.
  Future<void> updateDeliveryConfig({
    required double tier1MaxKm,
    required int tier1Fee,
    required double tier2MaxKm,
    required int tier2Fee,
    required double tier3MaxKm,
    required int tier3Fee,
    required int extraPerKm,
    required int freeShippingMinSpend,
    required String storeAddress,
    double? storeLat,
    double? storeLng,
  }) async {
    await (_db.update(_db.deliveryConfigs)..where((t) => t.id.equals(1)))
        .write(DeliveryConfigsCompanion(
      tier1MaxKm: Value(tier1MaxKm),
      tier1Fee: Value(tier1Fee),
      tier2MaxKm: Value(tier2MaxKm),
      tier2Fee: Value(tier2Fee),
      tier3MaxKm: Value(tier3MaxKm),
      tier3Fee: Value(tier3Fee),
      extraPerKm: Value(extraPerKm),
      freeShippingMinSpend: Value(freeShippingMinSpend),
      storeAddress: Value(storeAddress.trim()),
      storeLat: Value(storeLat),
      storeLng: Value(storeLng),
      updatedAt: Value(DateTime.now()),
    ));
  }

  /// Kalkulasi biaya pengiriman berdasarkan jarak km dan subtotal belanja.
  static int calculateFee({
    required double distanceKm,
    required int subtotalItems,
    required DeliveryConfig config,
  }) {
    // 1. Cek Gratis Ongkir
    if (config.freeShippingMinSpend > 0 &&
        subtotalItems >= config.freeShippingMinSpend) {
      return 0;
    }

    if (distanceKm <= 0) return 0;

    // 2. Tier 1
    if (distanceKm <= config.tier1MaxKm) {
      return config.tier1Fee;
    }

    // 3. Tier 2
    if (distanceKm <= config.tier2MaxKm) {
      return config.tier2Fee;
    }

    // 4. Tier 3
    if (distanceKm <= config.tier3MaxKm) {
      return config.tier3Fee;
    }

    // 5. Di atas Tier 3: Tambahan per kilometer kelipatan ke atas
    final extraKm = (distanceKm - config.tier3MaxKm).ceil();
    return config.tier3Fee + (extraKm * config.extraPerKm);
  }
}
