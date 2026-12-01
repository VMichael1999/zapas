import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/database/app_database.dart';
import 'package:zapas/core/network/api_client.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  Dio get dio => Dio(
        BaseOptions(
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      );

  @lazySingleton
  ApiClient apiClient(Dio dio) => ApiClient(dio);

  @lazySingleton
  AppDatabase get appDatabase => AppDatabase();
}
