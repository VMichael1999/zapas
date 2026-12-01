import 'package:flutter/material.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/widgets/z_icons.dart';

class QtyStepper extends StatelessWidget {
  const QtyStepper({
    super.key,
    required this.quantity,
    required this.onDecrement,
    required this.onIncrement,
    this.decrementLabel,
    this.incrementLabel,
  });

  final int quantity;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;
  final String? decrementLabel;
  final String? incrementLabel;

  @override
  Widget build(BuildContext context) {
    final safeQty = quantity < 0 ? 0 : quantity;
    return Container(
      height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 3),
      decoration: BoxDecoration(
        color: ZColors.soft,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            button: true,
            enabled: safeQty > 0,
            label: decrementLabel ?? 'Quitar uno',
            child: GestureDetector(
              onTap: safeQty > 0 ? onDecrement : null,
              behavior: HitTestBehavior.opaque,
              child: Opacity(
                opacity: safeQty > 0 ? 1.0 : 0.35,
                child: const SizedBox(
                  width: 26,
                  height: 26,
                  child: Center(
                    child: ZIcon(
                      ZIconName.minus,
                      size: 14,
                      color: ZColors.ink,
                      strokeWidth: 2.4,
                    ),
                  ),
                ),
              ),
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 18),
            child: Text(
              '$safeQty',
              textAlign: TextAlign.center,
              style: ZTypography.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Semantics(
            button: true,
            label: incrementLabel ?? 'Agregar uno',
            child: GestureDetector(
              onTap: onIncrement,
              behavior: HitTestBehavior.opaque,
              child: const SizedBox(
                width: 26,
                height: 26,
                child: Center(
                  child: ZIcon(
                    ZIconName.plus,
                    size: 14,
                    color: ZColors.ink,
                    strokeWidth: 2.4,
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
