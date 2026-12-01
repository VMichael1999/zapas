import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/error/failures.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/catalog/domain/entities/catalog_bundle.dart';
import 'package:zapas/features/catalog/domain/repositories/catalog_repository.dart';

@lazySingleton
class GetCatalogUseCase extends UseCase<CatalogBundle, NoParams> {
  GetCatalogUseCase(this._repository);

  final CatalogRepository _repository;

  @override
  Future<Either<Failure, CatalogBundle>> call(NoParams params) {
    return _repository.getCatalog();
  }
}
