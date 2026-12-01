import 'package:flutter/material.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_tokens.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/motion_ext.dart';
import 'package:zapas/core/widgets/z_icons.dart';

enum ZButtonVariant { primary, soft, light }

class ZButton extends StatefulWidget {
  const ZButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = ZButtonVariant.primary,
    this.icon,
    this.height = 56,
    this.radius = ZRadius.button,
    this.enabled = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final ZButtonVariant variant;
  final ZIconName? icon;
  final double height;
  final double radius;
  final bool enabled;

  @override
  State<ZButton> createState() => _ZButtonState();
}

class _ZButtonState extends State<ZButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final isEnabled = widget.enabled && widget.onPressed != null;
    final bgColor = switch (widget.variant) {
      ZButtonVariant.primary => ZColors.acc,
      ZButtonVariant.soft => ZColors.soft,
      ZButtonVariant.light => Colors.white,
    };
    final fgColor = switch (widget.variant) {
      ZButtonVariant.primary => Colors.white,
      ZButtonVariant.soft => ZColors.ink,
      ZButtonVariant.light => const Color(0xFF111111),
    };

    return GestureDetector(
      onTapDown: isEnabled ? (_) => setState(() => _pressed = true) : null,
      onTapUp: isEnabled ? (_) => setState(() => _pressed = false) : null,
      onTapCancel: isEnabled ? () => setState(() => _pressed = false) : null,
      onTap: isEnabled ? widget.onPressed : null,
      behavior: HitTestBehavior.opaque,
      child: AnimatedScale(
        scale: _pressed ? 0.976 : 1.0,
        duration: context.motionDuration(ZDuration.press),
        curve: Curves.easeOut,
        child: AnimatedOpacity(
          opacity: isEnabled ? 1.0 : 0.4,
          duration: context.motionDuration(ZDuration.press),
          child: Container(
            width: double.infinity,
            height: widget.height,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(widget.radius),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (widget.icon != null) ...[
                  ZIcon(
                    widget.icon!,
                    size: 18,
                    color: fgColor,
                    strokeWidth: 2.2,
                  ),
                  const SizedBox(width: 9),
                ],
                Text(
                  widget.label,
                  style: ZTypography.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: fgColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
