import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../../inventory/presentation/inventory_providers.dart';
import '../../settings/data/delivery_config_repository.dart';

// Provider untuk DeliveryConfigRepository
final deliveryConfigRepositoryProvider = Provider<DeliveryConfigRepository>((ref) {
  return DeliveryConfigRepository(ref.watch(databaseProvider));
});

// Stream konfigurasi tarif toko yang aktif
final deliveryConfigStreamProvider = StreamProvider<DeliveryConfig?>((ref) {
  return ref.watch(deliveryConfigRepositoryProvider).watchDeliveryConfig();
});

/// Item keranjang kasir
class CartItem {
  const CartItem({
    required this.product,
    required this.qty,
    this.customUnitPrice,
  });

  final Product product;
  final double qty;
  final int? customUnitPrice;

  /// Deteksi apakah kuantitas telah memenuhi syarat harga grosir otomatis
  bool get isWholesaleApplied =>
      customUnitPrice == null &&
      product.wholesaleMinQty > 0 &&
      product.wholesalePrice > 0 &&
      qty >= product.wholesaleMinQty;

  /// Harga satuan yang berlaku (custom price > harga grosir > harga normal)
  int get unitPrice {
    if (customUnitPrice != null) return customUnitPrice!;
    if (isWholesaleApplied) return product.wholesalePrice;
    return product.sellingPrice;
  }

  int get subtotal => (qty * unitPrice).round();

  CartItem copyWith({
    Product? product,
    double? qty,
    int? Function()? customUnitPrice,
  }) {
    return CartItem(
      product: product ?? this.product,
      qty: qty ?? this.qty,
      customUnitPrice: customUnitPrice != null
          ? customUnitPrice()
          : this.customUnitPrice,
    );
  }
}

/// State keranjang kasir
class CartState {
  const CartState({
    this.items = const [],
    this.customerName = 'Umum',
    this.deliveryMode = 'pickup', // 'pickup' atau 'delivery'
    this.distanceKm = 0.0,
    this.deliveryAddress = '',
    this.notes = '',
    this.manualShippingFee,
  });

  final List<CartItem> items;
  final String customerName;
  final String deliveryMode;
  final double distanceKm;
  final String deliveryAddress;
  final String notes;
  final int? manualShippingFee;

  bool get isDelivery => deliveryMode == 'delivery';

  int get subtotalItems =>
      items.fold(0, (sum, item) => sum + item.subtotal);

  double get totalItemsCount =>
      items.fold(0.0, (sum, item) => sum + item.qty);

  int calculateShippingFee(DeliveryConfig? config) {
    if (!isDelivery) return 0;
    if (manualShippingFee != null) return manualShippingFee!;
    if (config == null) return 0;

    return DeliveryConfigRepository.calculateFee(
      distanceKm: distanceKm,
      subtotalItems: subtotalItems,
      config: config,
    );
  }

  int grandTotal(DeliveryConfig? config) {
    return subtotalItems + calculateShippingFee(config);
  }

  CartState copyWith({
    List<CartItem>? items,
    String? customerName,
    String? deliveryMode,
    double? distanceKm,
    String? deliveryAddress,
    String? notes,
    int? Function()? manualShippingFee,
  }) {
    return CartState(
      items: items ?? this.items,
      customerName: customerName ?? this.customerName,
      deliveryMode: deliveryMode ?? this.deliveryMode,
      distanceKm: distanceKm ?? this.distanceKm,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      notes: notes ?? this.notes,
      manualShippingFee: manualShippingFee != null
          ? manualShippingFee()
          : this.manualShippingFee,
    );
  }
}

class CartNotifier extends StateNotifier<CartState> {
  CartNotifier() : super(const CartState());

  /// Tambah item ke keranjang atau tambah qty jika sudah ada
  void addProduct(Product product, [double qty = 1.0]) {
    final existingIndex =
        state.items.indexWhere((item) => item.product.id == product.id);

    if (existingIndex >= 0) {
      final existing = state.items[existingIndex];
      final newQty = existing.qty + qty;
      final updatedList = List<CartItem>.from(state.items);
      updatedList[existingIndex] = existing.copyWith(qty: newQty);
      state = state.copyWith(items: updatedList);
    } else {
      state = state.copyWith(
        items: [...state.items, CartItem(product: product, qty: qty)],
      );
    }
  }

  /// Ubah kuantitas item tertentu
  void updateQty(int productId, double newQty) {
    if (newQty <= 0) {
      removeItem(productId);
      return;
    }
    final updatedList = state.items.map((item) {
      if (item.product.id == productId) {
        return item.copyWith(qty: newQty);
      }
      return item;
    }).toList();
    state = state.copyWith(items: updatedList);
  }

  /// Ubah harga satuan khusus tawar-menawar (null untuk kembali ke harga standar/grosir)
  void updateCustomPrice(int productId, int? price) {
    final updatedList = state.items.map((item) {
      if (item.product.id == productId) {
        return item.copyWith(customUnitPrice: () => price);
      }
      return item;
    }).toList();
    state = state.copyWith(items: updatedList);
  }

  /// Hapus item dari keranjang
  void removeItem(int productId) {
    state = state.copyWith(
      items: state.items.where((i) => i.product.id != productId).toList(),
    );
  }

  /// Ubah nama pelanggan
  void setCustomerName(String name) {
    state = state.copyWith(customerName: name.trim().isEmpty ? 'Umum' : name.trim());
  }

  /// Ganti mode pengiriman ('pickup' / 'delivery')
  void setDeliveryMode(String mode) {
    state = state.copyWith(deliveryMode: mode);
  }

  /// Ubah jarak pengiriman (km)
  void setDistanceKm(double km) {
    state = state.copyWith(distanceKm: km);
  }

  /// Ubah alamat pengiriman
  void setDeliveryAddress(String address) {
    state = state.copyWith(deliveryAddress: address);
  }

  /// Ubah catatan pesanan/sopir
  void setNotes(String notes) {
    state = state.copyWith(notes: notes);
  }

  /// Override tarif ongkir manual
  void setManualShippingFee(int? fee) {
    state = state.copyWith(manualShippingFee: () => fee);
  }

  /// Bersihkan keranjang
  void clear() {
    state = const CartState();
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, CartState>((ref) {
  return CartNotifier();
});
