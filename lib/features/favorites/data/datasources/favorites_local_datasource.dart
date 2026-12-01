import 'package:injectable/injectable.dart';
import 'package:zapas/core/database/app_database.dart';

abstract class FavoritesLocalDataSource {
  Future<Set<String>> getFavoriteIds();

  Future<Set<String>> toggleFavorite(String productId);
}

@LazySingleton(as: FavoritesLocalDataSource)
class FavoritesLocalDataSourceImpl implements FavoritesLocalDataSource {
  FavoritesLocalDataSourceImpl(this._db);

  final AppDatabase _db;

  @override
  Future<Set<String>> getFavoriteIds() async {
    final rows = await _db.select(_db.favoriteItemsTable).get();
    return rows.map((row) => row.productId).toSet();
  }

  @override
  Future<Set<String>> toggleFavorite(String productId) async {
    final existing = await (_db.select(_db.favoriteItemsTable)
          ..where((t) => t.productId.equals(productId)))
        .getSingleOrNull();
    if (existing != null) {
      await (_db.delete(_db.favoriteItemsTable)
            ..where((t) => t.productId.equals(productId)))
          .go();
    } else {
      await _db.into(_db.favoriteItemsTable).insert(
            FavoriteItemsTableCompanion.insert(productId: productId),
          );
    }
    return getFavoriteIds();
  }
}
