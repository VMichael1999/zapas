import 'package:flutter/material.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/utils/price_formatter.dart';
import 'package:zapas/core/utils/sizes.dart';
import 'package:zapas/core/widgets/shoe_painter.dart';
import 'package:zapas/core/widgets/size_chip.dart';
import 'package:zapas/core/widgets/z_button.dart';
import 'package:zapas/core/widgets/z_sheet.dart';
import 'package:zapas/features/catalog/domain/entities/colorway.dart';
import 'package:zapas/features/catalog/domain/entities/product.dart';

Future<void> showQuickAddSheet({
  required BuildContext context,
  required Product product,
  required String brandName,
  required Colorway colorway,
  required void Function(int size) onAddToBag,
  required VoidCallback onViewFullDetail,
}) {
  return showZSheet<void>(
    context: context,
    builder: (ctx) => _QuickAddSheetContent(
      product: product,
      brandName: brandName,
      colorway: colorway,
      onAddToBag: (size) {
        Navigator.of(ctx).pop();
        onAddToBag(size);
      },
      onViewFullDetail: () {
        Navigator.of(ctx).pop();
        onViewFullDetail();
      },
    ),
  );
}

class _QuickAddSheetContent extends StatefulWidget {
  const _QuickAddSheetContent({
    required this.product,
    required this.brandName,
    required this.colorway,
    required this.onAddToBag,
    required this.onViewFullDetail,
  });

  final Product product;
  final String brandName;
  final Colorway colorway;
  final ValueChanged<int> onAddToBag;
  final VoidCallback onViewFullDetail;

  @override
  State<_QuickAddSheetContent> createState() => _QuickAddSheetContentState();
}

class _QuickAddSheetContentState extends State<_QuickAddSheetContent> {
  late int _selectedSize;

  @override
  void initState() {
    super.initState();
    _selectedSize = widget.product.defaultSize(ZSizes.all);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ZSheet(
      title: l10n.chooseSizeTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                width: 100,
                height: 76,
                decoration: BoxDecoration(
                  color: ZColors.card2,
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: ProductShoeArt(
                  colorway: widget.colorway,
                  productId: widget.product.id,
                  imageUrl: widget.product.imageUrl,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.product.name,
                      style: ZTypography.inter(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.02 * 14.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.brandAndColor(widget.brandName, widget.colorway.name),
                      style: ZTypography.inter(
                        fontSize: 11.5,
                        color: ZColors.ink2,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      PriceFormatter.whole(widget.product.price),
                      style: ZTypography.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: ZColors.acc,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 46,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: ZSizes.all.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final size = ZSizes.all[index];
                final outOfStock = !widget.product.isSizeAvailable(size);
                return SizeChip(
                  label: '$size',
                  selected: _selectedSize == size,
                  outOfStock: outOfStock,
                  onTap: () => setState(() => _selectedSize = size),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          ZButton(
            label: l10n.addToBag,
            onPressed: () => widget.onAddToBag(_selectedSize),
          ),
          const SizedBox(height: 10),
          Center(
            child: GestureDetector(
              onTap: widget.onViewFullDetail,
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Text(
                  l10n.viewFullDetail,
                  style: ZTypography.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: ZColors.ink2,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
