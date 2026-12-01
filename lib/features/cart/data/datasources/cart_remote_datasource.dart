import 'package:injectable/injectable.dart';
import 'package:zapas/core/network/api_client.dart';
import 'package:zapas/features/cart/data/datasources/cart_local_datasource.dart';

abstract class CartRemoteDataSource {
  Future<void> syncCart(List<CartItemRecord> records);
}

@LazySingleton(as: CartRemoteDataSource)
class CartRemoteDataSourceImpl implements CartRemoteDataSource {
  CartRemoteDataSourceImpl(this._apiClient);

  // Listo para sincronizar carrito con backend cuando hay sesión activa.
  // ignore: unused_field
  final ApiClient _apiClient;

  @override
  Future<void> syncCart(List<CartItemRecord> records) async {}
}
