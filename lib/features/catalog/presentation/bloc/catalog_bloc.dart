import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/usecase/usecase.dart';
import 'package:zapas/features/catalog/domain/entities/brand.dart';
import 'package:zapas/features/catalog/domain/entities/catalog_bundle.dart';
import 'package:zapas/features/catalog/domain/entities/colorway.dart';
import 'package:zapas/features/catalog/domain/entities/product.dart';
import 'package:zapas/features/catalog/domain/usecases/get_catalog_usecase.dart';
import 'package:zapas/features/catalog/domain/usecases/query_products_usecase.dart';

sealed class CatalogEvent extends Equatable {
  const CatalogEvent();

  @override
  List<Object?> get props => const [];
}

class CatalogStarted extends CatalogEvent {
  const CatalogStarted();
}

class CatalogBrandSelected extends CatalogEvent {
  const CatalogBrandSelected(this.brandId);
  final String brandId;

  @override
  List<Object?> get props => [brandId];
}

class CatalogSearchChanged extends CatalogEvent {
  const CatalogSearchChanged(this.query);
  final String query;

  @override
  List<Object?> get props => [query];
}

class CatalogFiltersApplied extends CatalogEvent {
  const CatalogFiltersApplied({required this.usage, required this.sort});
  final ProductUsage usage;
  final ProductSort sort;

  @override
  List<Object?> get props => [usage, sort];
}

class CatalogState extends Equatable {
  const CatalogState({
    this.isLoading = true,
    this.bundle,
    this.filteredProducts = const [],
    this.selectedBrandId = 'todas',
    this.searchQuery = '',
    this.usage = ProductUsage.all,
    this.sort = ProductSort.relevance,
    this.errorMessage,
  });

  final bool isLoading;
  final CatalogBundle? bundle;
  final List<Product> filteredProducts;
  final String selectedBrandId;
  final String searchQuery;
  final ProductUsage usage;
  final ProductSort sort;
  final String? errorMessage;

  List<Brand> get brands => bundle?.brands ?? const [];
  List<Product> get allProducts => bundle?.products ?? const [];
  List<Product> get spotlightProducts => bundle?.spotlightProducts ?? const [];
  Map<String, Colorway> get colorways => bundle?.colorways ?? const {};

  Brand brandById(String id) {
    if (bundle != null) return bundle!.brandById(id);
    return Brand(id: id, name: id);
  }

  Colorway colorwayById(String id) => bundle!.colorwayById(id);

  CatalogState copyWith({
    bool? isLoading,
    CatalogBundle? bundle,
    List<Product>? filteredProducts,
    String? selectedBrandId,
    String? searchQuery,
    ProductUsage? usage,
    ProductSort? sort,
    String? errorMessage,
  }) {
    return CatalogState(
      isLoading: isLoading ?? this.isLoading,
      bundle: bundle ?? this.bundle,
      filteredProducts: filteredProducts ?? this.filteredProducts,
      selectedBrandId: selectedBrandId ?? this.selectedBrandId,
      searchQuery: searchQuery ?? this.searchQuery,
      usage: usage ?? this.usage,
      sort: sort ?? this.sort,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        isLoading,
        bundle,
        filteredProducts,
        selectedBrandId,
        searchQuery,
        usage,
        sort,
        errorMessage,
      ];
}

@lazySingleton
class CatalogBloc extends Bloc<CatalogEvent, CatalogState> {
  CatalogBloc(this._getCatalog, this._queryProducts)
      : super(const CatalogState()) {
    on<CatalogStarted>(_onStarted);
    on<CatalogBrandSelected>(_onBrandSelected);
    on<CatalogSearchChanged>(_onSearchChanged);
    on<CatalogFiltersApplied>(_onFiltersApplied);
  }

  final GetCatalogUseCase _getCatalog;
  final QueryProductsUseCase _queryProducts;

  Future<void> _onStarted(
    CatalogStarted event,
    Emitter<CatalogState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    final result = await _getCatalog(const NoParams());
    await result.fold(
      (failure) async => emit(
        state.copyWith(isLoading: false, errorMessage: failure.message),
      ),
      (bundle) async {
        emit(
          state.copyWith(
            isLoading: false,
            bundle: bundle,
            filteredProducts: bundle.products,
          ),
        );
      },
    );
  }

  Future<void> _onBrandSelected(
    CatalogBrandSelected event,
    Emitter<CatalogState> emit,
  ) async {
    await _runQuery(
      emit,
      brandId: event.brandId,
      query: state.searchQuery,
      usage: state.usage,
      sort: state.sort,
    );
  }

  Future<void> _onSearchChanged(
    CatalogSearchChanged event,
    Emitter<CatalogState> emit,
  ) async {
    await _runQuery(
      emit,
      brandId: state.selectedBrandId,
      query: event.query,
      usage: state.usage,
      sort: state.sort,
    );
  }

  Future<void> _onFiltersApplied(
    CatalogFiltersApplied event,
    Emitter<CatalogState> emit,
  ) async {
    await _runQuery(
      emit,
      brandId: state.selectedBrandId,
      query: state.searchQuery,
      usage: event.usage,
      sort: event.sort,
    );
  }

  Future<void> _runQuery(
    Emitter<CatalogState> emit, {
    required String brandId,
    required String query,
    required ProductUsage usage,
    required ProductSort sort,
  }) async {
    final result = await _queryProducts(
      QueryProductsParams(
        brandId: brandId,
        query: query,
        usage: usage,
        sort: sort,
      ),
    );
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (products) => emit(
        state.copyWith(
          selectedBrandId: brandId,
          searchQuery: query,
          usage: usage,
          sort: sort,
          filteredProducts: products,
        ),
      ),
    );
  }
}
