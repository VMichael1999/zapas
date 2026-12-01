import 'package:flutter/material.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_tokens.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/motion_ext.dart';
import 'package:zapas/core/widgets/z_icons.dart';

class ZRoundButton extends StatefulWidget {
  const ZRoundButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.semanticLabel,
    this.active = false,
    this.badgeCount = 0,
    this.size = 40,
    this.iconSize = 20,
    this.borderRadius,
    this.backgroundColor,
    this.foregroundColor,
  });

  final ZIconName icon;
  final VoidCallback? onPressed;
  final String? semanticLabel;
  final bool active;
  final int badgeCount;
  final double size;
  final double iconSize;
  final double? borderRadius;
  final Color? backgroundColor;
  final Color? foregroundColor;

  @override
  State<ZRoundButton> createState() => _ZRoundButtonState();
}

class _ZRoundButtonState extends State<ZRoundButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final bg = widget.backgroundColor ??
        (widget.active ? ZColors.accSoft : ZColors.soft);
    final fg = widget.foregroundColor ??
        (widget.active ? ZColors.acc2 : ZColors.ink);
    final iconName =
        (widget.active && widget.icon == ZIconName.heart)
            ? ZIconName.heartFilled
            : widget.icon;

    return Semantics(
      button: true,
      label: widget.semanticLabel,
      child: GestureDetector(
        onTapDown:
            widget.onPressed != null ? (_) => setState(() => _pressed = true) : null,
        onTapUp:
            widget.onPressed != null ? (_) => setState(() => _pressed = false) : null,
        onTapCancel:
            widget.onPressed != null ? () => setState(() => _pressed = false) : null,
        onTap: widget.onPressed,
        child: AnimatedScale(
          scale: _pressed ? 0.92 : 1.0,
          duration: context.motionDuration(ZDuration.press),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              AnimatedContainer(
                duration: context.motionDuration(const Duration(milliseconds: 180)),
                width: widget.size,
                height: widget.size,
                decoration: BoxDecoration(
                  color: bg,
                  shape: widget.borderRadius == null
                      ? BoxShape.circle
                      : BoxShape.rectangle,
                  borderRadius: widget.borderRadius != null
                      ? BorderRadius.circular(widget.borderRadius!)
                      : null,
                ),
                alignment: Alignment.center,
                child: ZIcon(iconName, size: widget.iconSize, color: fg),
              ),
              if (widget.badgeCount > 0)
                Positioned(
                  top: -3,
                  right: -3,
                  child: Container(
                    constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: ZColors.acc,
                      borderRadius: BorderRadius.circular(9),
                      border: Border.all(color: ZColors.bg, width: 2),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '${widget.badgeCount}',
                      style: ZTypography.inter(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        height: 1.1,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
