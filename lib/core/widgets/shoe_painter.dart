import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:zapas/features/catalog/domain/entities/colorway.dart';

/// Dibuja la zapatilla vectorial exacta del prototipo HTML (viewBox 340×200),
/// parametrizada por colorway para repintar al instante sin solicitar assets.
class ShoePainter extends CustomPainter {
  const ShoePainter({required this.colorway});

  final Colorway colorway;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;

    const vbW = 340.0;
    const vbH = 200.0;
    final scale = (size.width / vbW < size.height / vbH)
        ? size.width / vbW
        : size.height / vbH;
    final dx = (size.width - vbW * scale) / 2;
    final dy = (size.height - vbH * scale) / 2;

    canvas.save();
    canvas.translate(dx, dy);
    canvas.scale(scale, scale);

    final up = Color(colorway.upperHex);
    final up2 = Color(colorway.upperLightHex);
    final acc = Color(colorway.accentHex);
    final sole = Color(colorway.soleHex);
    final sole2 = Color(colorway.soleDarkHex);
    final out = Color(colorway.outsoleHex);
    final lace = Color(colorway.laceHex);

    // 1. Sombra de contacto bajo la suela
    final shadowPaint = Paint()..color = Colors.black.withValues(alpha: 0.4);
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(170, 178), width: 252, height: 14),
      shadowPaint,
    );

    // 2. Mediasuela con degradado vertical
    final midsolePath = Path()
      ..moveTo(50, 120)
      ..cubicTo(38, 126, 33, 142, 41, 153)
      ..cubicTo(52, 165, 70, 169, 90, 169)
      ..lineTo(252, 169)
      ..cubicTo(280, 168, 300, 160, 307, 149)
      ..cubicTo(312, 141, 304, 136, 292, 136)
      ..lineTo(62, 118)
      ..close();

    final midsoleBounds = midsolePath.getBounds();
    final midsolePaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.white, sole, sole2],
        stops: const [0.0, 0.55, 1.0],
      ).createShader(midsoleBounds);
    canvas.drawPath(midsolePath, midsolePaint);

    // 3. Suela exterior
    final outsolePath = Path()
      ..moveTo(41, 153)
      ..cubicTo(52, 165, 70, 169, 90, 169)
      ..lineTo(252, 169)
      ..cubicTo(280, 168, 300, 160, 307, 149)
      ..lineTo(304, 143)
      ..cubicTo(296, 155, 278, 162, 252, 162)
      ..lineTo(90, 162)
      ..cubicTo(72, 162, 54, 158, 45, 148)
      ..close();
    canvas.drawPath(outsolePath, Paint()..color = out);

    // 4. Ranuras de tracción de la suela
    final treadPaint = Paint()
      ..color = out.withValues(alpha: 0.4)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    for (final x in [92.0, 120.0, 148.0, 176.0, 204.0, 232.0]) {
      canvas.drawLine(Offset(x, 162), Offset(x, 169), treadPaint);
    }

    // 5. Upper principal con degradado diagonal
    final upperPath = Path()
      ..moveTo(52, 121)
      ..cubicTo(44, 98, 48, 76, 64, 66)
      ..cubicTo(71, 62, 78, 63, 83, 68)
      ..lineTo(106, 85)
      ..cubicTo(114, 91, 124, 91, 132, 85)
      ..lineTo(149, 74)
      ..cubicTo(182, 85, 230, 103, 266, 118)
      ..cubicTo(282, 125, 291, 130, 293, 136)
      ..lineTo(54, 124)
      ..close();

    final upperBounds = upperPath.getBounds();
    final upperPaint = Paint()
      ..shader = LinearGradient(
        begin: const Alignment(-0.5, -1.0),
        end: const Alignment(0.1, 1.0),
        colors: [up2, up],
      ).createShader(upperBounds);
    canvas.drawPath(upperPath, upperPaint);

    // 6. Puntera reforzada
    final toePath = Path()
      ..moveTo(240, 108)
      ..cubicTo(264, 118, 286, 128, 293, 136)
      ..lineTo(250, 133)
      ..cubicTo(247, 124, 244, 115, 240, 108)
      ..close();
    canvas.drawPath(toePath, Paint()..color = up2.withValues(alpha: 0.75));

    // 7. Franja de acento lateral principal
    final accentMain = Path()
      ..moveTo(100, 126)
      ..cubicTo(134, 119, 172, 113, 214, 109);
    canvas.drawPath(
      accentMain,
      Paint()
        ..color = acc
        ..strokeWidth = 12
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke,
    );

    // 8. Franja de acento secundaria
    final accentSecondary = Path()
      ..moveTo(218, 110)
      ..cubicTo(230, 111, 239, 114, 246, 118);
    canvas.drawPath(
      accentSecondary,
      Paint()
        ..color = acc.withValues(alpha: 0.5)
        ..strokeWidth = 8
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke,
    );

    // 9. Refuerzo de talón
    final heelPath = Path()
      ..moveTo(52, 121)
      ..cubicTo(44, 98, 48, 76, 64, 66)
      ..relativeLineTo(11, 8)
      ..relativeCubicTo(-12, 9, -17, 27, -15, 48)
      ..close();
    canvas.drawPath(heelPath, Paint()..color = acc.withValues(alpha: 0.65));

    // 10. Lengüeta
    final tonguePath = Path()
      ..moveTo(81, 68)
      ..relativeCubicTo(-6, -4, -6, -13, 1, -17)
      ..relativeLineTo(18, -10)
      ..relativeCubicTo(7, -4, 14, 1, 15, 9)
      ..relativeLineTo(3, 17)
      ..relativeLineTo(-27, 11)
      ..close();
    canvas.drawPath(tonguePath, Paint()..color = up2);

    // 11. Cuello del tobillo
    final collarPath = Path()
      ..moveTo(83, 68)
      ..relativeLineTo(23, 17)
      ..relativeCubicTo(8, 6, 18, 6, 26, 0)
      ..relativeLineTo(17, -11)
      ..relativeLineTo(-3, -6)
      ..relativeLineTo(-16, 10)
      ..relativeCubicTo(-6, 4, -13, 4, -19, 0)
      ..lineTo(88, 62)
      ..close();
    canvas.drawPath(collarPath, Paint()..color = up.withValues(alpha: 0.9));

    // 12. Pasadores
    final lacePaint = Paint()
      ..color = lace
      ..strokeWidth = 3.6
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    canvas.drawLine(const Offset(114, 88), const Offset(133, 77), lacePaint);
    canvas.drawLine(const Offset(128, 94), const Offset(148, 83), lacePaint);
    canvas.drawLine(const Offset(142, 100), const Offset(162, 88), lacePaint);
    canvas.drawLine(const Offset(156, 106), const Offset(176, 94), lacePaint);

    // 13. Detalle circular del talón
    canvas.drawCircle(
      const Offset(66, 90),
      3,
      Paint()..color = lace.withValues(alpha: 0.8),
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant ShoePainter oldDelegate) =>
      oldDelegate.colorway != colorway;
}

/// Resuelve la foto de producto en 3 niveles:
/// 1) `imageUrl` remoto via CachedNetworkImage
/// 2) Asset local `assets/products/<productId>-<colorwayId>.webp`
/// 3) Respaldo vectorial `ShoePainter`
class ProductShoeArt extends StatelessWidget {
  const ProductShoeArt({
    super.key,
    required this.colorway,
    this.productId,
    this.imageUrl,
  });

  final Colorway colorway;
  final String? productId;
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    final fallback = CustomPaint(
      painter: ShoePainter(colorway: colorway),
      size: Size.infinite,
    );

    final url = imageUrl;
    if (url != null && url.isNotEmpty) {
      return CachedNetworkImage(
        imageUrl: url,
        fit: BoxFit.contain,
        errorWidget: (_, _, _) => fallback,
        placeholder: (_, _) => fallback,
      );
    }

    final assetKey = productId ?? 'featured';
    final localAssetPath = 'assets/products/$assetKey-${colorway.id}.webp';

    return Image.asset(
      localAssetPath,
      fit: BoxFit.contain,
      gaplessPlayback: true,
      errorBuilder: (_, _, _) => fallback,
    );
  }
}
