import 'package:equatable/equatable.dart';

enum ProductUsage {
  all('todas'),
  running('running'),
  urban('urbana'),
  trail('trail'),
  training('training');

  const ProductUsage(this.key);
  final String key;
}

enum ProductSort {
  relevance('rel'),
  priceAsc('baj'),
  priceDesc('alt'),
  rating('rat');

  const ProductSort(this.key);
  final String key;
}

class Product extends Equatable {
  const Product({
    required this.id,
    required this.name,
    required this.brandId,
    required this.price,
    required this.category,
    required this.rating,
    required this.reviewCount,
    required this.colorwayIds,
    required this.description,
    required this.outOfStockSizes,
    this.oldPrice,
    this.imageUrl,
  });

  final String id;
  final String name;
  final String brandId;
  final double price;
  final double? oldPrice;
  final String category;
  final double rating;
  final int reviewCount;
  final List<String> colorwayIds;
  final String description;
  final List<int> outOfStockSizes;
  final String? imageUrl;

  int? get discountPercent {
    final old = oldPrice;
    if (old == null || old <= price) return null;
    return ((1 - price / old) * 100).round();
  }

  bool isSizeAvailable(int size) => !outOfStockSizes.contains(size);

  int defaultSize(List<int> allSizes, {int preferred = 42}) {
    final available = allSizes.where(isSizeAvailable).toList();
    if (available.contains(preferred)) return preferred;
    return available.isNotEmpty ? available.first : preferred;
  }

  @override
  List<Object?> get props => [
        id,
        name,
        brandId,
        price,
        oldPrice,
        category,
        rating,
        reviewCount,
        colorwayIds,
        description,
        outOfStockSizes,
        imageUrl,
      ];
}
