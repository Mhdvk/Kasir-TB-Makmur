// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ProductsTable extends Products with TableInfo<$ProductsTable, Product> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 120),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
      'unit', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pcs'));
  static const VerificationMeta _sellingPriceMeta =
      const VerificationMeta('sellingPrice');
  @override
  late final GeneratedColumn<int> sellingPrice = GeneratedColumn<int>(
      'selling_price', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _purchasePriceMeta =
      const VerificationMeta('purchasePrice');
  @override
  late final GeneratedColumn<int> purchasePrice = GeneratedColumn<int>(
      'purchase_price', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _stockQtyMeta =
      const VerificationMeta('stockQty');
  @override
  late final GeneratedColumn<double> stockQty = GeneratedColumn<double>(
      'stock_qty', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _minStockMeta =
      const VerificationMeta('minStock');
  @override
  late final GeneratedColumn<double> minStock = GeneratedColumn<double>(
      'min_stock', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(5.0));
  static const VerificationMeta _wholesaleMinQtyMeta =
      const VerificationMeta('wholesaleMinQty');
  @override
  late final GeneratedColumn<double> wholesaleMinQty = GeneratedColumn<double>(
      'wholesale_min_qty', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _wholesalePriceMeta =
      const VerificationMeta('wholesalePrice');
  @override
  late final GeneratedColumn<int> wholesalePrice = GeneratedColumn<int>(
      'wholesale_price', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        unit,
        sellingPrice,
        purchasePrice,
        stockQty,
        minStock,
        wholesaleMinQty,
        wholesalePrice,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'products';
  @override
  VerificationContext validateIntegrity(Insertable<Product> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
          _unitMeta, unit.isAcceptableOrUnknown(data['unit']!, _unitMeta));
    }
    if (data.containsKey('selling_price')) {
      context.handle(
          _sellingPriceMeta,
          sellingPrice.isAcceptableOrUnknown(
              data['selling_price']!, _sellingPriceMeta));
    } else if (isInserting) {
      context.missing(_sellingPriceMeta);
    }
    if (data.containsKey('purchase_price')) {
      context.handle(
          _purchasePriceMeta,
          purchasePrice.isAcceptableOrUnknown(
              data['purchase_price']!, _purchasePriceMeta));
    } else if (isInserting) {
      context.missing(_purchasePriceMeta);
    }
    if (data.containsKey('stock_qty')) {
      context.handle(_stockQtyMeta,
          stockQty.isAcceptableOrUnknown(data['stock_qty']!, _stockQtyMeta));
    }
    if (data.containsKey('min_stock')) {
      context.handle(_minStockMeta,
          minStock.isAcceptableOrUnknown(data['min_stock']!, _minStockMeta));
    }
    if (data.containsKey('wholesale_min_qty')) {
      context.handle(
          _wholesaleMinQtyMeta,
          wholesaleMinQty.isAcceptableOrUnknown(
              data['wholesale_min_qty']!, _wholesaleMinQtyMeta));
    }
    if (data.containsKey('wholesale_price')) {
      context.handle(
          _wholesalePriceMeta,
          wholesalePrice.isAcceptableOrUnknown(
              data['wholesale_price']!, _wholesalePriceMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Product map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Product(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      unit: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}unit'])!,
      sellingPrice: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}selling_price'])!,
      purchasePrice: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}purchase_price'])!,
      stockQty: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}stock_qty'])!,
      minStock: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}min_stock'])!,
      wholesaleMinQty: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}wholesale_min_qty'])!,
      wholesalePrice: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}wholesale_price'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $ProductsTable createAlias(String alias) {
    return $ProductsTable(attachedDatabase, alias);
  }
}

class Product extends DataClass implements Insertable<Product> {
  final int id;
  final String name;
  final String unit;
  final int sellingPrice;
  final int purchasePrice;
  final double stockQty;
  final double minStock;
  final double wholesaleMinQty;
  final int wholesalePrice;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Product(
      {required this.id,
      required this.name,
      required this.unit,
      required this.sellingPrice,
      required this.purchasePrice,
      required this.stockQty,
      required this.minStock,
      required this.wholesaleMinQty,
      required this.wholesalePrice,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['unit'] = Variable<String>(unit);
    map['selling_price'] = Variable<int>(sellingPrice);
    map['purchase_price'] = Variable<int>(purchasePrice);
    map['stock_qty'] = Variable<double>(stockQty);
    map['min_stock'] = Variable<double>(minStock);
    map['wholesale_min_qty'] = Variable<double>(wholesaleMinQty);
    map['wholesale_price'] = Variable<int>(wholesalePrice);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ProductsCompanion toCompanion(bool nullToAbsent) {
    return ProductsCompanion(
      id: Value(id),
      name: Value(name),
      unit: Value(unit),
      sellingPrice: Value(sellingPrice),
      purchasePrice: Value(purchasePrice),
      stockQty: Value(stockQty),
      minStock: Value(minStock),
      wholesaleMinQty: Value(wholesaleMinQty),
      wholesalePrice: Value(wholesalePrice),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Product.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Product(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      unit: serializer.fromJson<String>(json['unit']),
      sellingPrice: serializer.fromJson<int>(json['sellingPrice']),
      purchasePrice: serializer.fromJson<int>(json['purchasePrice']),
      stockQty: serializer.fromJson<double>(json['stockQty']),
      minStock: serializer.fromJson<double>(json['minStock']),
      wholesaleMinQty: serializer.fromJson<double>(json['wholesaleMinQty']),
      wholesalePrice: serializer.fromJson<int>(json['wholesalePrice']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'unit': serializer.toJson<String>(unit),
      'sellingPrice': serializer.toJson<int>(sellingPrice),
      'purchasePrice': serializer.toJson<int>(purchasePrice),
      'stockQty': serializer.toJson<double>(stockQty),
      'minStock': serializer.toJson<double>(minStock),
      'wholesaleMinQty': serializer.toJson<double>(wholesaleMinQty),
      'wholesalePrice': serializer.toJson<int>(wholesalePrice),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Product copyWith(
          {int? id,
          String? name,
          String? unit,
          int? sellingPrice,
          int? purchasePrice,
          double? stockQty,
          double? minStock,
          double? wholesaleMinQty,
          int? wholesalePrice,
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      Product(
        id: id ?? this.id,
        name: name ?? this.name,
        unit: unit ?? this.unit,
        sellingPrice: sellingPrice ?? this.sellingPrice,
        purchasePrice: purchasePrice ?? this.purchasePrice,
        stockQty: stockQty ?? this.stockQty,
        minStock: minStock ?? this.minStock,
        wholesaleMinQty: wholesaleMinQty ?? this.wholesaleMinQty,
        wholesalePrice: wholesalePrice ?? this.wholesalePrice,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  Product copyWithCompanion(ProductsCompanion data) {
    return Product(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      unit: data.unit.present ? data.unit.value : this.unit,
      sellingPrice: data.sellingPrice.present
          ? data.sellingPrice.value
          : this.sellingPrice,
      purchasePrice: data.purchasePrice.present
          ? data.purchasePrice.value
          : this.purchasePrice,
      stockQty: data.stockQty.present ? data.stockQty.value : this.stockQty,
      minStock: data.minStock.present ? data.minStock.value : this.minStock,
      wholesaleMinQty: data.wholesaleMinQty.present
          ? data.wholesaleMinQty.value
          : this.wholesaleMinQty,
      wholesalePrice: data.wholesalePrice.present
          ? data.wholesalePrice.value
          : this.wholesalePrice,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Product(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('unit: $unit, ')
          ..write('sellingPrice: $sellingPrice, ')
          ..write('purchasePrice: $purchasePrice, ')
          ..write('stockQty: $stockQty, ')
          ..write('minStock: $minStock, ')
          ..write('wholesaleMinQty: $wholesaleMinQty, ')
          ..write('wholesalePrice: $wholesalePrice, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      name,
      unit,
      sellingPrice,
      purchasePrice,
      stockQty,
      minStock,
      wholesaleMinQty,
      wholesalePrice,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Product &&
          other.id == this.id &&
          other.name == this.name &&
          other.unit == this.unit &&
          other.sellingPrice == this.sellingPrice &&
          other.purchasePrice == this.purchasePrice &&
          other.stockQty == this.stockQty &&
          other.minStock == this.minStock &&
          other.wholesaleMinQty == this.wholesaleMinQty &&
          other.wholesalePrice == this.wholesalePrice &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ProductsCompanion extends UpdateCompanion<Product> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> unit;
  final Value<int> sellingPrice;
  final Value<int> purchasePrice;
  final Value<double> stockQty;
  final Value<double> minStock;
  final Value<double> wholesaleMinQty;
  final Value<int> wholesalePrice;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ProductsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.unit = const Value.absent(),
    this.sellingPrice = const Value.absent(),
    this.purchasePrice = const Value.absent(),
    this.stockQty = const Value.absent(),
    this.minStock = const Value.absent(),
    this.wholesaleMinQty = const Value.absent(),
    this.wholesalePrice = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ProductsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.unit = const Value.absent(),
    required int sellingPrice,
    required int purchasePrice,
    this.stockQty = const Value.absent(),
    this.minStock = const Value.absent(),
    this.wholesaleMinQty = const Value.absent(),
    this.wholesalePrice = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  })  : name = Value(name),
        sellingPrice = Value(sellingPrice),
        purchasePrice = Value(purchasePrice);
  static Insertable<Product> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? unit,
    Expression<int>? sellingPrice,
    Expression<int>? purchasePrice,
    Expression<double>? stockQty,
    Expression<double>? minStock,
    Expression<double>? wholesaleMinQty,
    Expression<int>? wholesalePrice,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (unit != null) 'unit': unit,
      if (sellingPrice != null) 'selling_price': sellingPrice,
      if (purchasePrice != null) 'purchase_price': purchasePrice,
      if (stockQty != null) 'stock_qty': stockQty,
      if (minStock != null) 'min_stock': minStock,
      if (wholesaleMinQty != null) 'wholesale_min_qty': wholesaleMinQty,
      if (wholesalePrice != null) 'wholesale_price': wholesalePrice,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ProductsCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String>? unit,
      Value<int>? sellingPrice,
      Value<int>? purchasePrice,
      Value<double>? stockQty,
      Value<double>? minStock,
      Value<double>? wholesaleMinQty,
      Value<int>? wholesalePrice,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt}) {
    return ProductsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      unit: unit ?? this.unit,
      sellingPrice: sellingPrice ?? this.sellingPrice,
      purchasePrice: purchasePrice ?? this.purchasePrice,
      stockQty: stockQty ?? this.stockQty,
      minStock: minStock ?? this.minStock,
      wholesaleMinQty: wholesaleMinQty ?? this.wholesaleMinQty,
      wholesalePrice: wholesalePrice ?? this.wholesalePrice,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (sellingPrice.present) {
      map['selling_price'] = Variable<int>(sellingPrice.value);
    }
    if (purchasePrice.present) {
      map['purchase_price'] = Variable<int>(purchasePrice.value);
    }
    if (stockQty.present) {
      map['stock_qty'] = Variable<double>(stockQty.value);
    }
    if (minStock.present) {
      map['min_stock'] = Variable<double>(minStock.value);
    }
    if (wholesaleMinQty.present) {
      map['wholesale_min_qty'] = Variable<double>(wholesaleMinQty.value);
    }
    if (wholesalePrice.present) {
      map['wholesale_price'] = Variable<int>(wholesalePrice.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('unit: $unit, ')
          ..write('sellingPrice: $sellingPrice, ')
          ..write('purchasePrice: $purchasePrice, ')
          ..write('stockQty: $stockQty, ')
          ..write('minStock: $minStock, ')
          ..write('wholesaleMinQty: $wholesaleMinQty, ')
          ..write('wholesalePrice: $wholesalePrice, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $DeliveryConfigsTable extends DeliveryConfigs
    with TableInfo<$DeliveryConfigsTable, DeliveryConfig> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DeliveryConfigsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _tier1MaxKmMeta =
      const VerificationMeta('tier1MaxKm');
  @override
  late final GeneratedColumn<double> tier1MaxKm = GeneratedColumn<double>(
      'tier1_max_km', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(3.0));
  static const VerificationMeta _tier1FeeMeta =
      const VerificationMeta('tier1Fee');
  @override
  late final GeneratedColumn<int> tier1Fee = GeneratedColumn<int>(
      'tier1_fee', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(20000));
  static const VerificationMeta _tier2MaxKmMeta =
      const VerificationMeta('tier2MaxKm');
  @override
  late final GeneratedColumn<double> tier2MaxKm = GeneratedColumn<double>(
      'tier2_max_km', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(5.0));
  static const VerificationMeta _tier2FeeMeta =
      const VerificationMeta('tier2Fee');
  @override
  late final GeneratedColumn<int> tier2Fee = GeneratedColumn<int>(
      'tier2_fee', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(35000));
  static const VerificationMeta _tier3MaxKmMeta =
      const VerificationMeta('tier3MaxKm');
  @override
  late final GeneratedColumn<double> tier3MaxKm = GeneratedColumn<double>(
      'tier3_max_km', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(10.0));
  static const VerificationMeta _tier3FeeMeta =
      const VerificationMeta('tier3Fee');
  @override
  late final GeneratedColumn<int> tier3Fee = GeneratedColumn<int>(
      'tier3_fee', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(55000));
  static const VerificationMeta _extraPerKmMeta =
      const VerificationMeta('extraPerKm');
  @override
  late final GeneratedColumn<int> extraPerKm = GeneratedColumn<int>(
      'extra_per_km', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(5000));
  static const VerificationMeta _freeShippingMinSpendMeta =
      const VerificationMeta('freeShippingMinSpend');
  @override
  late final GeneratedColumn<int> freeShippingMinSpend = GeneratedColumn<int>(
      'free_shipping_min_spend', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1500000));
  static const VerificationMeta _storeAddressMeta =
      const VerificationMeta('storeAddress');
  @override
  late final GeneratedColumn<String> storeAddress = GeneratedColumn<String>(
      'store_address', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('Jl. Raya Sukamaju No. 88'));
  static const VerificationMeta _storeLatMeta =
      const VerificationMeta('storeLat');
  @override
  late final GeneratedColumn<double> storeLat = GeneratedColumn<double>(
      'store_lat', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _storeLngMeta =
      const VerificationMeta('storeLng');
  @override
  late final GeneratedColumn<double> storeLng = GeneratedColumn<double>(
      'store_lng', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        tier1MaxKm,
        tier1Fee,
        tier2MaxKm,
        tier2Fee,
        tier3MaxKm,
        tier3Fee,
        extraPerKm,
        freeShippingMinSpend,
        storeAddress,
        storeLat,
        storeLng,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'delivery_configs';
  @override
  VerificationContext validateIntegrity(Insertable<DeliveryConfig> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('tier1_max_km')) {
      context.handle(
          _tier1MaxKmMeta,
          tier1MaxKm.isAcceptableOrUnknown(
              data['tier1_max_km']!, _tier1MaxKmMeta));
    }
    if (data.containsKey('tier1_fee')) {
      context.handle(_tier1FeeMeta,
          tier1Fee.isAcceptableOrUnknown(data['tier1_fee']!, _tier1FeeMeta));
    }
    if (data.containsKey('tier2_max_km')) {
      context.handle(
          _tier2MaxKmMeta,
          tier2MaxKm.isAcceptableOrUnknown(
              data['tier2_max_km']!, _tier2MaxKmMeta));
    }
    if (data.containsKey('tier2_fee')) {
      context.handle(_tier2FeeMeta,
          tier2Fee.isAcceptableOrUnknown(data['tier2_fee']!, _tier2FeeMeta));
    }
    if (data.containsKey('tier3_max_km')) {
      context.handle(
          _tier3MaxKmMeta,
          tier3MaxKm.isAcceptableOrUnknown(
              data['tier3_max_km']!, _tier3MaxKmMeta));
    }
    if (data.containsKey('tier3_fee')) {
      context.handle(_tier3FeeMeta,
          tier3Fee.isAcceptableOrUnknown(data['tier3_fee']!, _tier3FeeMeta));
    }
    if (data.containsKey('extra_per_km')) {
      context.handle(
          _extraPerKmMeta,
          extraPerKm.isAcceptableOrUnknown(
              data['extra_per_km']!, _extraPerKmMeta));
    }
    if (data.containsKey('free_shipping_min_spend')) {
      context.handle(
          _freeShippingMinSpendMeta,
          freeShippingMinSpend.isAcceptableOrUnknown(
              data['free_shipping_min_spend']!, _freeShippingMinSpendMeta));
    }
    if (data.containsKey('store_address')) {
      context.handle(
          _storeAddressMeta,
          storeAddress.isAcceptableOrUnknown(
              data['store_address']!, _storeAddressMeta));
    }
    if (data.containsKey('store_lat')) {
      context.handle(_storeLatMeta,
          storeLat.isAcceptableOrUnknown(data['store_lat']!, _storeLatMeta));
    }
    if (data.containsKey('store_lng')) {
      context.handle(_storeLngMeta,
          storeLng.isAcceptableOrUnknown(data['store_lng']!, _storeLngMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DeliveryConfig map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DeliveryConfig(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      tier1MaxKm: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}tier1_max_km'])!,
      tier1Fee: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}tier1_fee'])!,
      tier2MaxKm: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}tier2_max_km'])!,
      tier2Fee: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}tier2_fee'])!,
      tier3MaxKm: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}tier3_max_km'])!,
      tier3Fee: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}tier3_fee'])!,
      extraPerKm: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}extra_per_km'])!,
      freeShippingMinSpend: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}free_shipping_min_spend'])!,
      storeAddress: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}store_address'])!,
      storeLat: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}store_lat']),
      storeLng: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}store_lng']),
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $DeliveryConfigsTable createAlias(String alias) {
    return $DeliveryConfigsTable(attachedDatabase, alias);
  }
}

class DeliveryConfig extends DataClass implements Insertable<DeliveryConfig> {
  final int id;
  final double tier1MaxKm;
  final int tier1Fee;
  final double tier2MaxKm;
  final int tier2Fee;
  final double tier3MaxKm;
  final int tier3Fee;
  final int extraPerKm;
  final int freeShippingMinSpend;
  final String storeAddress;
  final double? storeLat;
  final double? storeLng;
  final DateTime updatedAt;
  const DeliveryConfig(
      {required this.id,
      required this.tier1MaxKm,
      required this.tier1Fee,
      required this.tier2MaxKm,
      required this.tier2Fee,
      required this.tier3MaxKm,
      required this.tier3Fee,
      required this.extraPerKm,
      required this.freeShippingMinSpend,
      required this.storeAddress,
      this.storeLat,
      this.storeLng,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['tier1_max_km'] = Variable<double>(tier1MaxKm);
    map['tier1_fee'] = Variable<int>(tier1Fee);
    map['tier2_max_km'] = Variable<double>(tier2MaxKm);
    map['tier2_fee'] = Variable<int>(tier2Fee);
    map['tier3_max_km'] = Variable<double>(tier3MaxKm);
    map['tier3_fee'] = Variable<int>(tier3Fee);
    map['extra_per_km'] = Variable<int>(extraPerKm);
    map['free_shipping_min_spend'] = Variable<int>(freeShippingMinSpend);
    map['store_address'] = Variable<String>(storeAddress);
    if (!nullToAbsent || storeLat != null) {
      map['store_lat'] = Variable<double>(storeLat);
    }
    if (!nullToAbsent || storeLng != null) {
      map['store_lng'] = Variable<double>(storeLng);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  DeliveryConfigsCompanion toCompanion(bool nullToAbsent) {
    return DeliveryConfigsCompanion(
      id: Value(id),
      tier1MaxKm: Value(tier1MaxKm),
      tier1Fee: Value(tier1Fee),
      tier2MaxKm: Value(tier2MaxKm),
      tier2Fee: Value(tier2Fee),
      tier3MaxKm: Value(tier3MaxKm),
      tier3Fee: Value(tier3Fee),
      extraPerKm: Value(extraPerKm),
      freeShippingMinSpend: Value(freeShippingMinSpend),
      storeAddress: Value(storeAddress),
      storeLat: storeLat == null && nullToAbsent
          ? const Value.absent()
          : Value(storeLat),
      storeLng: storeLng == null && nullToAbsent
          ? const Value.absent()
          : Value(storeLng),
      updatedAt: Value(updatedAt),
    );
  }

  factory DeliveryConfig.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DeliveryConfig(
      id: serializer.fromJson<int>(json['id']),
      tier1MaxKm: serializer.fromJson<double>(json['tier1MaxKm']),
      tier1Fee: serializer.fromJson<int>(json['tier1Fee']),
      tier2MaxKm: serializer.fromJson<double>(json['tier2MaxKm']),
      tier2Fee: serializer.fromJson<int>(json['tier2Fee']),
      tier3MaxKm: serializer.fromJson<double>(json['tier3MaxKm']),
      tier3Fee: serializer.fromJson<int>(json['tier3Fee']),
      extraPerKm: serializer.fromJson<int>(json['extraPerKm']),
      freeShippingMinSpend:
          serializer.fromJson<int>(json['freeShippingMinSpend']),
      storeAddress: serializer.fromJson<String>(json['storeAddress']),
      storeLat: serializer.fromJson<double?>(json['storeLat']),
      storeLng: serializer.fromJson<double?>(json['storeLng']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'tier1MaxKm': serializer.toJson<double>(tier1MaxKm),
      'tier1Fee': serializer.toJson<int>(tier1Fee),
      'tier2MaxKm': serializer.toJson<double>(tier2MaxKm),
      'tier2Fee': serializer.toJson<int>(tier2Fee),
      'tier3MaxKm': serializer.toJson<double>(tier3MaxKm),
      'tier3Fee': serializer.toJson<int>(tier3Fee),
      'extraPerKm': serializer.toJson<int>(extraPerKm),
      'freeShippingMinSpend': serializer.toJson<int>(freeShippingMinSpend),
      'storeAddress': serializer.toJson<String>(storeAddress),
      'storeLat': serializer.toJson<double?>(storeLat),
      'storeLng': serializer.toJson<double?>(storeLng),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DeliveryConfig copyWith(
          {int? id,
          double? tier1MaxKm,
          int? tier1Fee,
          double? tier2MaxKm,
          int? tier2Fee,
          double? tier3MaxKm,
          int? tier3Fee,
          int? extraPerKm,
          int? freeShippingMinSpend,
          String? storeAddress,
          Value<double?> storeLat = const Value.absent(),
          Value<double?> storeLng = const Value.absent(),
          DateTime? updatedAt}) =>
      DeliveryConfig(
        id: id ?? this.id,
        tier1MaxKm: tier1MaxKm ?? this.tier1MaxKm,
        tier1Fee: tier1Fee ?? this.tier1Fee,
        tier2MaxKm: tier2MaxKm ?? this.tier2MaxKm,
        tier2Fee: tier2Fee ?? this.tier2Fee,
        tier3MaxKm: tier3MaxKm ?? this.tier3MaxKm,
        tier3Fee: tier3Fee ?? this.tier3Fee,
        extraPerKm: extraPerKm ?? this.extraPerKm,
        freeShippingMinSpend: freeShippingMinSpend ?? this.freeShippingMinSpend,
        storeAddress: storeAddress ?? this.storeAddress,
        storeLat: storeLat.present ? storeLat.value : this.storeLat,
        storeLng: storeLng.present ? storeLng.value : this.storeLng,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  DeliveryConfig copyWithCompanion(DeliveryConfigsCompanion data) {
    return DeliveryConfig(
      id: data.id.present ? data.id.value : this.id,
      tier1MaxKm:
          data.tier1MaxKm.present ? data.tier1MaxKm.value : this.tier1MaxKm,
      tier1Fee: data.tier1Fee.present ? data.tier1Fee.value : this.tier1Fee,
      tier2MaxKm:
          data.tier2MaxKm.present ? data.tier2MaxKm.value : this.tier2MaxKm,
      tier2Fee: data.tier2Fee.present ? data.tier2Fee.value : this.tier2Fee,
      tier3MaxKm:
          data.tier3MaxKm.present ? data.tier3MaxKm.value : this.tier3MaxKm,
      tier3Fee: data.tier3Fee.present ? data.tier3Fee.value : this.tier3Fee,
      extraPerKm:
          data.extraPerKm.present ? data.extraPerKm.value : this.extraPerKm,
      freeShippingMinSpend: data.freeShippingMinSpend.present
          ? data.freeShippingMinSpend.value
          : this.freeShippingMinSpend,
      storeAddress: data.storeAddress.present
          ? data.storeAddress.value
          : this.storeAddress,
      storeLat: data.storeLat.present ? data.storeLat.value : this.storeLat,
      storeLng: data.storeLng.present ? data.storeLng.value : this.storeLng,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DeliveryConfig(')
          ..write('id: $id, ')
          ..write('tier1MaxKm: $tier1MaxKm, ')
          ..write('tier1Fee: $tier1Fee, ')
          ..write('tier2MaxKm: $tier2MaxKm, ')
          ..write('tier2Fee: $tier2Fee, ')
          ..write('tier3MaxKm: $tier3MaxKm, ')
          ..write('tier3Fee: $tier3Fee, ')
          ..write('extraPerKm: $extraPerKm, ')
          ..write('freeShippingMinSpend: $freeShippingMinSpend, ')
          ..write('storeAddress: $storeAddress, ')
          ..write('storeLat: $storeLat, ')
          ..write('storeLng: $storeLng, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      tier1MaxKm,
      tier1Fee,
      tier2MaxKm,
      tier2Fee,
      tier3MaxKm,
      tier3Fee,
      extraPerKm,
      freeShippingMinSpend,
      storeAddress,
      storeLat,
      storeLng,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DeliveryConfig &&
          other.id == this.id &&
          other.tier1MaxKm == this.tier1MaxKm &&
          other.tier1Fee == this.tier1Fee &&
          other.tier2MaxKm == this.tier2MaxKm &&
          other.tier2Fee == this.tier2Fee &&
          other.tier3MaxKm == this.tier3MaxKm &&
          other.tier3Fee == this.tier3Fee &&
          other.extraPerKm == this.extraPerKm &&
          other.freeShippingMinSpend == this.freeShippingMinSpend &&
          other.storeAddress == this.storeAddress &&
          other.storeLat == this.storeLat &&
          other.storeLng == this.storeLng &&
          other.updatedAt == this.updatedAt);
}

class DeliveryConfigsCompanion extends UpdateCompanion<DeliveryConfig> {
  final Value<int> id;
  final Value<double> tier1MaxKm;
  final Value<int> tier1Fee;
  final Value<double> tier2MaxKm;
  final Value<int> tier2Fee;
  final Value<double> tier3MaxKm;
  final Value<int> tier3Fee;
  final Value<int> extraPerKm;
  final Value<int> freeShippingMinSpend;
  final Value<String> storeAddress;
  final Value<double?> storeLat;
  final Value<double?> storeLng;
  final Value<DateTime> updatedAt;
  const DeliveryConfigsCompanion({
    this.id = const Value.absent(),
    this.tier1MaxKm = const Value.absent(),
    this.tier1Fee = const Value.absent(),
    this.tier2MaxKm = const Value.absent(),
    this.tier2Fee = const Value.absent(),
    this.tier3MaxKm = const Value.absent(),
    this.tier3Fee = const Value.absent(),
    this.extraPerKm = const Value.absent(),
    this.freeShippingMinSpend = const Value.absent(),
    this.storeAddress = const Value.absent(),
    this.storeLat = const Value.absent(),
    this.storeLng = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  DeliveryConfigsCompanion.insert({
    this.id = const Value.absent(),
    this.tier1MaxKm = const Value.absent(),
    this.tier1Fee = const Value.absent(),
    this.tier2MaxKm = const Value.absent(),
    this.tier2Fee = const Value.absent(),
    this.tier3MaxKm = const Value.absent(),
    this.tier3Fee = const Value.absent(),
    this.extraPerKm = const Value.absent(),
    this.freeShippingMinSpend = const Value.absent(),
    this.storeAddress = const Value.absent(),
    this.storeLat = const Value.absent(),
    this.storeLng = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  static Insertable<DeliveryConfig> custom({
    Expression<int>? id,
    Expression<double>? tier1MaxKm,
    Expression<int>? tier1Fee,
    Expression<double>? tier2MaxKm,
    Expression<int>? tier2Fee,
    Expression<double>? tier3MaxKm,
    Expression<int>? tier3Fee,
    Expression<int>? extraPerKm,
    Expression<int>? freeShippingMinSpend,
    Expression<String>? storeAddress,
    Expression<double>? storeLat,
    Expression<double>? storeLng,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tier1MaxKm != null) 'tier1_max_km': tier1MaxKm,
      if (tier1Fee != null) 'tier1_fee': tier1Fee,
      if (tier2MaxKm != null) 'tier2_max_km': tier2MaxKm,
      if (tier2Fee != null) 'tier2_fee': tier2Fee,
      if (tier3MaxKm != null) 'tier3_max_km': tier3MaxKm,
      if (tier3Fee != null) 'tier3_fee': tier3Fee,
      if (extraPerKm != null) 'extra_per_km': extraPerKm,
      if (freeShippingMinSpend != null)
        'free_shipping_min_spend': freeShippingMinSpend,
      if (storeAddress != null) 'store_address': storeAddress,
      if (storeLat != null) 'store_lat': storeLat,
      if (storeLng != null) 'store_lng': storeLng,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  DeliveryConfigsCompanion copyWith(
      {Value<int>? id,
      Value<double>? tier1MaxKm,
      Value<int>? tier1Fee,
      Value<double>? tier2MaxKm,
      Value<int>? tier2Fee,
      Value<double>? tier3MaxKm,
      Value<int>? tier3Fee,
      Value<int>? extraPerKm,
      Value<int>? freeShippingMinSpend,
      Value<String>? storeAddress,
      Value<double?>? storeLat,
      Value<double?>? storeLng,
      Value<DateTime>? updatedAt}) {
    return DeliveryConfigsCompanion(
      id: id ?? this.id,
      tier1MaxKm: tier1MaxKm ?? this.tier1MaxKm,
      tier1Fee: tier1Fee ?? this.tier1Fee,
      tier2MaxKm: tier2MaxKm ?? this.tier2MaxKm,
      tier2Fee: tier2Fee ?? this.tier2Fee,
      tier3MaxKm: tier3MaxKm ?? this.tier3MaxKm,
      tier3Fee: tier3Fee ?? this.tier3Fee,
      extraPerKm: extraPerKm ?? this.extraPerKm,
      freeShippingMinSpend: freeShippingMinSpend ?? this.freeShippingMinSpend,
      storeAddress: storeAddress ?? this.storeAddress,
      storeLat: storeLat ?? this.storeLat,
      storeLng: storeLng ?? this.storeLng,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (tier1MaxKm.present) {
      map['tier1_max_km'] = Variable<double>(tier1MaxKm.value);
    }
    if (tier1Fee.present) {
      map['tier1_fee'] = Variable<int>(tier1Fee.value);
    }
    if (tier2MaxKm.present) {
      map['tier2_max_km'] = Variable<double>(tier2MaxKm.value);
    }
    if (tier2Fee.present) {
      map['tier2_fee'] = Variable<int>(tier2Fee.value);
    }
    if (tier3MaxKm.present) {
      map['tier3_max_km'] = Variable<double>(tier3MaxKm.value);
    }
    if (tier3Fee.present) {
      map['tier3_fee'] = Variable<int>(tier3Fee.value);
    }
    if (extraPerKm.present) {
      map['extra_per_km'] = Variable<int>(extraPerKm.value);
    }
    if (freeShippingMinSpend.present) {
      map['free_shipping_min_spend'] =
          Variable<int>(freeShippingMinSpend.value);
    }
    if (storeAddress.present) {
      map['store_address'] = Variable<String>(storeAddress.value);
    }
    if (storeLat.present) {
      map['store_lat'] = Variable<double>(storeLat.value);
    }
    if (storeLng.present) {
      map['store_lng'] = Variable<double>(storeLng.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DeliveryConfigsCompanion(')
          ..write('id: $id, ')
          ..write('tier1MaxKm: $tier1MaxKm, ')
          ..write('tier1Fee: $tier1Fee, ')
          ..write('tier2MaxKm: $tier2MaxKm, ')
          ..write('tier2Fee: $tier2Fee, ')
          ..write('tier3MaxKm: $tier3MaxKm, ')
          ..write('tier3Fee: $tier3Fee, ')
          ..write('extraPerKm: $extraPerKm, ')
          ..write('freeShippingMinSpend: $freeShippingMinSpend, ')
          ..write('storeAddress: $storeAddress, ')
          ..write('storeLat: $storeLat, ')
          ..write('storeLng: $storeLng, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SalesTable extends Sales with TableInfo<$SalesTable, Sale> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SalesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _receiptNoMeta =
      const VerificationMeta('receiptNo');
  @override
  late final GeneratedColumn<String> receiptNo = GeneratedColumn<String>(
      'receipt_no', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _customerNameMeta =
      const VerificationMeta('customerName');
  @override
  late final GeneratedColumn<String> customerName = GeneratedColumn<String>(
      'customer_name', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('Umum'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _deliveryModeMeta =
      const VerificationMeta('deliveryMode');
  @override
  late final GeneratedColumn<String> deliveryMode = GeneratedColumn<String>(
      'delivery_mode', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pickup'));
  static const VerificationMeta _deliveryAddressMeta =
      const VerificationMeta('deliveryAddress');
  @override
  late final GeneratedColumn<String> deliveryAddress = GeneratedColumn<String>(
      'delivery_address', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _deliveryKmMeta =
      const VerificationMeta('deliveryKm');
  @override
  late final GeneratedColumn<double> deliveryKm = GeneratedColumn<double>(
      'delivery_km', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _shippingFeeMeta =
      const VerificationMeta('shippingFee');
  @override
  late final GeneratedColumn<int> shippingFee = GeneratedColumn<int>(
      'shipping_fee', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _subtotalMeta =
      const VerificationMeta('subtotal');
  @override
  late final GeneratedColumn<int> subtotal = GeneratedColumn<int>(
      'subtotal', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _totalMeta = const VerificationMeta('total');
  @override
  late final GeneratedColumn<int> total = GeneratedColumn<int>(
      'total', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _paidMeta = const VerificationMeta('paid');
  @override
  late final GeneratedColumn<int> paid = GeneratedColumn<int>(
      'paid', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _changeMeta = const VerificationMeta('change');
  @override
  late final GeneratedColumn<int> change = GeneratedColumn<int>(
      'change', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        receiptNo,
        customerName,
        createdAt,
        deliveryMode,
        deliveryAddress,
        deliveryKm,
        shippingFee,
        subtotal,
        total,
        paid,
        change,
        notes
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sales';
  @override
  VerificationContext validateIntegrity(Insertable<Sale> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('receipt_no')) {
      context.handle(_receiptNoMeta,
          receiptNo.isAcceptableOrUnknown(data['receipt_no']!, _receiptNoMeta));
    }
    if (data.containsKey('customer_name')) {
      context.handle(
          _customerNameMeta,
          customerName.isAcceptableOrUnknown(
              data['customer_name']!, _customerNameMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('delivery_mode')) {
      context.handle(
          _deliveryModeMeta,
          deliveryMode.isAcceptableOrUnknown(
              data['delivery_mode']!, _deliveryModeMeta));
    }
    if (data.containsKey('delivery_address')) {
      context.handle(
          _deliveryAddressMeta,
          deliveryAddress.isAcceptableOrUnknown(
              data['delivery_address']!, _deliveryAddressMeta));
    }
    if (data.containsKey('delivery_km')) {
      context.handle(
          _deliveryKmMeta,
          deliveryKm.isAcceptableOrUnknown(
              data['delivery_km']!, _deliveryKmMeta));
    }
    if (data.containsKey('shipping_fee')) {
      context.handle(
          _shippingFeeMeta,
          shippingFee.isAcceptableOrUnknown(
              data['shipping_fee']!, _shippingFeeMeta));
    }
    if (data.containsKey('subtotal')) {
      context.handle(_subtotalMeta,
          subtotal.isAcceptableOrUnknown(data['subtotal']!, _subtotalMeta));
    } else if (isInserting) {
      context.missing(_subtotalMeta);
    }
    if (data.containsKey('total')) {
      context.handle(
          _totalMeta, total.isAcceptableOrUnknown(data['total']!, _totalMeta));
    } else if (isInserting) {
      context.missing(_totalMeta);
    }
    if (data.containsKey('paid')) {
      context.handle(
          _paidMeta, paid.isAcceptableOrUnknown(data['paid']!, _paidMeta));
    } else if (isInserting) {
      context.missing(_paidMeta);
    }
    if (data.containsKey('change')) {
      context.handle(_changeMeta,
          change.isAcceptableOrUnknown(data['change']!, _changeMeta));
    } else if (isInserting) {
      context.missing(_changeMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Sale map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Sale(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      receiptNo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}receipt_no'])!,
      customerName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}customer_name'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      deliveryMode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}delivery_mode'])!,
      deliveryAddress: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}delivery_address']),
      deliveryKm: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}delivery_km']),
      shippingFee: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}shipping_fee'])!,
      subtotal: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}subtotal'])!,
      total: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}total'])!,
      paid: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}paid'])!,
      change: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}change'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
    );
  }

  @override
  $SalesTable createAlias(String alias) {
    return $SalesTable(attachedDatabase, alias);
  }
}

class Sale extends DataClass implements Insertable<Sale> {
  final int id;
  final String receiptNo;
  final String customerName;
  final DateTime createdAt;
  final String deliveryMode;
  final String? deliveryAddress;
  final double? deliveryKm;
  final int shippingFee;
  final int subtotal;
  final int total;
  final int paid;
  final int change;
  final String? notes;
  const Sale(
      {required this.id,
      required this.receiptNo,
      required this.customerName,
      required this.createdAt,
      required this.deliveryMode,
      this.deliveryAddress,
      this.deliveryKm,
      required this.shippingFee,
      required this.subtotal,
      required this.total,
      required this.paid,
      required this.change,
      this.notes});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['receipt_no'] = Variable<String>(receiptNo);
    map['customer_name'] = Variable<String>(customerName);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['delivery_mode'] = Variable<String>(deliveryMode);
    if (!nullToAbsent || deliveryAddress != null) {
      map['delivery_address'] = Variable<String>(deliveryAddress);
    }
    if (!nullToAbsent || deliveryKm != null) {
      map['delivery_km'] = Variable<double>(deliveryKm);
    }
    map['shipping_fee'] = Variable<int>(shippingFee);
    map['subtotal'] = Variable<int>(subtotal);
    map['total'] = Variable<int>(total);
    map['paid'] = Variable<int>(paid);
    map['change'] = Variable<int>(change);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  SalesCompanion toCompanion(bool nullToAbsent) {
    return SalesCompanion(
      id: Value(id),
      receiptNo: Value(receiptNo),
      customerName: Value(customerName),
      createdAt: Value(createdAt),
      deliveryMode: Value(deliveryMode),
      deliveryAddress: deliveryAddress == null && nullToAbsent
          ? const Value.absent()
          : Value(deliveryAddress),
      deliveryKm: deliveryKm == null && nullToAbsent
          ? const Value.absent()
          : Value(deliveryKm),
      shippingFee: Value(shippingFee),
      subtotal: Value(subtotal),
      total: Value(total),
      paid: Value(paid),
      change: Value(change),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
    );
  }

  factory Sale.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Sale(
      id: serializer.fromJson<int>(json['id']),
      receiptNo: serializer.fromJson<String>(json['receiptNo']),
      customerName: serializer.fromJson<String>(json['customerName']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      deliveryMode: serializer.fromJson<String>(json['deliveryMode']),
      deliveryAddress: serializer.fromJson<String?>(json['deliveryAddress']),
      deliveryKm: serializer.fromJson<double?>(json['deliveryKm']),
      shippingFee: serializer.fromJson<int>(json['shippingFee']),
      subtotal: serializer.fromJson<int>(json['subtotal']),
      total: serializer.fromJson<int>(json['total']),
      paid: serializer.fromJson<int>(json['paid']),
      change: serializer.fromJson<int>(json['change']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'receiptNo': serializer.toJson<String>(receiptNo),
      'customerName': serializer.toJson<String>(customerName),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'deliveryMode': serializer.toJson<String>(deliveryMode),
      'deliveryAddress': serializer.toJson<String?>(deliveryAddress),
      'deliveryKm': serializer.toJson<double?>(deliveryKm),
      'shippingFee': serializer.toJson<int>(shippingFee),
      'subtotal': serializer.toJson<int>(subtotal),
      'total': serializer.toJson<int>(total),
      'paid': serializer.toJson<int>(paid),
      'change': serializer.toJson<int>(change),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  Sale copyWith(
          {int? id,
          String? receiptNo,
          String? customerName,
          DateTime? createdAt,
          String? deliveryMode,
          Value<String?> deliveryAddress = const Value.absent(),
          Value<double?> deliveryKm = const Value.absent(),
          int? shippingFee,
          int? subtotal,
          int? total,
          int? paid,
          int? change,
          Value<String?> notes = const Value.absent()}) =>
      Sale(
        id: id ?? this.id,
        receiptNo: receiptNo ?? this.receiptNo,
        customerName: customerName ?? this.customerName,
        createdAt: createdAt ?? this.createdAt,
        deliveryMode: deliveryMode ?? this.deliveryMode,
        deliveryAddress: deliveryAddress.present
            ? deliveryAddress.value
            : this.deliveryAddress,
        deliveryKm: deliveryKm.present ? deliveryKm.value : this.deliveryKm,
        shippingFee: shippingFee ?? this.shippingFee,
        subtotal: subtotal ?? this.subtotal,
        total: total ?? this.total,
        paid: paid ?? this.paid,
        change: change ?? this.change,
        notes: notes.present ? notes.value : this.notes,
      );
  Sale copyWithCompanion(SalesCompanion data) {
    return Sale(
      id: data.id.present ? data.id.value : this.id,
      receiptNo: data.receiptNo.present ? data.receiptNo.value : this.receiptNo,
      customerName: data.customerName.present
          ? data.customerName.value
          : this.customerName,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      deliveryMode: data.deliveryMode.present
          ? data.deliveryMode.value
          : this.deliveryMode,
      deliveryAddress: data.deliveryAddress.present
          ? data.deliveryAddress.value
          : this.deliveryAddress,
      deliveryKm:
          data.deliveryKm.present ? data.deliveryKm.value : this.deliveryKm,
      shippingFee:
          data.shippingFee.present ? data.shippingFee.value : this.shippingFee,
      subtotal: data.subtotal.present ? data.subtotal.value : this.subtotal,
      total: data.total.present ? data.total.value : this.total,
      paid: data.paid.present ? data.paid.value : this.paid,
      change: data.change.present ? data.change.value : this.change,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Sale(')
          ..write('id: $id, ')
          ..write('receiptNo: $receiptNo, ')
          ..write('customerName: $customerName, ')
          ..write('createdAt: $createdAt, ')
          ..write('deliveryMode: $deliveryMode, ')
          ..write('deliveryAddress: $deliveryAddress, ')
          ..write('deliveryKm: $deliveryKm, ')
          ..write('shippingFee: $shippingFee, ')
          ..write('subtotal: $subtotal, ')
          ..write('total: $total, ')
          ..write('paid: $paid, ')
          ..write('change: $change, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      receiptNo,
      customerName,
      createdAt,
      deliveryMode,
      deliveryAddress,
      deliveryKm,
      shippingFee,
      subtotal,
      total,
      paid,
      change,
      notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Sale &&
          other.id == this.id &&
          other.receiptNo == this.receiptNo &&
          other.customerName == this.customerName &&
          other.createdAt == this.createdAt &&
          other.deliveryMode == this.deliveryMode &&
          other.deliveryAddress == this.deliveryAddress &&
          other.deliveryKm == this.deliveryKm &&
          other.shippingFee == this.shippingFee &&
          other.subtotal == this.subtotal &&
          other.total == this.total &&
          other.paid == this.paid &&
          other.change == this.change &&
          other.notes == this.notes);
}

class SalesCompanion extends UpdateCompanion<Sale> {
  final Value<int> id;
  final Value<String> receiptNo;
  final Value<String> customerName;
  final Value<DateTime> createdAt;
  final Value<String> deliveryMode;
  final Value<String?> deliveryAddress;
  final Value<double?> deliveryKm;
  final Value<int> shippingFee;
  final Value<int> subtotal;
  final Value<int> total;
  final Value<int> paid;
  final Value<int> change;
  final Value<String?> notes;
  const SalesCompanion({
    this.id = const Value.absent(),
    this.receiptNo = const Value.absent(),
    this.customerName = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.deliveryMode = const Value.absent(),
    this.deliveryAddress = const Value.absent(),
    this.deliveryKm = const Value.absent(),
    this.shippingFee = const Value.absent(),
    this.subtotal = const Value.absent(),
    this.total = const Value.absent(),
    this.paid = const Value.absent(),
    this.change = const Value.absent(),
    this.notes = const Value.absent(),
  });
  SalesCompanion.insert({
    this.id = const Value.absent(),
    this.receiptNo = const Value.absent(),
    this.customerName = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.deliveryMode = const Value.absent(),
    this.deliveryAddress = const Value.absent(),
    this.deliveryKm = const Value.absent(),
    this.shippingFee = const Value.absent(),
    required int subtotal,
    required int total,
    required int paid,
    required int change,
    this.notes = const Value.absent(),
  })  : subtotal = Value(subtotal),
        total = Value(total),
        paid = Value(paid),
        change = Value(change);
  static Insertable<Sale> custom({
    Expression<int>? id,
    Expression<String>? receiptNo,
    Expression<String>? customerName,
    Expression<DateTime>? createdAt,
    Expression<String>? deliveryMode,
    Expression<String>? deliveryAddress,
    Expression<double>? deliveryKm,
    Expression<int>? shippingFee,
    Expression<int>? subtotal,
    Expression<int>? total,
    Expression<int>? paid,
    Expression<int>? change,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (receiptNo != null) 'receipt_no': receiptNo,
      if (customerName != null) 'customer_name': customerName,
      if (createdAt != null) 'created_at': createdAt,
      if (deliveryMode != null) 'delivery_mode': deliveryMode,
      if (deliveryAddress != null) 'delivery_address': deliveryAddress,
      if (deliveryKm != null) 'delivery_km': deliveryKm,
      if (shippingFee != null) 'shipping_fee': shippingFee,
      if (subtotal != null) 'subtotal': subtotal,
      if (total != null) 'total': total,
      if (paid != null) 'paid': paid,
      if (change != null) 'change': change,
      if (notes != null) 'notes': notes,
    });
  }

  SalesCompanion copyWith(
      {Value<int>? id,
      Value<String>? receiptNo,
      Value<String>? customerName,
      Value<DateTime>? createdAt,
      Value<String>? deliveryMode,
      Value<String?>? deliveryAddress,
      Value<double?>? deliveryKm,
      Value<int>? shippingFee,
      Value<int>? subtotal,
      Value<int>? total,
      Value<int>? paid,
      Value<int>? change,
      Value<String?>? notes}) {
    return SalesCompanion(
      id: id ?? this.id,
      receiptNo: receiptNo ?? this.receiptNo,
      customerName: customerName ?? this.customerName,
      createdAt: createdAt ?? this.createdAt,
      deliveryMode: deliveryMode ?? this.deliveryMode,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      deliveryKm: deliveryKm ?? this.deliveryKm,
      shippingFee: shippingFee ?? this.shippingFee,
      subtotal: subtotal ?? this.subtotal,
      total: total ?? this.total,
      paid: paid ?? this.paid,
      change: change ?? this.change,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (receiptNo.present) {
      map['receipt_no'] = Variable<String>(receiptNo.value);
    }
    if (customerName.present) {
      map['customer_name'] = Variable<String>(customerName.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (deliveryMode.present) {
      map['delivery_mode'] = Variable<String>(deliveryMode.value);
    }
    if (deliveryAddress.present) {
      map['delivery_address'] = Variable<String>(deliveryAddress.value);
    }
    if (deliveryKm.present) {
      map['delivery_km'] = Variable<double>(deliveryKm.value);
    }
    if (shippingFee.present) {
      map['shipping_fee'] = Variable<int>(shippingFee.value);
    }
    if (subtotal.present) {
      map['subtotal'] = Variable<int>(subtotal.value);
    }
    if (total.present) {
      map['total'] = Variable<int>(total.value);
    }
    if (paid.present) {
      map['paid'] = Variable<int>(paid.value);
    }
    if (change.present) {
      map['change'] = Variable<int>(change.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SalesCompanion(')
          ..write('id: $id, ')
          ..write('receiptNo: $receiptNo, ')
          ..write('customerName: $customerName, ')
          ..write('createdAt: $createdAt, ')
          ..write('deliveryMode: $deliveryMode, ')
          ..write('deliveryAddress: $deliveryAddress, ')
          ..write('deliveryKm: $deliveryKm, ')
          ..write('shippingFee: $shippingFee, ')
          ..write('subtotal: $subtotal, ')
          ..write('total: $total, ')
          ..write('paid: $paid, ')
          ..write('change: $change, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $SaleItemsTable extends SaleItems
    with TableInfo<$SaleItemsTable, SaleItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SaleItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _saleIdMeta = const VerificationMeta('saleId');
  @override
  late final GeneratedColumn<int> saleId = GeneratedColumn<int>(
      'sale_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES sales (id) ON DELETE CASCADE'));
  static const VerificationMeta _productIdMeta =
      const VerificationMeta('productId');
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
      'product_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _productNameMeta =
      const VerificationMeta('productName');
  @override
  late final GeneratedColumn<String> productName = GeneratedColumn<String>(
      'product_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
      'unit', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _unitPriceMeta =
      const VerificationMeta('unitPrice');
  @override
  late final GeneratedColumn<int> unitPrice = GeneratedColumn<int>(
      'unit_price', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _unitCostMeta =
      const VerificationMeta('unitCost');
  @override
  late final GeneratedColumn<int> unitCost = GeneratedColumn<int>(
      'unit_cost', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<double> qty = GeneratedColumn<double>(
      'qty', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _subtotalMeta =
      const VerificationMeta('subtotal');
  @override
  late final GeneratedColumn<int> subtotal = GeneratedColumn<int>(
      'subtotal', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        saleId,
        productId,
        productName,
        unit,
        unitPrice,
        unitCost,
        qty,
        subtotal
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sale_items';
  @override
  VerificationContext validateIntegrity(Insertable<SaleItem> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sale_id')) {
      context.handle(_saleIdMeta,
          saleId.isAcceptableOrUnknown(data['sale_id']!, _saleIdMeta));
    } else if (isInserting) {
      context.missing(_saleIdMeta);
    }
    if (data.containsKey('product_id')) {
      context.handle(_productIdMeta,
          productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta));
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('product_name')) {
      context.handle(
          _productNameMeta,
          productName.isAcceptableOrUnknown(
              data['product_name']!, _productNameMeta));
    } else if (isInserting) {
      context.missing(_productNameMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
          _unitMeta, unit.isAcceptableOrUnknown(data['unit']!, _unitMeta));
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('unit_price')) {
      context.handle(_unitPriceMeta,
          unitPrice.isAcceptableOrUnknown(data['unit_price']!, _unitPriceMeta));
    } else if (isInserting) {
      context.missing(_unitPriceMeta);
    }
    if (data.containsKey('unit_cost')) {
      context.handle(_unitCostMeta,
          unitCost.isAcceptableOrUnknown(data['unit_cost']!, _unitCostMeta));
    } else if (isInserting) {
      context.missing(_unitCostMeta);
    }
    if (data.containsKey('qty')) {
      context.handle(
          _qtyMeta, qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta));
    } else if (isInserting) {
      context.missing(_qtyMeta);
    }
    if (data.containsKey('subtotal')) {
      context.handle(_subtotalMeta,
          subtotal.isAcceptableOrUnknown(data['subtotal']!, _subtotalMeta));
    } else if (isInserting) {
      context.missing(_subtotalMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SaleItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SaleItem(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      saleId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sale_id'])!,
      productId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}product_id'])!,
      productName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}product_name'])!,
      unit: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}unit'])!,
      unitPrice: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}unit_price'])!,
      unitCost: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}unit_cost'])!,
      qty: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}qty'])!,
      subtotal: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}subtotal'])!,
    );
  }

  @override
  $SaleItemsTable createAlias(String alias) {
    return $SaleItemsTable(attachedDatabase, alias);
  }
}

class SaleItem extends DataClass implements Insertable<SaleItem> {
  final int id;
  final int saleId;
  final int productId;
  final String productName;
  final String unit;
  final int unitPrice;
  final int unitCost;
  final double qty;
  final int subtotal;
  const SaleItem(
      {required this.id,
      required this.saleId,
      required this.productId,
      required this.productName,
      required this.unit,
      required this.unitPrice,
      required this.unitCost,
      required this.qty,
      required this.subtotal});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['sale_id'] = Variable<int>(saleId);
    map['product_id'] = Variable<int>(productId);
    map['product_name'] = Variable<String>(productName);
    map['unit'] = Variable<String>(unit);
    map['unit_price'] = Variable<int>(unitPrice);
    map['unit_cost'] = Variable<int>(unitCost);
    map['qty'] = Variable<double>(qty);
    map['subtotal'] = Variable<int>(subtotal);
    return map;
  }

  SaleItemsCompanion toCompanion(bool nullToAbsent) {
    return SaleItemsCompanion(
      id: Value(id),
      saleId: Value(saleId),
      productId: Value(productId),
      productName: Value(productName),
      unit: Value(unit),
      unitPrice: Value(unitPrice),
      unitCost: Value(unitCost),
      qty: Value(qty),
      subtotal: Value(subtotal),
    );
  }

  factory SaleItem.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SaleItem(
      id: serializer.fromJson<int>(json['id']),
      saleId: serializer.fromJson<int>(json['saleId']),
      productId: serializer.fromJson<int>(json['productId']),
      productName: serializer.fromJson<String>(json['productName']),
      unit: serializer.fromJson<String>(json['unit']),
      unitPrice: serializer.fromJson<int>(json['unitPrice']),
      unitCost: serializer.fromJson<int>(json['unitCost']),
      qty: serializer.fromJson<double>(json['qty']),
      subtotal: serializer.fromJson<int>(json['subtotal']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'saleId': serializer.toJson<int>(saleId),
      'productId': serializer.toJson<int>(productId),
      'productName': serializer.toJson<String>(productName),
      'unit': serializer.toJson<String>(unit),
      'unitPrice': serializer.toJson<int>(unitPrice),
      'unitCost': serializer.toJson<int>(unitCost),
      'qty': serializer.toJson<double>(qty),
      'subtotal': serializer.toJson<int>(subtotal),
    };
  }

  SaleItem copyWith(
          {int? id,
          int? saleId,
          int? productId,
          String? productName,
          String? unit,
          int? unitPrice,
          int? unitCost,
          double? qty,
          int? subtotal}) =>
      SaleItem(
        id: id ?? this.id,
        saleId: saleId ?? this.saleId,
        productId: productId ?? this.productId,
        productName: productName ?? this.productName,
        unit: unit ?? this.unit,
        unitPrice: unitPrice ?? this.unitPrice,
        unitCost: unitCost ?? this.unitCost,
        qty: qty ?? this.qty,
        subtotal: subtotal ?? this.subtotal,
      );
  SaleItem copyWithCompanion(SaleItemsCompanion data) {
    return SaleItem(
      id: data.id.present ? data.id.value : this.id,
      saleId: data.saleId.present ? data.saleId.value : this.saleId,
      productId: data.productId.present ? data.productId.value : this.productId,
      productName:
          data.productName.present ? data.productName.value : this.productName,
      unit: data.unit.present ? data.unit.value : this.unit,
      unitPrice: data.unitPrice.present ? data.unitPrice.value : this.unitPrice,
      unitCost: data.unitCost.present ? data.unitCost.value : this.unitCost,
      qty: data.qty.present ? data.qty.value : this.qty,
      subtotal: data.subtotal.present ? data.subtotal.value : this.subtotal,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SaleItem(')
          ..write('id: $id, ')
          ..write('saleId: $saleId, ')
          ..write('productId: $productId, ')
          ..write('productName: $productName, ')
          ..write('unit: $unit, ')
          ..write('unitPrice: $unitPrice, ')
          ..write('unitCost: $unitCost, ')
          ..write('qty: $qty, ')
          ..write('subtotal: $subtotal')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, saleId, productId, productName, unit,
      unitPrice, unitCost, qty, subtotal);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SaleItem &&
          other.id == this.id &&
          other.saleId == this.saleId &&
          other.productId == this.productId &&
          other.productName == this.productName &&
          other.unit == this.unit &&
          other.unitPrice == this.unitPrice &&
          other.unitCost == this.unitCost &&
          other.qty == this.qty &&
          other.subtotal == this.subtotal);
}

class SaleItemsCompanion extends UpdateCompanion<SaleItem> {
  final Value<int> id;
  final Value<int> saleId;
  final Value<int> productId;
  final Value<String> productName;
  final Value<String> unit;
  final Value<int> unitPrice;
  final Value<int> unitCost;
  final Value<double> qty;
  final Value<int> subtotal;
  const SaleItemsCompanion({
    this.id = const Value.absent(),
    this.saleId = const Value.absent(),
    this.productId = const Value.absent(),
    this.productName = const Value.absent(),
    this.unit = const Value.absent(),
    this.unitPrice = const Value.absent(),
    this.unitCost = const Value.absent(),
    this.qty = const Value.absent(),
    this.subtotal = const Value.absent(),
  });
  SaleItemsCompanion.insert({
    this.id = const Value.absent(),
    required int saleId,
    required int productId,
    required String productName,
    required String unit,
    required int unitPrice,
    required int unitCost,
    required double qty,
    required int subtotal,
  })  : saleId = Value(saleId),
        productId = Value(productId),
        productName = Value(productName),
        unit = Value(unit),
        unitPrice = Value(unitPrice),
        unitCost = Value(unitCost),
        qty = Value(qty),
        subtotal = Value(subtotal);
  static Insertable<SaleItem> custom({
    Expression<int>? id,
    Expression<int>? saleId,
    Expression<int>? productId,
    Expression<String>? productName,
    Expression<String>? unit,
    Expression<int>? unitPrice,
    Expression<int>? unitCost,
    Expression<double>? qty,
    Expression<int>? subtotal,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (saleId != null) 'sale_id': saleId,
      if (productId != null) 'product_id': productId,
      if (productName != null) 'product_name': productName,
      if (unit != null) 'unit': unit,
      if (unitPrice != null) 'unit_price': unitPrice,
      if (unitCost != null) 'unit_cost': unitCost,
      if (qty != null) 'qty': qty,
      if (subtotal != null) 'subtotal': subtotal,
    });
  }

  SaleItemsCompanion copyWith(
      {Value<int>? id,
      Value<int>? saleId,
      Value<int>? productId,
      Value<String>? productName,
      Value<String>? unit,
      Value<int>? unitPrice,
      Value<int>? unitCost,
      Value<double>? qty,
      Value<int>? subtotal}) {
    return SaleItemsCompanion(
      id: id ?? this.id,
      saleId: saleId ?? this.saleId,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      unit: unit ?? this.unit,
      unitPrice: unitPrice ?? this.unitPrice,
      unitCost: unitCost ?? this.unitCost,
      qty: qty ?? this.qty,
      subtotal: subtotal ?? this.subtotal,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (saleId.present) {
      map['sale_id'] = Variable<int>(saleId.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (productName.present) {
      map['product_name'] = Variable<String>(productName.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (unitPrice.present) {
      map['unit_price'] = Variable<int>(unitPrice.value);
    }
    if (unitCost.present) {
      map['unit_cost'] = Variable<int>(unitCost.value);
    }
    if (qty.present) {
      map['qty'] = Variable<double>(qty.value);
    }
    if (subtotal.present) {
      map['subtotal'] = Variable<int>(subtotal.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SaleItemsCompanion(')
          ..write('id: $id, ')
          ..write('saleId: $saleId, ')
          ..write('productId: $productId, ')
          ..write('productName: $productName, ')
          ..write('unit: $unit, ')
          ..write('unitPrice: $unitPrice, ')
          ..write('unitCost: $unitCost, ')
          ..write('qty: $qty, ')
          ..write('subtotal: $subtotal')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProductsTable products = $ProductsTable(this);
  late final $DeliveryConfigsTable deliveryConfigs =
      $DeliveryConfigsTable(this);
  late final $SalesTable sales = $SalesTable(this);
  late final $SaleItemsTable saleItems = $SaleItemsTable(this);
  late final Index idxProductsName = Index(
      'idx_products_name', 'CREATE INDEX idx_products_name ON products (name)');
  late final Index idxSalesCreated = Index('idx_sales_created',
      'CREATE INDEX idx_sales_created ON sales (created_at)');
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        products,
        deliveryConfigs,
        sales,
        saleItems,
        idxProductsName,
        idxSalesCreated
      ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('sales',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('sale_items', kind: UpdateKind.delete),
            ],
          ),
        ],
      );
}

typedef $$ProductsTableCreateCompanionBuilder = ProductsCompanion Function({
  Value<int> id,
  required String name,
  Value<String> unit,
  required int sellingPrice,
  required int purchasePrice,
  Value<double> stockQty,
  Value<double> minStock,
  Value<double> wholesaleMinQty,
  Value<int> wholesalePrice,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});
typedef $$ProductsTableUpdateCompanionBuilder = ProductsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> unit,
  Value<int> sellingPrice,
  Value<int> purchasePrice,
  Value<double> stockQty,
  Value<double> minStock,
  Value<double> wholesaleMinQty,
  Value<int> wholesalePrice,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

class $$ProductsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ProductsTable,
    Product,
    $$ProductsTableFilterComposer,
    $$ProductsTableOrderingComposer,
    $$ProductsTableCreateCompanionBuilder,
    $$ProductsTableUpdateCompanionBuilder> {
  $$ProductsTableTableManager(_$AppDatabase db, $ProductsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$ProductsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$ProductsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> unit = const Value.absent(),
            Value<int> sellingPrice = const Value.absent(),
            Value<int> purchasePrice = const Value.absent(),
            Value<double> stockQty = const Value.absent(),
            Value<double> minStock = const Value.absent(),
            Value<double> wholesaleMinQty = const Value.absent(),
            Value<int> wholesalePrice = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              ProductsCompanion(
            id: id,
            name: name,
            unit: unit,
            sellingPrice: sellingPrice,
            purchasePrice: purchasePrice,
            stockQty: stockQty,
            minStock: minStock,
            wholesaleMinQty: wholesaleMinQty,
            wholesalePrice: wholesalePrice,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            Value<String> unit = const Value.absent(),
            required int sellingPrice,
            required int purchasePrice,
            Value<double> stockQty = const Value.absent(),
            Value<double> minStock = const Value.absent(),
            Value<double> wholesaleMinQty = const Value.absent(),
            Value<int> wholesalePrice = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              ProductsCompanion.insert(
            id: id,
            name: name,
            unit: unit,
            sellingPrice: sellingPrice,
            purchasePrice: purchasePrice,
            stockQty: stockQty,
            minStock: minStock,
            wholesaleMinQty: wholesaleMinQty,
            wholesalePrice: wholesalePrice,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
        ));
}

class $$ProductsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get unit => $state.composableBuilder(
      column: $state.table.unit,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get sellingPrice => $state.composableBuilder(
      column: $state.table.sellingPrice,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get purchasePrice => $state.composableBuilder(
      column: $state.table.purchasePrice,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get stockQty => $state.composableBuilder(
      column: $state.table.stockQty,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get minStock => $state.composableBuilder(
      column: $state.table.minStock,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get wholesaleMinQty => $state.composableBuilder(
      column: $state.table.wholesaleMinQty,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get wholesalePrice => $state.composableBuilder(
      column: $state.table.wholesalePrice,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get updatedAt => $state.composableBuilder(
      column: $state.table.updatedAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$ProductsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get unit => $state.composableBuilder(
      column: $state.table.unit,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get sellingPrice => $state.composableBuilder(
      column: $state.table.sellingPrice,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get purchasePrice => $state.composableBuilder(
      column: $state.table.purchasePrice,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get stockQty => $state.composableBuilder(
      column: $state.table.stockQty,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get minStock => $state.composableBuilder(
      column: $state.table.minStock,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get wholesaleMinQty => $state.composableBuilder(
      column: $state.table.wholesaleMinQty,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get wholesalePrice => $state.composableBuilder(
      column: $state.table.wholesalePrice,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get updatedAt => $state.composableBuilder(
      column: $state.table.updatedAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$DeliveryConfigsTableCreateCompanionBuilder = DeliveryConfigsCompanion
    Function({
  Value<int> id,
  Value<double> tier1MaxKm,
  Value<int> tier1Fee,
  Value<double> tier2MaxKm,
  Value<int> tier2Fee,
  Value<double> tier3MaxKm,
  Value<int> tier3Fee,
  Value<int> extraPerKm,
  Value<int> freeShippingMinSpend,
  Value<String> storeAddress,
  Value<double?> storeLat,
  Value<double?> storeLng,
  Value<DateTime> updatedAt,
});
typedef $$DeliveryConfigsTableUpdateCompanionBuilder = DeliveryConfigsCompanion
    Function({
  Value<int> id,
  Value<double> tier1MaxKm,
  Value<int> tier1Fee,
  Value<double> tier2MaxKm,
  Value<int> tier2Fee,
  Value<double> tier3MaxKm,
  Value<int> tier3Fee,
  Value<int> extraPerKm,
  Value<int> freeShippingMinSpend,
  Value<String> storeAddress,
  Value<double?> storeLat,
  Value<double?> storeLng,
  Value<DateTime> updatedAt,
});

class $$DeliveryConfigsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DeliveryConfigsTable,
    DeliveryConfig,
    $$DeliveryConfigsTableFilterComposer,
    $$DeliveryConfigsTableOrderingComposer,
    $$DeliveryConfigsTableCreateCompanionBuilder,
    $$DeliveryConfigsTableUpdateCompanionBuilder> {
  $$DeliveryConfigsTableTableManager(
      _$AppDatabase db, $DeliveryConfigsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$DeliveryConfigsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$DeliveryConfigsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<double> tier1MaxKm = const Value.absent(),
            Value<int> tier1Fee = const Value.absent(),
            Value<double> tier2MaxKm = const Value.absent(),
            Value<int> tier2Fee = const Value.absent(),
            Value<double> tier3MaxKm = const Value.absent(),
            Value<int> tier3Fee = const Value.absent(),
            Value<int> extraPerKm = const Value.absent(),
            Value<int> freeShippingMinSpend = const Value.absent(),
            Value<String> storeAddress = const Value.absent(),
            Value<double?> storeLat = const Value.absent(),
            Value<double?> storeLng = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              DeliveryConfigsCompanion(
            id: id,
            tier1MaxKm: tier1MaxKm,
            tier1Fee: tier1Fee,
            tier2MaxKm: tier2MaxKm,
            tier2Fee: tier2Fee,
            tier3MaxKm: tier3MaxKm,
            tier3Fee: tier3Fee,
            extraPerKm: extraPerKm,
            freeShippingMinSpend: freeShippingMinSpend,
            storeAddress: storeAddress,
            storeLat: storeLat,
            storeLng: storeLng,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<double> tier1MaxKm = const Value.absent(),
            Value<int> tier1Fee = const Value.absent(),
            Value<double> tier2MaxKm = const Value.absent(),
            Value<int> tier2Fee = const Value.absent(),
            Value<double> tier3MaxKm = const Value.absent(),
            Value<int> tier3Fee = const Value.absent(),
            Value<int> extraPerKm = const Value.absent(),
            Value<int> freeShippingMinSpend = const Value.absent(),
            Value<String> storeAddress = const Value.absent(),
            Value<double?> storeLat = const Value.absent(),
            Value<double?> storeLng = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              DeliveryConfigsCompanion.insert(
            id: id,
            tier1MaxKm: tier1MaxKm,
            tier1Fee: tier1Fee,
            tier2MaxKm: tier2MaxKm,
            tier2Fee: tier2Fee,
            tier3MaxKm: tier3MaxKm,
            tier3Fee: tier3Fee,
            extraPerKm: extraPerKm,
            freeShippingMinSpend: freeShippingMinSpend,
            storeAddress: storeAddress,
            storeLat: storeLat,
            storeLng: storeLng,
            updatedAt: updatedAt,
          ),
        ));
}

class $$DeliveryConfigsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $DeliveryConfigsTable> {
  $$DeliveryConfigsTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get tier1MaxKm => $state.composableBuilder(
      column: $state.table.tier1MaxKm,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get tier1Fee => $state.composableBuilder(
      column: $state.table.tier1Fee,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get tier2MaxKm => $state.composableBuilder(
      column: $state.table.tier2MaxKm,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get tier2Fee => $state.composableBuilder(
      column: $state.table.tier2Fee,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get tier3MaxKm => $state.composableBuilder(
      column: $state.table.tier3MaxKm,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get tier3Fee => $state.composableBuilder(
      column: $state.table.tier3Fee,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get extraPerKm => $state.composableBuilder(
      column: $state.table.extraPerKm,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get freeShippingMinSpend => $state.composableBuilder(
      column: $state.table.freeShippingMinSpend,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get storeAddress => $state.composableBuilder(
      column: $state.table.storeAddress,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get storeLat => $state.composableBuilder(
      column: $state.table.storeLat,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get storeLng => $state.composableBuilder(
      column: $state.table.storeLng,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get updatedAt => $state.composableBuilder(
      column: $state.table.updatedAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$DeliveryConfigsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $DeliveryConfigsTable> {
  $$DeliveryConfigsTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get tier1MaxKm => $state.composableBuilder(
      column: $state.table.tier1MaxKm,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get tier1Fee => $state.composableBuilder(
      column: $state.table.tier1Fee,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get tier2MaxKm => $state.composableBuilder(
      column: $state.table.tier2MaxKm,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get tier2Fee => $state.composableBuilder(
      column: $state.table.tier2Fee,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get tier3MaxKm => $state.composableBuilder(
      column: $state.table.tier3MaxKm,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get tier3Fee => $state.composableBuilder(
      column: $state.table.tier3Fee,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get extraPerKm => $state.composableBuilder(
      column: $state.table.extraPerKm,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get freeShippingMinSpend => $state.composableBuilder(
      column: $state.table.freeShippingMinSpend,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get storeAddress => $state.composableBuilder(
      column: $state.table.storeAddress,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get storeLat => $state.composableBuilder(
      column: $state.table.storeLat,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get storeLng => $state.composableBuilder(
      column: $state.table.storeLng,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get updatedAt => $state.composableBuilder(
      column: $state.table.updatedAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$SalesTableCreateCompanionBuilder = SalesCompanion Function({
  Value<int> id,
  Value<String> receiptNo,
  Value<String> customerName,
  Value<DateTime> createdAt,
  Value<String> deliveryMode,
  Value<String?> deliveryAddress,
  Value<double?> deliveryKm,
  Value<int> shippingFee,
  required int subtotal,
  required int total,
  required int paid,
  required int change,
  Value<String?> notes,
});
typedef $$SalesTableUpdateCompanionBuilder = SalesCompanion Function({
  Value<int> id,
  Value<String> receiptNo,
  Value<String> customerName,
  Value<DateTime> createdAt,
  Value<String> deliveryMode,
  Value<String?> deliveryAddress,
  Value<double?> deliveryKm,
  Value<int> shippingFee,
  Value<int> subtotal,
  Value<int> total,
  Value<int> paid,
  Value<int> change,
  Value<String?> notes,
});

class $$SalesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SalesTable,
    Sale,
    $$SalesTableFilterComposer,
    $$SalesTableOrderingComposer,
    $$SalesTableCreateCompanionBuilder,
    $$SalesTableUpdateCompanionBuilder> {
  $$SalesTableTableManager(_$AppDatabase db, $SalesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$SalesTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$SalesTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> receiptNo = const Value.absent(),
            Value<String> customerName = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<String> deliveryMode = const Value.absent(),
            Value<String?> deliveryAddress = const Value.absent(),
            Value<double?> deliveryKm = const Value.absent(),
            Value<int> shippingFee = const Value.absent(),
            Value<int> subtotal = const Value.absent(),
            Value<int> total = const Value.absent(),
            Value<int> paid = const Value.absent(),
            Value<int> change = const Value.absent(),
            Value<String?> notes = const Value.absent(),
          }) =>
              SalesCompanion(
            id: id,
            receiptNo: receiptNo,
            customerName: customerName,
            createdAt: createdAt,
            deliveryMode: deliveryMode,
            deliveryAddress: deliveryAddress,
            deliveryKm: deliveryKm,
            shippingFee: shippingFee,
            subtotal: subtotal,
            total: total,
            paid: paid,
            change: change,
            notes: notes,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> receiptNo = const Value.absent(),
            Value<String> customerName = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<String> deliveryMode = const Value.absent(),
            Value<String?> deliveryAddress = const Value.absent(),
            Value<double?> deliveryKm = const Value.absent(),
            Value<int> shippingFee = const Value.absent(),
            required int subtotal,
            required int total,
            required int paid,
            required int change,
            Value<String?> notes = const Value.absent(),
          }) =>
              SalesCompanion.insert(
            id: id,
            receiptNo: receiptNo,
            customerName: customerName,
            createdAt: createdAt,
            deliveryMode: deliveryMode,
            deliveryAddress: deliveryAddress,
            deliveryKm: deliveryKm,
            shippingFee: shippingFee,
            subtotal: subtotal,
            total: total,
            paid: paid,
            change: change,
            notes: notes,
          ),
        ));
}

class $$SalesTableFilterComposer
    extends FilterComposer<_$AppDatabase, $SalesTable> {
  $$SalesTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get receiptNo => $state.composableBuilder(
      column: $state.table.receiptNo,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get customerName => $state.composableBuilder(
      column: $state.table.customerName,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get deliveryMode => $state.composableBuilder(
      column: $state.table.deliveryMode,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get deliveryAddress => $state.composableBuilder(
      column: $state.table.deliveryAddress,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get deliveryKm => $state.composableBuilder(
      column: $state.table.deliveryKm,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get shippingFee => $state.composableBuilder(
      column: $state.table.shippingFee,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get subtotal => $state.composableBuilder(
      column: $state.table.subtotal,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get total => $state.composableBuilder(
      column: $state.table.total,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get paid => $state.composableBuilder(
      column: $state.table.paid,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get change => $state.composableBuilder(
      column: $state.table.change,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ComposableFilter saleItemsRefs(
      ComposableFilter Function($$SaleItemsTableFilterComposer f) f) {
    final $$SaleItemsTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $state.db.saleItems,
        getReferencedColumn: (t) => t.saleId,
        builder: (joinBuilder, parentComposers) =>
            $$SaleItemsTableFilterComposer(ComposerState(
                $state.db, $state.db.saleItems, joinBuilder, parentComposers)));
    return f(composer);
  }
}

class $$SalesTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $SalesTable> {
  $$SalesTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get receiptNo => $state.composableBuilder(
      column: $state.table.receiptNo,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get customerName => $state.composableBuilder(
      column: $state.table.customerName,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get deliveryMode => $state.composableBuilder(
      column: $state.table.deliveryMode,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get deliveryAddress => $state.composableBuilder(
      column: $state.table.deliveryAddress,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get deliveryKm => $state.composableBuilder(
      column: $state.table.deliveryKm,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get shippingFee => $state.composableBuilder(
      column: $state.table.shippingFee,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get subtotal => $state.composableBuilder(
      column: $state.table.subtotal,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get total => $state.composableBuilder(
      column: $state.table.total,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get paid => $state.composableBuilder(
      column: $state.table.paid,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get change => $state.composableBuilder(
      column: $state.table.change,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get notes => $state.composableBuilder(
      column: $state.table.notes,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$SaleItemsTableCreateCompanionBuilder = SaleItemsCompanion Function({
  Value<int> id,
  required int saleId,
  required int productId,
  required String productName,
  required String unit,
  required int unitPrice,
  required int unitCost,
  required double qty,
  required int subtotal,
});
typedef $$SaleItemsTableUpdateCompanionBuilder = SaleItemsCompanion Function({
  Value<int> id,
  Value<int> saleId,
  Value<int> productId,
  Value<String> productName,
  Value<String> unit,
  Value<int> unitPrice,
  Value<int> unitCost,
  Value<double> qty,
  Value<int> subtotal,
});

class $$SaleItemsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SaleItemsTable,
    SaleItem,
    $$SaleItemsTableFilterComposer,
    $$SaleItemsTableOrderingComposer,
    $$SaleItemsTableCreateCompanionBuilder,
    $$SaleItemsTableUpdateCompanionBuilder> {
  $$SaleItemsTableTableManager(_$AppDatabase db, $SaleItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$SaleItemsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$SaleItemsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> saleId = const Value.absent(),
            Value<int> productId = const Value.absent(),
            Value<String> productName = const Value.absent(),
            Value<String> unit = const Value.absent(),
            Value<int> unitPrice = const Value.absent(),
            Value<int> unitCost = const Value.absent(),
            Value<double> qty = const Value.absent(),
            Value<int> subtotal = const Value.absent(),
          }) =>
              SaleItemsCompanion(
            id: id,
            saleId: saleId,
            productId: productId,
            productName: productName,
            unit: unit,
            unitPrice: unitPrice,
            unitCost: unitCost,
            qty: qty,
            subtotal: subtotal,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int saleId,
            required int productId,
            required String productName,
            required String unit,
            required int unitPrice,
            required int unitCost,
            required double qty,
            required int subtotal,
          }) =>
              SaleItemsCompanion.insert(
            id: id,
            saleId: saleId,
            productId: productId,
            productName: productName,
            unit: unit,
            unitPrice: unitPrice,
            unitCost: unitCost,
            qty: qty,
            subtotal: subtotal,
          ),
        ));
}

class $$SaleItemsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $SaleItemsTable> {
  $$SaleItemsTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get productId => $state.composableBuilder(
      column: $state.table.productId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get productName => $state.composableBuilder(
      column: $state.table.productName,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get unit => $state.composableBuilder(
      column: $state.table.unit,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get unitPrice => $state.composableBuilder(
      column: $state.table.unitPrice,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get unitCost => $state.composableBuilder(
      column: $state.table.unitCost,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get qty => $state.composableBuilder(
      column: $state.table.qty,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get subtotal => $state.composableBuilder(
      column: $state.table.subtotal,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  $$SalesTableFilterComposer get saleId {
    final $$SalesTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.saleId,
        referencedTable: $state.db.sales,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) => $$SalesTableFilterComposer(
            ComposerState(
                $state.db, $state.db.sales, joinBuilder, parentComposers)));
    return composer;
  }
}

class $$SaleItemsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $SaleItemsTable> {
  $$SaleItemsTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get productId => $state.composableBuilder(
      column: $state.table.productId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get productName => $state.composableBuilder(
      column: $state.table.productName,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get unit => $state.composableBuilder(
      column: $state.table.unit,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get unitPrice => $state.composableBuilder(
      column: $state.table.unitPrice,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get unitCost => $state.composableBuilder(
      column: $state.table.unitCost,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get qty => $state.composableBuilder(
      column: $state.table.qty,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get subtotal => $state.composableBuilder(
      column: $state.table.subtotal,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  $$SalesTableOrderingComposer get saleId {
    final $$SalesTableOrderingComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.saleId,
        referencedTable: $state.db.sales,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) => $$SalesTableOrderingComposer(
            ComposerState(
                $state.db, $state.db.sales, joinBuilder, parentComposers)));
    return composer;
  }
}

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db, _db.products);
  $$DeliveryConfigsTableTableManager get deliveryConfigs =>
      $$DeliveryConfigsTableTableManager(_db, _db.deliveryConfigs);
  $$SalesTableTableManager get sales =>
      $$SalesTableTableManager(_db, _db.sales);
  $$SaleItemsTableTableManager get saleItems =>
      $$SaleItemsTableTableManager(_db, _db.saleItems);
}
