import 'package:equatable/equatable.dart';
import 'package:zapas/features/catalog/domain/entities/brand.dart';
import 'package:zapas/features/catalog/domain/entities/colorway.dart';
import 'package:zapas/features/catalog/domain/entities/product.dart';

class CatalogBundle extends Equatable {
  const CatalogBundle({
    required this.brands,
    required this.products,
    required this.colorways,
    required this.spotlightIds,
  });

  final List<Brand> brands;
  final List<Product> products;
  final Map<String, Colorway> colorways;
  final List<String> spotlightIds;

  Brand brandById(String id) {
    for (final b in brands) {
      if (b.id == id) return b;
    }
    return brands.first;
  }

  Product? productById(String id) {
    for (final p in products) {
      if (p.id == id) return p;
    }
    return null;
  }

  Colorway colorwayById(String id) =>
      colorways[id] ?? colorways.values.first;

  List<Product> get spotlightProducts => spotlightIds
      .map(productById)
      .whereType<Product>()
      .toList();

  @override
  List<Object?> get props => [brands, products, colorways, spotlightIds];
}
