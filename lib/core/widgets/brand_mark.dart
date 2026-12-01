import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/widgets/z_icons.dart';
import 'package:zapas/features/catalog/domain/entities/brand.dart';

/// Muestra el logo oficial desde `assets/brands/<id>.svg` si existe;
/// en caso contrario renderiza la insignia con la inicial de la marca.
class BrandMark extends StatefulWidget {
  const BrandMark({
    super.key,
    required this.brand,
    required this.color,
    this.compact = false,
  });

  final Brand brand;
  final Color color;
  final bool compact;

  @override
  State<BrandMark> createState() => _BrandMarkState();
}

class _BrandMarkState extends State<BrandMark> {
  static final Map<String, bool> _svgExistsCache = {};
  bool _hasSvg = false;

  String get _assetPath => 'assets/brands/${widget.brand.id}.svg';

  static const Set<String> _bundledBrands = {
    'vektor',
    'nomada',
    'atlas',
    'kuro',
    'rayo',
  };

  @override
  void initState() {
    super.initState();
    _hasSvg = _bundledBrands.contains(widget.brand.id);
    if (!_hasSvg) {
      _checkSvg();
    }
  }

  @override
  void didUpdateWidget(covariant BrandMark oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.brand.id != widget.brand.id) {
      _hasSvg = _bundledBrands.contains(widget.brand.id);
      if (!_hasSvg) {
        _checkSvg();
      }
    }
  }

  Future<void> _checkSvg() async {
    if (widget.brand.isAll) return;
    if (_svgExistsCache.containsKey(_assetPath)) {
      if (mounted) setState(() => _hasSvg = _svgExistsCache[_assetPath]!);
      return;
    }
    try {
      await rootBundle.load(_assetPath);
      _svgExistsCache[_assetPath] = true;
    } catch (_) {
      _svgExistsCache[_assetPath] = false;
    }
    if (mounted) {
      setState(() => _hasSvg = _svgExistsCache[_assetPath]!);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.brand.isAll) {
      return ZIcon(
        ZIconName.brandAll,
        size: widget.compact ? 18 : 24,
        color: widget.color,
      );
    }

    if (_hasSvg) {
      final sz = widget.compact ? 19.0 : 28.0;
      return SvgPicture.asset(
        _assetPath,
        width: sz,
        height: sz,
        colorFilter: ColorFilter.mode(widget.color, BlendMode.srcIn),
      );
    }

    final initial = widget.brand.badgeInitial ??
        (widget.brand.name.isNotEmpty
            ? widget.brand.name.substring(0, 1).toUpperCase()
            : 'Z');

    if (widget.compact) {
      return Container(
        width: 19,
        height: 19,
        decoration: BoxDecoration(
          color: ZColors.card2,
          borderRadius: BorderRadius.circular(6),
        ),
        alignment: Alignment.center,
        child: Text(
          initial,
          style: ZTypography.inter(
            fontSize: 10.5,
            fontWeight: FontWeight.w800,
            color: ZColors.ink2,
          ),
        ),
      );
    }

    return Text(
      initial,
      style: ZTypography.inter(
        fontSize: 17,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.04 * 17,
        color: widget.color,
      ),
    );
  }
}
