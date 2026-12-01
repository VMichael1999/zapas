import 'package:flutter/material.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/widgets/z_icons.dart';

class OrderStatusChip extends StatelessWidget {
  const OrderStatusChip({
    super.key,
    required this.label,
    required this.isDelivered,
  });

  final String label;
  final bool isDelivered;

  @override
  Widget build(BuildContext context) {
    final bg =
        isDelivered ? ZColors.ok.withValues(alpha: 0.14) : ZColors.accSoft;
    final fg = isDelivered ? ZColors.ok : ZColors.acc2;

    return Container(
      height: 24,
      padding: const EdgeInsets.symmetric(horizontal: 9),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ZIcon(
            isDelivered ? ZIconName.check : ZIconName.truck,
            size: 12,
            color: fg,
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: ZTypography.inter(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}
