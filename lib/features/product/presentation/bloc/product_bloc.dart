import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:zapas/core/utils/sizes.dart';
import 'package:zapas/features/catalog/domain/entities/product.dart';
import 'package:zapas/features/product/domain/entities/review.dart';
import 'package:zapas/features/product/domain/usecases/get_product_detail_usecase.dart';
import 'package:zapas/features/product/domain/usecases/get_product_reviews_usecase.dart';

sealed class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object?> get props => const [];
}

class ProductOpened extends ProductEvent {
  const ProductOpened(this.productId);
  final String productId;

  @override
  List<Object?> get props => [productId];
}

class ProductColorwaySelected extends ProductEvent {
  const ProductColorwaySelected(this.colorwayId);
  final String colorwayId;

  @override
  List<Object?> get props => [colorwayId];
}

class ProductSizeSelected extends ProductEvent {
  const ProductSizeSelected(this.size);
  final int size;

  @override
  List<Object?> get props => [size];
}

class ProductState extends Equatable {
  const ProductState({
    this.isLoading = false,
    this.product,
    this.selectedColorwayId = 'azul',
    this.selectedSize = ZSizes.preferredDefault,
    this.reviewsBundle,
    this.errorMessage,
  });

  final bool isLoading;
  final Product? product;
  final String selectedColorwayId;
  final int selectedSize;
  final ProductReviewsBundle? reviewsBundle;
  final String? errorMessage;

  ProductState copyWith({
    bool? isLoading,
    Product? product,
    String? selectedColorwayId,
    int? selectedSize,
    ProductReviewsBundle? reviewsBundle,
    String? errorMessage,
  }) {
    return ProductState(
      isLoading: isLoading ?? this.isLoading,
      product: product ?? this.product,
      selectedColorwayId: selectedColorwayId ?? this.selectedColorwayId,
      selectedSize: selectedSize ?? this.selectedSize,
      reviewsBundle: reviewsBundle ?? this.reviewsBundle,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        isLoading,
        product,
        selectedColorwayId,
        selectedSize,
        reviewsBundle,
        errorMessage,
      ];
}

@lazySingleton
class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc(this._getProductDetail, this._getProductReviews)
      : super(const ProductState()) {
    on<ProductOpened>(_onOpened);
    on<ProductColorwaySelected>(_onColorwaySelected);
    on<ProductSizeSelected>(_onSizeSelected);
  }

  final GetProductDetailUseCase _getProductDetail;
  final GetProductReviewsUseCase _getProductReviews;

  Future<void> _onOpened(
    ProductOpened event,
    Emitter<ProductState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    final detailResult = await _getProductDetail(event.productId);
    final reviewsResult = await _getProductReviews(event.productId);

    detailResult.fold(
      (failure) =>
          emit(state.copyWith(isLoading: false, errorMessage: failure.message)),
      (product) {
        final reviews = reviewsResult.fold((_) => null, (bundle) => bundle);
        emit(
          state.copyWith(
            isLoading: false,
            product: product,
            selectedColorwayId: product.colorwayIds.first,
            selectedSize: product.defaultSize(ZSizes.all),
            reviewsBundle: reviews,
          ),
        );
      },
    );
  }

  void _onColorwaySelected(
    ProductColorwaySelected event,
    Emitter<ProductState> emit,
  ) {
    emit(state.copyWith(selectedColorwayId: event.colorwayId));
  }

  void _onSizeSelected(
    ProductSizeSelected event,
    Emitter<ProductState> emit,
  ) {
    final product = state.product;
    if (product != null && !product.isSizeAvailable(event.size)) {
      return;
    }
    emit(state.copyWith(selectedSize: event.size));
  }
}
