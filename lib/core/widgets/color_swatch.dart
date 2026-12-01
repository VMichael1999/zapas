import 'package:flutter/material.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/utils/motion_ext.dart';
import 'package:zapas/features/catalog/domain/entities/colorway.dart';

class ZColorSwatch extends StatelessWidget {
  const ZColorSwatch({
    super.key,
    required this.colorway,
    required this.selected,
    required this.onTap,
  });

  final Colorway colorway;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: colorway.name,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedScale(
          scale: selected ? 1.04 : 1.0,
          duration: context.motionDuration(const Duration(milliseconds: 160)),
          child: Container(
            width: 48,
            height: 48,
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(17),
              border: selected
                  ? Border.all(color: ZColors.acc, width: 2)
                  : Border.all(color: Colors.transparent, width: 2),
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(13),
                border: Border.all(
                  color: selected
                      ? ZColors.bg
                      : Colors.white.withValues(alpha: 0.12),
                  width: selected ? 2 : 1,
                ),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(colorway.upperLightHex),
                    Color(colorway.upperHex),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
