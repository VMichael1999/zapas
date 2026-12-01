import 'package:injectable/injectable.dart';
import 'package:zapas/features/product/data/models/review_model.dart';
import 'package:zapas/features/product/domain/entities/review.dart';

abstract class ProductLocalDataSource {
  Future<ProductReviewsBundle> getReviews(String productId);
}

@LazySingleton(as: ProductLocalDataSource)
class ProductLocalDataSourceImpl implements ProductLocalDataSource {
  static const List<ReviewModel> demoReviews = [
    ReviewModel(
      authorName: 'Lucía R.',
      initials: 'LR',
      rating: 5,
      dateLabel: 'hace 3 días',
      comment:
          'Las uso para rodajes de 10 km y el retorno se siente parejo hasta el final. Calzan justas, pedí media talla más.',
    ),
    ReviewModel(
      authorName: 'Diego A.',
      initials: 'DA',
      rating: 5,
      dateLabel: 'hace 1 semana',
      comment:
          'El color se ve mejor en persona que en la foto. Llegaron en dos días a San Isidro.',
    ),
    ReviewModel(
      authorName: 'Marina P.',
      initials: 'MP',
      rating: 4,
      dateLabel: 'hace 2 semanas',
      comment:
          'Muy cómodas, aunque la lengüeta se mueve un poco si no ajustas bien los pasadores.',
    ),
    ReviewModel(
      authorName: 'Rafa C.',
      initials: 'RC',
      rating: 5,
      dateLabel: 'hace 3 semanas',
      comment:
          'Segunda vez que compro el mismo modelo. La suela aguantó un año de cerro y sigue entera.',
    ),
    ReviewModel(
      authorName: 'Ana V.',
      initials: 'AV',
      rating: 4,
      dateLabel: 'el mes pasado',
      comment:
          'Buena amortiguación. Le bajo una estrella porque esperaba que pesaran menos.',
    ),
  ];

  @override
  Future<ProductReviewsBundle> getReviews(String productId) async {
    return const ProductReviewsBundle(
      reviews: demoReviews,
      distributionPercent: [78, 14, 5, 2, 1],
    );
  }
}
