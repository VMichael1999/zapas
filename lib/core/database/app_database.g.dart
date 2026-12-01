// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CartItemsTableTable extends CartItemsTable
    with TableInfo<$CartItemsTableTable, CartItemsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CartItemsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<String> productId = GeneratedColumn<String>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorwayIdMeta = const VerificationMeta(
    'colorwayId',
  );
  @override
  late final GeneratedColumn<String> colorwayId = GeneratedColumn<String>(
    'colorway_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sizeMeta = const VerificationMeta('size');
  @override
  late final GeneratedColumn<int> size = GeneratedColumn<int>(
    'size',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [productId, colorwayId, size, quantity];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cart_items_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<CartItemsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('colorway_id')) {
      context.handle(
        _colorwayIdMeta,
        colorwayId.isAcceptableOrUnknown(data['colorway_id']!, _colorwayIdMeta),
      );
    } else if (isInserting) {
      context.missing(_colorwayIdMeta);
    }
    if (data.containsKey('size')) {
      context.handle(
        _sizeMeta,
        size.isAcceptableOrUnknown(data['size']!, _sizeMeta),
      );
    } else if (isInserting) {
      context.missing(_sizeMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {productId, colorwayId, size};
  @override
  CartItemsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CartItemsTableData(
      productId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}product_id'],
          )!,
      colorwayId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}colorway_id'],
          )!,
      size:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}size'],
          )!,
      quantity:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}quantity'],
          )!,
    );
  }

  @override
  $CartItemsTableTable createAlias(String alias) {
    return $CartItemsTableTable(attachedDatabase, alias);
  }
}

class CartItemsTableData extends DataClass
    implements Insertable<CartItemsTableData> {
  final String productId;
  final String colorwayId;
  final int size;
  final int quantity;
  const CartItemsTableData({
    required this.productId,
    required this.colorwayId,
    required this.size,
    required this.quantity,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['product_id'] = Variable<String>(productId);
    map['colorway_id'] = Variable<String>(colorwayId);
    map['size'] = Variable<int>(size);
    map['quantity'] = Variable<int>(quantity);
    return map;
  }

  CartItemsTableCompanion toCompanion(bool nullToAbsent) {
    return CartItemsTableCompanion(
      productId: Value(productId),
      colorwayId: Value(colorwayId),
      size: Value(size),
      quantity: Value(quantity),
    );
  }

  factory CartItemsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CartItemsTableData(
      productId: serializer.fromJson<String>(json['productId']),
      colorwayId: serializer.fromJson<String>(json['colorwayId']),
      size: serializer.fromJson<int>(json['size']),
      quantity: serializer.fromJson<int>(json['quantity']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'productId': serializer.toJson<String>(productId),
      'colorwayId': serializer.toJson<String>(colorwayId),
      'size': serializer.toJson<int>(size),
      'quantity': serializer.toJson<int>(quantity),
    };
  }

  CartItemsTableData copyWith({
    String? productId,
    String? colorwayId,
    int? size,
    int? quantity,
  }) => CartItemsTableData(
    productId: productId ?? this.productId,
    colorwayId: colorwayId ?? this.colorwayId,
    size: size ?? this.size,
    quantity: quantity ?? this.quantity,
  );
  CartItemsTableData copyWithCompanion(CartItemsTableCompanion data) {
    return CartItemsTableData(
      productId: data.productId.present ? data.productId.value : this.productId,
      colorwayId:
          data.colorwayId.present ? data.colorwayId.value : this.colorwayId,
      size: data.size.present ? data.size.value : this.size,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CartItemsTableData(')
          ..write('productId: $productId, ')
          ..write('colorwayId: $colorwayId, ')
          ..write('size: $size, ')
          ..write('quantity: $quantity')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(productId, colorwayId, size, quantity);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CartItemsTableData &&
          other.productId == this.productId &&
          other.colorwayId == this.colorwayId &&
          other.size == this.size &&
          other.quantity == this.quantity);
}

class CartItemsTableCompanion extends UpdateCompanion<CartItemsTableData> {
  final Value<String> productId;
  final Value<String> colorwayId;
  final Value<int> size;
  final Value<int> quantity;
  final Value<int> rowid;
  const CartItemsTableCompanion({
    this.productId = const Value.absent(),
    this.colorwayId = const Value.absent(),
    this.size = const Value.absent(),
    this.quantity = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CartItemsTableCompanion.insert({
    required String productId,
    required String colorwayId,
    required int size,
    required int quantity,
    this.rowid = const Value.absent(),
  }) : productId = Value(productId),
       colorwayId = Value(colorwayId),
       size = Value(size),
       quantity = Value(quantity);
  static Insertable<CartItemsTableData> custom({
    Expression<String>? productId,
    Expression<String>? colorwayId,
    Expression<int>? size,
    Expression<int>? quantity,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (productId != null) 'product_id': productId,
      if (colorwayId != null) 'colorway_id': colorwayId,
      if (size != null) 'size': size,
      if (quantity != null) 'quantity': quantity,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CartItemsTableCompanion copyWith({
    Value<String>? productId,
    Value<String>? colorwayId,
    Value<int>? size,
    Value<int>? quantity,
    Value<int>? rowid,
  }) {
    return CartItemsTableCompanion(
      productId: productId ?? this.productId,
      colorwayId: colorwayId ?? this.colorwayId,
      size: size ?? this.size,
      quantity: quantity ?? this.quantity,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (colorwayId.present) {
      map['colorway_id'] = Variable<String>(colorwayId.value);
    }
    if (size.present) {
      map['size'] = Variable<int>(size.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CartItemsTableCompanion(')
          ..write('productId: $productId, ')
          ..write('colorwayId: $colorwayId, ')
          ..write('size: $size, ')
          ..write('quantity: $quantity, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FavoriteItemsTableTable extends FavoriteItemsTable
    with TableInfo<$FavoriteItemsTableTable, FavoriteItemsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoriteItemsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<String> productId = GeneratedColumn<String>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [productId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorite_items_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<FavoriteItemsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {productId};
  @override
  FavoriteItemsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FavoriteItemsTableData(
      productId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}product_id'],
          )!,
    );
  }

  @override
  $FavoriteItemsTableTable createAlias(String alias) {
    return $FavoriteItemsTableTable(attachedDatabase, alias);
  }
}

class FavoriteItemsTableData extends DataClass
    implements Insertable<FavoriteItemsTableData> {
  final String productId;
  const FavoriteItemsTableData({required this.productId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['product_id'] = Variable<String>(productId);
    return map;
  }

  FavoriteItemsTableCompanion toCompanion(bool nullToAbsent) {
    return FavoriteItemsTableCompanion(productId: Value(productId));
  }

  factory FavoriteItemsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FavoriteItemsTableData(
      productId: serializer.fromJson<String>(json['productId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{'productId': serializer.toJson<String>(productId)};
  }

  FavoriteItemsTableData copyWith({String? productId}) =>
      FavoriteItemsTableData(productId: productId ?? this.productId);
  FavoriteItemsTableData copyWithCompanion(FavoriteItemsTableCompanion data) {
    return FavoriteItemsTableData(
      productId: data.productId.present ? data.productId.value : this.productId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteItemsTableData(')
          ..write('productId: $productId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => productId.hashCode;
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FavoriteItemsTableData && other.productId == this.productId);
}

class FavoriteItemsTableCompanion
    extends UpdateCompanion<FavoriteItemsTableData> {
  final Value<String> productId;
  final Value<int> rowid;
  const FavoriteItemsTableCompanion({
    this.productId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FavoriteItemsTableCompanion.insert({
    required String productId,
    this.rowid = const Value.absent(),
  }) : productId = Value(productId);
  static Insertable<FavoriteItemsTableData> custom({
    Expression<String>? productId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (productId != null) 'product_id': productId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FavoriteItemsTableCompanion copyWith({
    Value<String>? productId,
    Value<int>? rowid,
  }) {
    return FavoriteItemsTableCompanion(
      productId: productId ?? this.productId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteItemsTableCompanion(')
          ..write('productId: $productId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CartItemsTableTable cartItemsTable = $CartItemsTableTable(this);
  late final $FavoriteItemsTableTable favoriteItemsTable =
      $FavoriteItemsTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    cartItemsTable,
    favoriteItemsTable,
  ];
}

typedef $$CartItemsTableTableCreateCompanionBuilder =
    CartItemsTableCompanion Function({
      required String productId,
      required String colorwayId,
      required int size,
      required int quantity,
      Value<int> rowid,
    });
typedef $$CartItemsTableTableUpdateCompanionBuilder =
    CartItemsTableCompanion Function({
      Value<String> productId,
      Value<String> colorwayId,
      Value<int> size,
      Value<int> quantity,
      Value<int> rowid,
    });

class $$CartItemsTableTableFilterComposer
    extends Composer<_$AppDatabase, $CartItemsTableTable> {
  $$CartItemsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorwayId => $composableBuilder(
    column: $table.colorwayId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get size => $composableBuilder(
    column: $table.size,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CartItemsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CartItemsTableTable> {
  $$CartItemsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorwayId => $composableBuilder(
    column: $table.colorwayId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get size => $composableBuilder(
    column: $table.size,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CartItemsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CartItemsTableTable> {
  $$CartItemsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get productId =>
      $composableBuilder(column: $table.productId, builder: (column) => column);

  GeneratedColumn<String> get colorwayId => $composableBuilder(
    column: $table.colorwayId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get size =>
      $composableBuilder(column: $table.size, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);
}

class $$CartItemsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CartItemsTableTable,
          CartItemsTableData,
          $$CartItemsTableTableFilterComposer,
          $$CartItemsTableTableOrderingComposer,
          $$CartItemsTableTableAnnotationComposer,
          $$CartItemsTableTableCreateCompanionBuilder,
          $$CartItemsTableTableUpdateCompanionBuilder,
          (
            CartItemsTableData,
            BaseReferences<
              _$AppDatabase,
              $CartItemsTableTable,
              CartItemsTableData
            >,
          ),
          CartItemsTableData,
          PrefetchHooks Function()
        > {
  $$CartItemsTableTableTableManager(
    _$AppDatabase db,
    $CartItemsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$CartItemsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () =>
                  $$CartItemsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$CartItemsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> productId = const Value.absent(),
                Value<String> colorwayId = const Value.absent(),
                Value<int> size = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CartItemsTableCompanion(
                productId: productId,
                colorwayId: colorwayId,
                size: size,
                quantity: quantity,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String productId,
                required String colorwayId,
                required int size,
                required int quantity,
                Value<int> rowid = const Value.absent(),
              }) => CartItemsTableCompanion.insert(
                productId: productId,
                colorwayId: colorwayId,
                size: size,
                quantity: quantity,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CartItemsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CartItemsTableTable,
      CartItemsTableData,
      $$CartItemsTableTableFilterComposer,
      $$CartItemsTableTableOrderingComposer,
      $$CartItemsTableTableAnnotationComposer,
      $$CartItemsTableTableCreateCompanionBuilder,
      $$CartItemsTableTableUpdateCompanionBuilder,
      (
        CartItemsTableData,
        BaseReferences<_$AppDatabase, $CartItemsTableTable, CartItemsTableData>,
      ),
      CartItemsTableData,
      PrefetchHooks Function()
    >;
typedef $$FavoriteItemsTableTableCreateCompanionBuilder =
    FavoriteItemsTableCompanion Function({
      required String productId,
      Value<int> rowid,
    });
typedef $$FavoriteItemsTableTableUpdateCompanionBuilder =
    FavoriteItemsTableCompanion Function({
      Value<String> productId,
      Value<int> rowid,
    });

class $$FavoriteItemsTableTableFilterComposer
    extends Composer<_$AppDatabase, $FavoriteItemsTableTable> {
  $$FavoriteItemsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FavoriteItemsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FavoriteItemsTableTable> {
  $$FavoriteItemsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FavoriteItemsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavoriteItemsTableTable> {
  $$FavoriteItemsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get productId =>
      $composableBuilder(column: $table.productId, builder: (column) => column);
}

class $$FavoriteItemsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FavoriteItemsTableTable,
          FavoriteItemsTableData,
          $$FavoriteItemsTableTableFilterComposer,
          $$FavoriteItemsTableTableOrderingComposer,
          $$FavoriteItemsTableTableAnnotationComposer,
          $$FavoriteItemsTableTableCreateCompanionBuilder,
          $$FavoriteItemsTableTableUpdateCompanionBuilder,
          (
            FavoriteItemsTableData,
            BaseReferences<
              _$AppDatabase,
              $FavoriteItemsTableTable,
              FavoriteItemsTableData
            >,
          ),
          FavoriteItemsTableData,
          PrefetchHooks Function()
        > {
  $$FavoriteItemsTableTableTableManager(
    _$AppDatabase db,
    $FavoriteItemsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$FavoriteItemsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$FavoriteItemsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$FavoriteItemsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> productId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FavoriteItemsTableCompanion(
                productId: productId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String productId,
                Value<int> rowid = const Value.absent(),
              }) => FavoriteItemsTableCompanion.insert(
                productId: productId,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FavoriteItemsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FavoriteItemsTableTable,
      FavoriteItemsTableData,
      $$FavoriteItemsTableTableFilterComposer,
      $$FavoriteItemsTableTableOrderingComposer,
      $$FavoriteItemsTableTableAnnotationComposer,
      $$FavoriteItemsTableTableCreateCompanionBuilder,
      $$FavoriteItemsTableTableUpdateCompanionBuilder,
      (
        FavoriteItemsTableData,
        BaseReferences<
          _$AppDatabase,
          $FavoriteItemsTableTable,
          FavoriteItemsTableData
        >,
      ),
      FavoriteItemsTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CartItemsTableTableTableManager get cartItemsTable =>
      $$CartItemsTableTableTableManager(_db, _db.cartItemsTable);
  $$FavoriteItemsTableTableTableManager get favoriteItemsTable =>
      $$FavoriteItemsTableTableTableManager(_db, _db.favoriteItemsTable);
}
