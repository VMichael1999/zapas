import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_tokens.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/widgets/z_icons.dart';
import 'package:zapas/core/widgets/z_scaffold.dart';
import 'package:zapas/core/widgets/z_top_bar.dart';
import 'package:zapas/features/catalog/presentation/bloc/catalog_bloc.dart';
import 'package:zapas/features/product/presentation/bloc/product_bloc.dart';

class ReviewsPage extends StatefulWidget {
  const ReviewsPage({super.key, required this.productId});

  final String productId;

  @override
  State<ReviewsPage> createState() => _ReviewsPageState();
}

class _ReviewsPageState extends State<ReviewsPage> {
  @override
  void initState() {
    super.initState();
    final state = context.read<ProductBloc>().state;
    if (state.product?.id != widget.productId || state.reviewsBundle == null) {
      context.read<ProductBloc>().add(ProductOpened(widget.productId));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final catalog = context.watch<CatalogBloc>().state;
    final productState = context.watch<ProductBloc>().state;
    final product = productState.product ??
        catalog.bundle?.productById(widget.productId) ??
        (catalog.allProducts.isNotEmpty ? catalog.allProducts.first : null);
    final reviewsBundle = productState.reviewsBundle;

    final rating = product?.rating ?? 4.8;
    final reviewCount = product?.reviewCount ?? 312;
    final distribution =
        reviewsBundle?.distributionPercent ?? const [78, 14, 5, 2, 1];
    final reviews = reviewsBundle?.reviews ?? const [];

    return ZScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 60),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ZTopBar(title: l10n.reviewsTitle),

            // Tarjeta resumen
            Container(
              margin: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: ZColors.card,
                borderRadius: BorderRadius.circular(ZRadius.productCard),
                border: ZDecorations.panelBorder,
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        rating.toStringAsFixed(1),
                        style: ZTypography.inter(
                          fontSize: 40,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.045 * 40,
                          height: 1.0,
                        ),
                      ),
                      const SizedBox(height: 6),
                      _StarRow(count: rating.round(), size: 14),
                      const SizedBox(height: 6),
                      Text(
                        l10n.reviewsCount(reviewCount),
                        style: ZTypography.label,
                      ),
                    ],
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      children: [
                        for (var i = 0; i < distribution.length; i++)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 5),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 12,
                                  child: Text(
                                    '${5 - i}',
                                    style: ZTypography.inter(
                                      fontSize: 11,
                                      color: ZColors.ink2,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Container(
                                    height: 5,
                                    decoration: BoxDecoration(
                                      color: ZColors.soft,
                                      borderRadius: BorderRadius.circular(3),
                                    ),
                                    alignment: Alignment.centerLeft,
                                    child: FractionallySizedBox(
                                      widthFactor:
                                          (distribution[i] / 100).clamp(0, 1),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: ZColors.acc,
                                          borderRadius:
                                              BorderRadius.circular(3),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                SizedBox(
                                  width: 28,
                                  child: Text(
                                    '${distribution[i]}%',
                                    textAlign: TextAlign.right,
                                    style: ZTypography.inter(
                                      fontSize: 11,
                                      color: ZColors.ink2,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Lista de reseñas
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final review in reviews)
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: ZColors.line, width: 1),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 36,
                                height: 36,
                                decoration: const BoxDecoration(
                                  color: ZColors.card2,
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  review.initials,
                                  style: ZTypography.inter(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: ZColors.ink2,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      review.authorName,
                                      style: ZTypography.inter(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      review.dateLabel,
                                      style: ZTypography.inter(
                                        fontSize: 11,
                                        color: ZColors.ink3,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              _StarRow(count: review.rating, size: 12),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(review.comment, style: ZTypography.body),
                        ],
                      ),
                    ),
                  const SizedBox(height: 16),
                  Text(l10n.verifiedReviewsNote, style: ZTypography.label),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StarRow extends StatelessWidget {
  const _StarRow({required this.count, required this.size});

  final int count;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < 5; i++) ...[
          if (i > 0) const SizedBox(width: 2),
          Opacity(
            opacity: i < count ? 1.0 : 0.34,
            child: ZIcon(
              i < count ? ZIconName.star : ZIconName.starOutline,
              size: size,
              color: ZColors.star,
            ),
          ),
        ],
      ],
    );
  }
}
