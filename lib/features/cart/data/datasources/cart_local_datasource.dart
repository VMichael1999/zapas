import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/database/app_database.dart';

class CartItemRecord {
  const CartItemRecord({
    required this.productId,
    required this.colorwayId,
    required this.size,
    required this.quantity,
  });

  final String productId;
  final String colorwayId;
  final int size;
  final int quantity;
}

abstract class CartLocalDataSource {
  Future<List<CartItemRecord>> getItems();

  Future<List<CartItemRecord>> addItem({
    required String productId,
    required String colorwayId,
    required int size,
  });

  Future<List<CartItemRecord>> updateQuantity({
    required String productId,
    required String colorwayId,
    required int size,
    required int delta,
  });

  Future<List<CartItemRecord>> removeItem({
    required String productId,
    required String colorwayId,
    required int size,
  });

  Future<void> clear();
}

@LazySingleton(as: CartLocalDataSource)
class CartLocalDataSourceImpl implements CartLocalDataSource {
  CartLocalDataSourceImpl(this._db);

  final AppDatabase _db;

  @override
  Future<List<CartItemRecord>> getItems() async {
    final rows = await _db.select(_db.cartItemsTable).get();
    return rows
        .map(
          (r) => CartItemRecord(
            productId: r.productId,
            colorwayId: r.colorwayId,
            size: r.size,
            quantity: r.quantity,
          ),
        )
        .toList();
  }

  @override
  Future<List<CartItemRecord>> addItem({
    required String productId,
    required String colorwayId,
    required int size,
  }) async {
    final existing = await (_db.select(_db.cartItemsTable)
          ..where(
            (t) =>
                t.productId.equals(productId) &
                t.colorwayId.equals(colorwayId) &
                t.size.equals(size),
          ))
        .getSingleOrNull();

    if (existing != null) {
      await (_db.update(_db.cartItemsTable)
            ..where(
              (t) =>
                  t.productId.equals(productId) &
                  t.colorwayId.equals(colorwayId) &
                  t.size.equals(size),
            ))
          .write(CartItemsTableCompanion(quantity: Value(existing.quantity + 1)));
    } else {
      await _db.into(_db.cartItemsTable).insert(
            CartItemsTableCompanion.insert(
              productId: productId,
              colorwayId: colorwayId,
              size: size,
              quantity: 1,
            ),
          );
    }
    return getItems();
  }

  @override
  Future<List<CartItemRecord>> updateQuantity({
    required String productId,
    required String colorwayId,
    required int size,
    required int delta,
  }) async {
    final existing = await (_db.select(_db.cartItemsTable)
          ..where(
            (t) =>
                t.productId.equals(productId) &
                t.colorwayId.equals(colorwayId) &
                t.size.equals(size),
          ))
        .getSingleOrNull();

    if (existing == null) return getItems();

    final nextQty = existing.quantity + delta;
    if (nextQty <= 0) {
      await removeItem(
        productId: productId,
        colorwayId: colorwayId,
        size: size,
      );
    } else {
      await (_db.update(_db.cartItemsTable)
            ..where(
              (t) =>
                  t.productId.equals(productId) &
                  t.colorwayId.equals(colorwayId) &
                  t.size.equals(size),
            ))
          .write(CartItemsTableCompanion(quantity: Value(nextQty)));
    }
    return getItems();
  }

  @override
  Future<List<CartItemRecord>> removeItem({
    required String productId,
    required String colorwayId,
    required int size,
  }) async {
    await (_db.delete(_db.cartItemsTable)
          ..where(
            (t) =>
                t.productId.equals(productId) &
                t.colorwayId.equals(colorwayId) &
                t.size.equals(size),
          ))
        .go();
    return getItems();
  }

  @override
  Future<void> clear() async {
    await _db.delete(_db.cartItemsTable).go();
  }
}
