import 'package:injectable/injectable.dart';
import 'package:zapas/core/network/api_client.dart';

abstract class FavoritesRemoteDataSource {
  Future<void> syncFavorites(Set<String> ids);
}

@LazySingleton(as: FavoritesRemoteDataSource)
class FavoritesRemoteDataSourceImpl implements FavoritesRemoteDataSource {
  FavoritesRemoteDataSourceImpl(this._apiClient);

  // Listo para sincronización remota cuando exista backend.
  // ignore: unused_field
  final ApiClient _apiClient;

  @override
  Future<void> syncFavorites(Set<String> ids) async {}
}
