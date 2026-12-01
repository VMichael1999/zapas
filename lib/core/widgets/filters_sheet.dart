import 'package:flutter/material.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/widgets/size_chip.dart';
import 'package:zapas/core/widgets/z_button.dart';
import 'package:zapas/core/widgets/z_sheet.dart';
import 'package:zapas/features/catalog/domain/entities/product.dart';

class CatalogFilterSelection {
  const CatalogFilterSelection({
    required this.usage,
    required this.sort,
  });

  final ProductUsage usage;
  final ProductSort sort;
}

Future<CatalogFilterSelection?> showFiltersSheet({
  required BuildContext context,
  required ProductUsage initialUsage,
  required ProductSort initialSort,
}) {
  return showZSheet<CatalogFilterSelection>(
    context: context,
    builder: (ctx) => _FiltersSheetContent(
      initialUsage: initialUsage,
      initialSort: initialSort,
    ),
  );
}

class _FiltersSheetContent extends StatefulWidget {
  const _FiltersSheetContent({
    required this.initialUsage,
    required this.initialSort,
  });

  final ProductUsage initialUsage;
  final ProductSort initialSort;

  @override
  State<_FiltersSheetContent> createState() => _FiltersSheetContentState();
}

class _FiltersSheetContentState extends State<_FiltersSheetContent> {
  late ProductUsage _usage;
  late ProductSort _sort;

  @override
  void initState() {
    super.initState();
    _usage = widget.initialUsage;
    _sort = widget.initialSort;
  }

  String _usageLabel(BuildContext context, ProductUsage usage) {
    final l10n = context.l10n;
    return switch (usage) {
      ProductUsage.all => l10n.usageAll,
      ProductUsage.running => l10n.usageRunning,
      ProductUsage.urban => l10n.usageUrban,
      ProductUsage.trail => l10n.usageTrail,
      ProductUsage.training => l10n.usageTraining,
    };
  }

  String _sortLabel(BuildContext context, ProductSort sort) {
    final l10n = context.l10n;
    return switch (sort) {
      ProductSort.relevance => l10n.sortRelevance,
      ProductSort.priceAsc => l10n.sortPriceAsc,
      ProductSort.priceDesc => l10n.sortPriceDesc,
      ProductSort.rating => l10n.sortRating,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ZSheet(
      title: l10n.filter,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 4),
          Text(
            l10n.usage,
            style: ZTypography.inter(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.02 * 14,
            ),
          ),
          const SizedBox(height: 11),
          SizedBox(
            height: 46,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: ProductUsage.values.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final u = ProductUsage.values[index];
                return SizeChip(
                  label: _usageLabel(context, u),
                  selected: _usage == u,
                  autoWidth: true,
                  onTap: () => setState(() => _usage = u),
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          Text(
            l10n.sortBy,
            style: ZTypography.inter(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.02 * 14,
            ),
          ),
          const SizedBox(height: 11),
          SizedBox(
            height: 46,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: ProductSort.values.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final s = ProductSort.values[index];
                return SizeChip(
                  label: _sortLabel(context, s),
                  selected: _sort == s,
                  autoWidth: true,
                  onTap: () => setState(() => _sort = s),
                );
              },
            ),
          ),
          const SizedBox(height: 22),
          ZButton(
            label: l10n.seeResults,
            onPressed: () => Navigator.of(context).pop(
              CatalogFilterSelection(usage: _usage, sort: _sort),
            ),
          ),
        ],
      ),
    );
  }
}
