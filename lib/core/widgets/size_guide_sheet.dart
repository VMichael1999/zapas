import 'package:flutter/material.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/utils/sizes.dart';
import 'package:zapas/core/widgets/z_sheet.dart';

Future<void> showSizeGuideSheet(BuildContext context) {
  return showZSheet<void>(
    context: context,
    builder: (ctx) => const _SizeGuideSheetContent(),
  );
}

class _SizeGuideSheetContent extends StatelessWidget {
  const _SizeGuideSheetContent();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ZSheet(
      title: l10n.sizeGuide,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l10n.sizeGuideIntro, style: ZTypography.body),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.sizeGuideColEu,
                    style: ZTypography.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: ZColors.ink2,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    l10n.sizeGuideColLength,
                    style: ZTypography.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: ZColors.ink2,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    l10n.sizeGuideColUs,
                    style: ZTypography.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: ZColors.ink2,
                    ),
                  ),
                ),
              ],
            ),
          ),
          for (final row in ZSizes.guide)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 9),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: ZColors.line, width: 1)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '${row.eu}',
                      style: ZTypography.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: ZColors.ink,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      l10n.sizeGuideCm(row.cm.toStringAsFixed(1)),
                      style: ZTypography.inter(
                        fontSize: 13,
                        color: ZColors.ink2,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      row.usFormatted,
                      style: ZTypography.inter(
                        fontSize: 13,
                        color: ZColors.ink2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 14),
          Text(l10n.sizeGuideTip, style: ZTypography.label),
        ],
      ),
    );
  }
}
