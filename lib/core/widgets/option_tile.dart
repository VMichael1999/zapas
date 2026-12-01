import 'package:flutter/material.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_tokens.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/motion_ext.dart';
import 'package:zapas/core/widgets/z_icons.dart';

class OptionTile extends StatelessWidget {
  const OptionTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.selected = false,
    this.onTap,
    this.trailing,
    this.accentIcon = false,
  });

  final ZIconName icon;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback? onTap;
  final Widget? trailing;
  final bool accentIcon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: context.motionDuration(const Duration(milliseconds: 200)),
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: ZColors.card,
          borderRadius: BorderRadius.circular(ZRadius.button),
          border: selected
              ? Border.all(color: ZColors.acc, width: 1.6)
              : ZDecorations.cardBorder,
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: accentIcon ? ZColors.accSoft : ZColors.soft,
                borderRadius: BorderRadius.circular(13),
              ),
              alignment: Alignment.center,
              child: ZIcon(
                icon,
                size: 20,
                color: accentIcon ? ZColors.acc2 : ZColors.ink2,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: ZTypography.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    subtitle,
                    style: ZTypography.inter(
                      fontSize: 11.5,
                      color: ZColors.ink2,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            trailing ??
                AnimatedContainer(
                  duration: context.motionDuration(
                    const Duration(milliseconds: 200),
                  ),
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: selected ? ZColors.acc : Colors.transparent,
                    border: selected
                        ? null
                        : Border.all(color: ZColors.line, width: 1.6),
                  ),
                  alignment: Alignment.center,
                  child: selected
                      ? const ZIcon(
                          ZIconName.check,
                          size: 13,
                          color: Colors.white,
                          strokeWidth: 3.0,
                        )
                      : null,
                ),
          ],
        ),
      ),
    );
  }
}
