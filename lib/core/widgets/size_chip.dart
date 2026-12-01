import 'package:flutter/material.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_tokens.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/motion_ext.dart';

class SizeChip extends StatelessWidget {
  const SizeChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.outOfStock = false,
    this.autoWidth = false,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final bool outOfStock;
  final bool autoWidth;

  @override
  Widget build(BuildContext context) {
    final enabled = !outOfStock && onTap != null;
    return Semantics(
      button: true,
      selected: selected,
      enabled: enabled,
      label: label,
      child: GestureDetector(
        onTap: enabled ? onTap : null,
        behavior: HitTestBehavior.opaque,
        child: Opacity(
          opacity: outOfStock ? 0.32 : 1.0,
          child: AnimatedContainer(
            duration: context.motionDuration(const Duration(milliseconds: 180)),
            width: autoWidth ? null : 52,
            height: 46,
            padding: autoWidth
                ? const EdgeInsets.symmetric(horizontal: 16)
                : EdgeInsets.zero,
            decoration: BoxDecoration(
              color: selected ? ZColors.acc : ZColors.soft,
              borderRadius: BorderRadius.circular(ZRadius.sizeChip),
            ),
            alignment: Alignment.center,
            child: Text(
              label,
              style: ZTypography.inter(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: selected ? Colors.white : ZColors.ink,
                decoration: outOfStock
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
                decorationColor: ZColors.ink,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
