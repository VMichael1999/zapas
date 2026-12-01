import 'dart:async';

import 'package:flutter/material.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_tokens.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/motion_ext.dart';

class ZToast {
  static OverlayEntry? _currentEntry;
  static Timer? _timer;

  static void show(BuildContext context, String message) {
    _timer?.cancel();
    _currentEntry?.remove();
    _currentEntry = null;

    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) return;

    final entry = OverlayEntry(
      builder: (ctx) => _ZToastOverlay(message: message),
    );
    _currentEntry = entry;
    overlay.insert(entry);

    _timer = Timer(ZDuration.toast, () {
      entry.remove();
      if (_currentEntry == entry) {
        _currentEntry = null;
      }
    });
  }

  static void dismiss() {
    _timer?.cancel();
    _currentEntry?.remove();
    _currentEntry = null;
  }
}

class _ZToastOverlay extends StatefulWidget {
  const _ZToastOverlay({required this.message});

  final String message;

  @override
  State<_ZToastOverlay> createState() => _ZToastOverlayState();
}

class _ZToastOverlayState extends State<_ZToastOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: ZDuration.screen,
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduce = context.reduceMotion;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    final content = Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
      decoration: BoxDecoration(
        color: ZColors.toastBg,
        borderRadius: BorderRadius.circular(15),
        border: ZDecorations.navBarBorder,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.45),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Text(
        widget.message,
        style: ZTypography.inter(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: Colors.white,
        ),
      ),
    );

    return Positioned(
      left: 20,
      right: 20,
      bottom: bottomInset + 108,
      child: IgnorePointer(
        child: Material(
          color: Colors.transparent,
          child: reduce
              ? content
              : AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    final t = Curves.easeOut.transform(_controller.value);
                    return Opacity(
                      opacity: t,
                      child: Transform.translate(
                        offset: Offset(0, 12 * (1 - t)),
                        child: child,
                      ),
                    );
                  },
                  child: content,
                ),
        ),
      ),
    );
  }
}
