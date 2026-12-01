import 'package:injectable/injectable.dart';
import 'package:zapas/core/network/api_client.dart';
import 'package:zapas/features/catalog/domain/entities/catalog_bundle.dart';

abstract class CatalogRemoteDataSource {
  Future<CatalogBundle?> fetchCatalogIfAvailable();
}

@LazySingleton(as: CatalogRemoteDataSource)
class CatalogRemoteDataSourceImpl implements CatalogRemoteDataSource {
  CatalogRemoteDataSourceImpl(this._apiClient);

  // Preparado para conectar al catálogo real sin tocar dominio ni BLoCs.
  // ignore: unused_field
  final ApiClient _apiClient;

  @override
  Future<CatalogBundle?> fetchCatalogIfAvailable() async => null;
}
