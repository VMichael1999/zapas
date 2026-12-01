import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_tokens.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/utils/motion_ext.dart';
import 'package:zapas/core/widgets/z_icons.dart';

enum ZNavTab { home, explore, favorites, bag }

class ZNavBar extends StatelessWidget {
  const ZNavBar({
    super.key,
    required this.activeTab,
    required this.onTabSelected,
    this.bagCount = 0,
  });

  final ZNavTab? activeTab;
  final ValueChanged<ZNavTab> onTabSelected;
  final int bagCount;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final items = [
      (tab: ZNavTab.home, icon: ZIconName.home, label: l10n.appName),
      (tab: ZNavTab.explore, icon: ZIconName.search, label: l10n.explore),
      (tab: ZNavTab.favorites, icon: ZIconName.heart, label: l10n.favoritesTitle),
      (tab: ZNavTab.bag, icon: ZIconName.bag, label: l10n.bag),
    ];

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(ZRadius.navBar),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.8),
            blurRadius: 34,
            spreadRadius: -16,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(ZRadius.navBar),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Container(
            height: 62,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: ZColors.card.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(ZRadius.navBar),
              border: ZDecorations.navBarBorder,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < items.length; i++) ...[
                  if (i > 0) const SizedBox(width: 6),
                  _NavTabButton(
                    icon: items[i].icon,
                    label: items[i].label,
                    isActive: activeTab == items[i].tab,
                    badgeCount: items[i].tab == ZNavTab.bag ? bagCount : 0,
                    onTap: () => onTabSelected(items[i].tab),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavTabButton extends StatelessWidget {
  const _NavTabButton({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.badgeCount,
    required this.onTap,
  });

  final ZIconName icon;
  final String label;
  final bool isActive;
  final int badgeCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: isActive,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: context.motionDuration(ZDuration.screen),
          width: 54,
          height: 46,
          decoration: BoxDecoration(
            color: isActive ? ZColors.acc : Colors.transparent,
            borderRadius: BorderRadius.circular(23),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              ZIcon(
                icon,
                size: 21,
                color: isActive ? Colors.white : ZColors.ink3,
              ),
              if (badgeCount > 0)
                Positioned(
                  top: 4,
                  right: 4,
                  child: Container(
                    constraints: const BoxConstraints(minWidth: 17, minHeight: 17),
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: isActive ? Colors.white : ZColors.acc,
                      borderRadius: BorderRadius.circular(9),
                      border: Border.all(
                        color: isActive ? ZColors.acc : ZColors.card,
                        width: 2,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '$badgeCount',
                      style: ZTypography.inter(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: isActive ? ZColors.acc : Colors.white,
                        height: 1.05,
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
