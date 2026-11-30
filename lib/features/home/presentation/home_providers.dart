import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../../inventory/presentation/inventory_providers.dart';

/// Stream transaksi hari ini untuk metrik omzet harian di Beranda
final todaySalesProvider = StreamProvider<List<Sale>>((ref) {
  return ref.watch(checkoutRepositoryProvider).watchTodaySales();
});

/// Stream 5 transaksi terakhir untuk preview di Beranda
final recentSalesProvider = StreamProvider<List<Sale>>((ref) {
  return ref.watch(checkoutRepositoryProvider).watchAllSales(limit: 5);
});

/// Stream semua riwayat transaksi untuk halaman Riwayat Transaksi
final allSalesProvider = StreamProvider<List<Sale>>((ref) {
  return ref.watch(checkoutRepositoryProvider).watchAllSales();
});

/// Stream produk stok menipis
final lowStockProductsProvider = StreamProvider<List<Product>>((ref) {
  return ref.watch(productRepositoryProvider).watchLowStockProducts();
});
