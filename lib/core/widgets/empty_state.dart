import 'package:flutter/material.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/widgets/z_button.dart';
import 'package:zapas/core/widgets/z_icons.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.title,
    required this.message,
    this.showBoxIllustration = true,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String message;
  final bool showBoxIllustration;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 84),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showBoxIllustration) ...[
            const ZIcon(ZIconName.emptyBox, size: 120),
            const SizedBox(height: 18),
          ],
          Text(
            title,
            textAlign: TextAlign.center,
            style: ZTypography.inter(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.02 * 19,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            message,
            textAlign: TextAlign.center,
            style: ZTypography.inter(
              fontSize: 13.5,
              color: ZColors.ink2,
              height: 1.45,
            ),
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: 24),
            ZButton(label: actionLabel!, onPressed: onAction),
          ],
        ],
      ),
    );
  }
}
