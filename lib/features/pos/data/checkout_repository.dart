import 'package:drift/drift.dart';
import 'package:intl/intl.dart';
import '../../../core/database/app_database.dart';

class CartLine {
  const CartLine(this.productId, this.qty, [this.customPrice]);
  final int productId;
  final double qty;
  final int? customPrice;
}

class CheckoutException implements Exception {
  CheckoutException(this.message);
  final String message;
  @override
  String toString() => message;
}

class CheckoutResult {
  CheckoutResult(this.sale, this.items);
  final Sale sale;
  final List<SaleItem> items;
}

class CheckoutRepository {
  CheckoutRepository(this._db);
  final AppDatabase _db;

  /// Checkout transaksi kasir secara ATOMIK.
  /// Jika ada stok barang tidak mencukupi, seluruh transaksi di-rollback secara otomatis.
  Future<CheckoutResult> checkout({
    required List<CartLine> lines,
    required int paid,
    String customerName = 'Umum',
    String deliveryMode = 'pickup',
    String? deliveryAddress,
    double? deliveryKm,
    int shippingFee = 0,
    String? notes,
  }) {
    if (lines.isEmpty) {
      throw CheckoutException('Keranjang belanja kosong');
    }

    return _db.transaction(() async {
      var subtotal = 0;
      final drafts = <SaleItemsCompanion Function(int saleId)>[];

      for (final line in lines) {
        if (line.qty <= 0) {
          throw CheckoutException('Kuantitas barang harus lebih dari 0');
        }

        // Ambil data produk terbaru di dalam transaksi
        final product = await (_db.select(_db.products)
              ..where((t) => t.id.equals(line.productId)))
            .getSingleOrNull();
        if (product == null) {
          throw CheckoutException('Produk dengan ID ${line.productId} tidak ditemukan');
        }

        // Guard stok langsung di SQL level: UPDATE ... WHERE stockQty >= qty
        final affected = await (_db.update(_db.products)
              ..where((t) =>
                  t.id.equals(product.id) &
                  t.stockQty.isBiggerOrEqualValue(line.qty)))
            .write(ProductsCompanion.custom(
          stockQty: _db.products.stockQty - Variable<double>(line.qty),
          updatedAt: currentDateAndTime,
        ));

        if (affected == 0) {
          throw CheckoutException(
            'Stok "${product.name}" tidak mencukupi (sisa ${product.stockQty} ${product.unit})',
          );
        }

        // Tentukan harga satuan efektif:
        // 1. Harga tawar menawar kasir (customPrice)
        // 2. Harga grosir otomatis jika kuantitas >= wholesaleMinQty
        // 3. Harga normal (sellingPrice)
        int effectiveUnitPrice;
        if (line.customPrice != null) {
          if (line.customPrice! < product.purchasePrice) {
            throw CheckoutException(
              'Harga satuan "${product.name}" tidak boleh di bawah harga modal toko!',
            );
          }
          effectiveUnitPrice = line.customPrice!;
        } else if (product.wholesaleMinQty > 0 &&
            product.wholesalePrice > 0 &&
            line.qty >= product.wholesaleMinQty) {
          effectiveUnitPrice = product.wholesalePrice;
        } else {
          effectiveUnitPrice = product.sellingPrice;
        }

        final lineSubtotal = (line.qty * effectiveUnitPrice).round();
        subtotal += lineSubtotal;

        drafts.add((saleId) => SaleItemsCompanion.insert(
              saleId: saleId,
              productId: product.id,
              productName: product.name,
              unit: product.unit,
              unitPrice: effectiveUnitPrice,
              unitCost: product.purchasePrice,
              qty: line.qty,
              subtotal: lineSubtotal,
            ));
      }

      final grandTotal = subtotal + shippingFee;
      if (paid < grandTotal) {
        throw CheckoutException('Uang pembayaran kurang dari total tagihan');
      }

      // Simpan header transaksi ke tabel Sales
      final saleId = await _db.into(_db.sales).insert(
            SalesCompanion.insert(
              customerName: Value(customerName.trim().isEmpty ? 'Umum' : customerName.trim()),
              deliveryMode: Value(deliveryMode),
              deliveryAddress: Value(deliveryAddress),
              deliveryKm: Value(deliveryKm),
              shippingFee: Value(shippingFee),
              subtotal: subtotal,
              total: grandTotal,
              paid: paid,
              change: paid - grandTotal,
              notes: Value(notes),
            ),
          );

      // Buat nomor struk resmi TB Makmur: TBM-YYYYMMDD-XXXX
      final dateCode = DateFormat('yyyyMMdd').format(DateTime.now());
      final receiptNo = 'TBM-$dateCode-${saleId.toString().padLeft(4, '0')}';
      await (_db.update(_db.sales)..where((t) => t.id.equals(saleId)))
          .write(SalesCompanion(receiptNo: Value(receiptNo)));

      // Simpan snapshot detail item transaksi ke tabel SaleItems
      for (final createDraft in drafts) {
        await _db.into(_db.saleItems).insert(createDraft(saleId));
      }

      final sale = await (_db.select(_db.sales)..where((t) => t.id.equals(saleId))).getSingle();
      final items = await (_db.select(_db.saleItems)..where((t) => t.saleId.equals(saleId))).get();

      return CheckoutResult(sale, items);
    });
  }

  /// Stream semua riwayat transaksi terbaru.
  Stream<List<Sale>> watchAllSales({int? limit}) {
    final query = _db.select(_db.sales)
      ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]);
    if (limit != null) {
      query.limit(limit);
    }
    return query.watch();
  }

  /// Stream transaksi hari ini untuk ringkasan dashboard.
  Stream<List<Sale>> watchTodaySales() {
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    return (_db.select(_db.sales)
          ..where((t) => t.createdAt.isBiggerOrEqualValue(startOfDay))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  /// Ambil rincian item dari sebuah transaksi untuk cetak ulang struk.
  Future<List<SaleItem>> getSaleItems(int saleId) {
    return (_db.select(_db.saleItems)..where((t) => t.saleId.equals(saleId)))
        .get();
  }
}
