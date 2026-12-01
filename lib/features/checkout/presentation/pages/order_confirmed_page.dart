import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zapas/core/router/app_routes.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/utils/motion_ext.dart';
import 'package:zapas/core/widgets/z_button.dart';
import 'package:zapas/core/widgets/z_scaffold.dart';
import 'package:zapas/features/orders/presentation/bloc/orders_bloc.dart';

class OrderConfirmedPage extends StatefulWidget {
  const OrderConfirmedPage({super.key});

  @override
  State<OrderConfirmedPage> createState() => _OrderConfirmedPageState();
}

class _OrderConfirmedPageState extends State<OrderConfirmedPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final reduce = context.reduceMotion;
    final ordersState = context.watch<OrdersBloc>().state;
    final order = ordersState.activeOrder ??
        (ordersState.orders.isNotEmpty ? ordersState.orders.first : null);

    final orderId = order?.id ?? 'ZP-4820';
    final district = order?.district ?? 'Miraflores';
    final shipping = (order?.shippingMethodName ?? 'Estándar').toLowerCase();

    final ringAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.73, curve: Cubic(0.3, 1.0, 0.4, 1.0)),
    );
    final checkAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.55, 1.0, curve: Cubic(0.3, 1.0, 0.4, 1.0)),
    );

    return ZScaffold(
      showTopScrim: false,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 36),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 96,
                height: 96,
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) => CustomPaint(
                    painter: _OkRingPainter(
                      ringProgress: reduce ? 1.0 : ringAnim.value,
                      checkProgress: reduce ? 1.0 : checkAnim.value,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                l10n.orderConfirmedTitle(orderId),
                textAlign: TextAlign.center,
                style: ZTypography.inter(
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.03 * 23,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.orderConfirmedDesc(district, shipping),
                textAlign: TextAlign.center,
                style: ZTypography.inter(
                  fontSize: 13.5,
                  color: ZColors.ink2,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 34),
              ZButton(
                label: l10n.trackMyOrder,
                onPressed: () =>
                    context.go(AppRoutes.orderTracking(orderId)),
              ),
              const SizedBox(height: 10),
              ZButton(
                label: l10n.backToHome,
                variant: ZButtonVariant.soft,
                onPressed: () => context.go(AppRoutes.home),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OkRingPainter extends CustomPainter {
  const _OkRingPainter({
    required this.ringProgress,
    required this.checkProgress,
  });

  final double ringProgress;
  final double checkProgress;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 100.0;
    canvas.save();
    canvas.scale(scale, scale);

    final paint = Paint()
      ..color = ZColors.ok
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    if (ringProgress > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: const Offset(50, 50), radius: 46),
        -math.pi / 2,
        2 * math.pi * ringProgress,
        false,
        paint,
      );
    }

    if (checkProgress > 0) {
      final path = Path()
        ..moveTo(31, 51)
        ..lineTo(44, 64)
        ..lineTo(70, 38);
      final metrics = path.computeMetrics().first;
      final partial = metrics.extractPath(0, metrics.length * checkProgress);
      canvas.drawPath(partial, paint);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _OkRingPainter oldDelegate) =>
      oldDelegate.ringProgress != ringProgress ||
      oldDelegate.checkProgress != checkProgress;
}
