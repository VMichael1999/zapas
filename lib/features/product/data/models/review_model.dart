import 'package:zapas/features/product/domain/entities/review.dart';

class ReviewModel extends Review {
  const ReviewModel({
    required super.authorName,
    required super.initials,
    required super.rating,
    required super.dateLabel,
    required super.comment,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      authorName: json['authorName'] as String,
      initials: json['initials'] as String,
      rating: json['rating'] as int,
      dateLabel: json['dateLabel'] as String,
      comment: json['comment'] as String,
    );
  }
}
