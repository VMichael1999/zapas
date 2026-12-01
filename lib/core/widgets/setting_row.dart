import 'package:flutter/material.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/widgets/z_icons.dart';

class SettingRow extends StatelessWidget {
  const SettingRow({
    super.key,
    required this.icon,
    required this.label,
    this.value,
    this.onTap,
    this.showChevron = true,
    this.showDivider = true,
    this.labelColor,
  });

  final ZIconName icon;
  final String label;
  final String? value;
  final VoidCallback? onTap;
  final bool showChevron;
  final bool showDivider;
  final Color? labelColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: showDivider
            ? const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: ZColors.line, width: 1),
                ),
              )
            : null,
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: ZColors.soft,
                borderRadius: BorderRadius.circular(11),
              ),
              alignment: Alignment.center,
              child: ZIcon(icon, size: 17, color: ZColors.ink2),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: ZTypography.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: labelColor ?? ZColors.ink,
                ),
              ),
            ),
            if (value != null)
              Text(
                value!,
                style: ZTypography.inter(
                  fontSize: 12,
                  color: ZColors.ink2,
                ),
              ),
            if (showChevron) ...[
              const SizedBox(width: 8),
              const ZIcon(ZIconName.chev, size: 17, color: ZColors.ink3),
            ],
          ],
        ),
      ),
    );
  }
}
