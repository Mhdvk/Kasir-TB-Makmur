import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_toko/core/database/app_database.dart';
import 'package:pos_toko/features/inventory/data/product_repository.dart';
import 'package:pos_toko/features/inventory/presentation/inventory_providers.dart';
import 'package:pos_toko/features/inventory/presentation/inventory_screen.dart';
import 'package:pos_toko/features/inventory/presentation/product_form_screen.dart';

void main() {
  late AppDatabase db;
  late ProductRepository productRepo;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    productRepo = ProductRepository(db);
    await db.customSelect('SELECT 1').get();
  });

  tearDown(() async {
    await db.close();
  });

  Widget createTestWidget(Widget child) {
    return ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(db),
        productRepositoryProvider.overrideWithValue(productRepo),
      ],
      child: MaterialApp(
        home: Scaffold(body: child),
      ),
    );
  }

  testWidgets('ProductCard menampilkan informasi material, harga modal rahasia, dan opsi kebab', (tester) async {
    final product = (await db.select(db.products).get()).first;

    await tester.pumpWidget(createTestWidget(ProductCard(product: product)));
    await tester.pumpAndSettle();

    // Verifikasi nama dan harga
    expect(find.text(product.name), findsOneWidget);
    expect(find.textContaining('Modal:'), findsOneWidget);

    // Buka kebab menu
    final kebabBtn = find.byIcon(Icons.more_vert);
    expect(kebabBtn, findsOneWidget);

    await tester.tap(kebabBtn);
    await tester.pumpAndSettle();

    // Verifikasi menu Edit dan Hapus tampil
    expect(find.text('Edit Produk'), findsOneWidget);
    expect(find.text('Hapus Produk'), findsOneWidget);
  });

  testWidgets('ProductFormScreen dapat menambah produk baru', (tester) async {
    await tester.pumpWidget(createTestWidget(const ProductFormScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Tambah Produk Baru'), findsOneWidget);

    // Isi formulir
    final nameField = find.byType(TextFormField).at(0);
    final sellField = find.byType(TextFormField).at(2);
    final buyField = find.byType(TextFormField).at(3);
    final stockField = find.byType(TextFormField).at(4);

    await tester.enterText(nameField, 'Besi Beton 10mm');
    await tester.enterText(sellField, '75000');
    await tester.enterText(buyField, '68000');
    await tester.enterText(stockField, '50');

    // Scroll dan tap tombol Simpan
    final saveButton = find.byType(FilledButton);
    await tester.dragUntilVisible(saveButton, find.byType(ListView), const Offset(0, -100));
    await tester.pumpAndSettle();

    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    // Verifikasi produk masuk ke database
    final products = await db.select(db.products).get();
    expect(
      products.any((p) => p.name == 'Besi Beton 10mm' && p.sellingPrice == 75000),
      isTrue,
    );
  });

  testWidgets('ProductFormScreen dapat mengedit harga jual dan beli barang yang ada', (tester) async {
    final existing = await (db.select(db.products)..where((t) => t.id.equals(1))).getSingle();

    await tester.pumpWidget(createTestWidget(ProductFormScreen(product: existing)));
    await tester.pumpAndSettle();

    expect(find.text('Edit Produk'), findsOneWidget);

    // Ganti harga jual dan modal
    final sellField = find.byType(TextFormField).at(2);
    final buyField = find.byType(TextFormField).at(3);

    await tester.enterText(sellField, '62000');
    await tester.enterText(buyField, '55000');

    final saveButton = find.byType(FilledButton);
    await tester.dragUntilVisible(saveButton, find.byType(ListView), const Offset(0, -100));
    await tester.pumpAndSettle();

    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    // Verifikasi harga di DB berubah
    final updated = await (db.select(db.products)..where((t) => t.id.equals(1))).getSingle();
    expect(updated.sellingPrice, equals(62000));
    expect(updated.purchasePrice, equals(55000));
  });
}
