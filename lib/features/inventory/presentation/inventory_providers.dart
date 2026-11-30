import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../../pos/data/checkout_repository.dart';
import '../data/product_repository.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final productRepositoryProvider =
    Provider((ref) => ProductRepository(ref.watch(databaseProvider)));

final checkoutRepositoryProvider =
    Provider((ref) => CheckoutRepository(ref.watch(databaseProvider)));

class SearchQuery extends Notifier<String> {
  @override
  String build() => '';
  void set(String v) => state = v;
}

final searchQueryProvider = NotifierProvider<SearchQuery, String>(SearchQuery.new);

final productsProvider = StreamProvider<List<Product>>((ref) => ref
    .watch(productRepositoryProvider)
    .watchProducts(ref.watch(searchQueryProvider)));
