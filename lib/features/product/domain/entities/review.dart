import 'package:equatable/equatable.dart';

class Review extends Equatable {
  const Review({
    required this.authorName,
    required this.initials,
    required this.rating,
    required this.dateLabel,
    required this.comment,
  });

  final String authorName;
  final String initials;
  final int rating;
  final String dateLabel;
  final String comment;

  @override
  List<Object?> get props => [authorName, initials, rating, dateLabel, comment];
}

class ProductReviewsBundle extends Equatable {
  const ProductReviewsBundle({
    required this.reviews,
    required this.distributionPercent,
  });

  final List<Review> reviews;
  final List<int> distributionPercent;

  @override
  List<Object?> get props => [reviews, distributionPercent];
}
