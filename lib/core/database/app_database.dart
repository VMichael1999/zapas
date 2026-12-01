import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class CartItemsTable extends Table {
  TextColumn get productId => text()();
  TextColumn get colorwayId => text()();
  IntColumn get size => integer()();
  IntColumn get quantity => integer()();

  @override
  Set<Column<Object>> get primaryKey => {productId, colorwayId, size};
}

class FavoriteItemsTable extends Table {
  TextColumn get productId => text()();

  @override
  Set<Column<Object>> get primaryKey => {productId};
}

@DriftDatabase(tables: [CartItemsTable, FavoriteItemsTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _seedDefaultFavorites();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await delete(favoriteItemsTable).go();
            await delete(cartItemsTable).go();
            await _seedDefaultFavorites();
          }
        },
      );

  Future<void> _seedDefaultFavorites() async {
    await batch((b) {
      b.insertAllOnConflictUpdate(favoriteItemsTable, [
        FavoriteItemsTableCompanion.insert(productId: 'jordan_4'),
        FavoriteItemsTableCompanion.insert(productId: 'nike_dunk_low'),
        FavoriteItemsTableCompanion.insert(productId: 'nb_990v6'),
      ]);
    });
  }

  static QueryExecutor _openConnection() {
    return LazyDatabase(() async {
      final dbFolder = await getApplicationDocumentsDirectory();
      final file = File(p.join(dbFolder.path, 'zapas_local.sqlite'));
      return NativeDatabase.createInBackground(file);
    });
  }
}
