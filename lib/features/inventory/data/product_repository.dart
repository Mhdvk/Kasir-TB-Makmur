import 'package:drift/drift.dart';
import '../../../core/database/app_database.dart';

class ProductRepository {
  ProductRepository(this._db);
  final AppDatabase _db;

  /// Stream reaktif daftar produk terurut nama (dengan pencarian opsional).
  Stream<List<Product>> watchProducts([String query = '']) {
    final q = _db.select(_db.products)
      ..orderBy([(t) => OrderingTerm.asc(t.name)]);
    if (query.trim().isNotEmpty) {
      q.where((t) => t.name.like('%${query.trim()}%'));
    }
    return q.watch();
  }

  /// Stream reaktif produk dengan stok kritis (stok <= minStock).
  Stream<List<Product>> watchLowStockProducts() {
    final q = _db.select(_db.products)
      ..where((t) => t.stockQty.isSmallerOrEqual(t.minStock))
      ..orderBy([(t) => OrderingTerm.asc(t.stockQty)]);
    return q.watch();
  }

  /// Ambil satu produk berdasarkan ID.
  Future<Product?> getProductById(int id) {
    return (_db.select(_db.products)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  /// Tambah produk baru.
  Future<int> create({
    required String name,
    required String unit,
    required int sellingPrice,
    required int purchasePrice,
    required double stockQty,
    double minStock = 5.0,
    double wholesaleMinQty = 0.0,
    int wholesalePrice = 0,
  }) =>
      _db.into(_db.products).insert(ProductsCompanion.insert(
            name: name.trim(),
            unit: Value(unit.trim().isEmpty ? 'pcs' : unit.trim()),
            sellingPrice: sellingPrice,
            purchasePrice: purchasePrice,
            stockQty: Value(stockQty),
            minStock: Value(minStock),
            wholesaleMinQty: Value(wholesaleMinQty),
            wholesalePrice: Value(wholesalePrice),
          ));

  /// Perbarui informasi produk.
  Future<void> updateProduct(Product p) => (_db.update(_db.products)
        ..where((t) => t.id.equals(p.id)))
      .write(ProductsCompanion(
    name: Value(p.name.trim()),
    unit: Value(p.unit),
    sellingPrice: Value(p.sellingPrice),
    purchasePrice: Value(p.purchasePrice),
    stockQty: Value(p.stockQty),
    minStock: Value(p.minStock),
    wholesaleMinQty: Value(p.wholesaleMinQty),
    wholesalePrice: Value(p.wholesalePrice),
    updatedAt: Value(DateTime.now()),
  ));

  /// Koreksi / penyesuaian stok manual. Delta bisa negatif; stok tidak boleh < 0.
  Future<void> adjustStock(int id, double delta) async {
    final affected = await (_db.update(_db.products)
          ..where((t) =>
              t.id.equals(id) & t.stockQty.isBiggerOrEqualValue(-delta)))
        .write(ProductsCompanion.custom(
      stockQty: _db.products.stockQty + Variable<double>(delta),
      updatedAt: currentDateAndTime,
    ));
    if (affected == 0) {
      throw StateError('Stok tidak boleh kurang dari 0');
    }
  }

  /// Hapus produk dari database.
  Future<void> delete(int id) =>
      (_db.delete(_db.products)..where((t) => t.id.equals(id))).go();
}
