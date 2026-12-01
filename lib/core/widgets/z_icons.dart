import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum ZIconName {
  home,
  search,
  heart,
  heartFilled,
  bag,
  back,
  chev,
  down,
  close,
  plus,
  minus,
  check,
  star,
  starOutline,
  user,
  mail,
  lock,
  eye,
  eyeOff,
  filter,
  trash,
  truck,
  pin,
  card,
  ticket,
  ruler,
  logout,
  bell,
  edit,
  box,
  apple,
  google,
  brandAll,
  emptyBox,
}

class ZIcon extends StatelessWidget {
  const ZIcon(
    this.name, {
    super.key,
    this.size = 22,
    this.color,
    this.strokeWidth = 1.8,
  });

  final ZIconName name;
  final double size;
  final Color? color;
  final double strokeWidth;

  static ZIconName fromKey(String key) {
    return switch (key) {
      'truck' => ZIconName.truck,
      'ticket' => ZIconName.ticket,
      'bell' => ZIconName.bell,
      'box' => ZIconName.box,
      'heart' => ZIconName.heart,
      'pin' => ZIconName.pin,
      'card' => ZIconName.card,
      'apple' => ZIconName.apple,
      _ => ZIconName.box,
    };
  }

  @override
  Widget build(BuildContext context) {
    final resolvedColor = color ?? IconTheme.of(context).color ?? Colors.white;
    final hex = _toHex(resolvedColor);
    final svg = _buildSvg(name, hex, strokeWidth);

    if (name == ZIconName.emptyBox) {
      return SvgPicture.string(
        svg,
        width: size,
        height: size * (110 / 120),
        fit: BoxFit.contain,
      );
    }

    return SvgPicture.string(
      svg,
      width: size,
      height: size,
      fit: BoxFit.contain,
    );
  }

  static String _toHex(Color c) {
    final r = (c.r * 255).round().toRadixString(16).padLeft(2, '0');
    final g = (c.g * 255).round().toRadixString(16).padLeft(2, '0');
    final b = (c.b * 255).round().toRadixString(16).padLeft(2, '0');
    return '#$r$g$b';
  }

  static String _wrap(String inner, String hex, double sw) {
    return '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" '
        'fill="none" stroke="$hex" stroke-width="$sw" '
        'stroke-linecap="round" stroke-linejoin="round">$inner</svg>';
  }

  static String _buildSvg(ZIconName name, String hex, double sw) {
    return switch (name) {
      ZIconName.home => _wrap(
          '<path d="M4 10.6 12 4l8 6.6V20h-5.4v-5.3H9.4V20H4v-9.4Z"/>',
          hex,
          sw,
        ),
      ZIconName.search => _wrap(
          '<circle cx="11" cy="11" r="7"/><path d="M16.5 16.5 21 21"/>',
          hex,
          sw,
        ),
      ZIconName.heart => _wrap(
          '<path d="M12 20s-7.5-4.6-7.5-9.4A4.1 4.1 0 0 1 12 8a4.1 4.1 0 0 1 7.5 2.6C19.5 15.4 12 20 12 20Z"/>',
          hex,
          sw,
        ),
      ZIconName.heartFilled =>
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" '
            'fill="$hex" stroke="$hex" stroke-width="$sw" '
            'stroke-linecap="round" stroke-linejoin="round">'
            '<path d="M12 20s-7.5-4.6-7.5-9.4A4.1 4.1 0 0 1 12 8a4.1 4.1 0 0 1 7.5 2.6C19.5 15.4 12 20 12 20Z"/></svg>',
      ZIconName.bag => _wrap(
          '<path d="M5.5 8h13l1 12.5h-15L5.5 8Z"/><path d="M9 10V6.8a3 3 0 0 1 6 0V10"/>',
          hex,
          sw,
        ),
      ZIconName.back => _wrap(
          '<path d="M14.5 5 8 12l6.5 7"/>',
          hex,
          sw,
        ),
      ZIconName.chev => _wrap(
          '<path d="M9.5 5 16 12l-6.5 7"/>',
          hex,
          sw,
        ),
      ZIconName.down => _wrap(
          '<path d="M5 9.5 12 16l7-6.5"/>',
          hex,
          sw,
        ),
      ZIconName.close => _wrap(
          '<path d="M6 6 18 18M18 6 6 18"/>',
          hex,
          sw,
        ),
      ZIconName.plus => _wrap(
          '<path d="M12 5.5v13M5.5 12h13"/>',
          hex,
          sw,
        ),
      ZIconName.minus => _wrap(
          '<path d="M5.5 12h13"/>',
          hex,
          sw,
        ),
      ZIconName.check => _wrap(
          '<path d="m5 12.5 4.8 4.8L19 7.6"/>',
          hex,
          sw,
        ),
      ZIconName.star =>
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">'
            '<path d="m12 3.6 2.7 5.5 6 .9-4.3 4.2 1 6-5.4-2.8-5.4 2.8 1-6L3.3 10l6-.9L12 3.6Z" '
            'fill="$hex" stroke="none"/></svg>',
      ZIconName.starOutline => _wrap(
          '<path d="m12 3.6 2.7 5.5 6 .9-4.3 4.2 1 6-5.4-2.8-5.4 2.8 1-6L3.3 10l6-.9L12 3.6Z"/>',
          hex,
          sw,
        ),
      ZIconName.user => _wrap(
          '<circle cx="12" cy="8.2" r="3.9"/><path d="M4.8 20.2a7.2 7.2 0 0 1 14.4 0"/>',
          hex,
          sw,
        ),
      ZIconName.mail => _wrap(
          '<rect x="3" y="5.5" width="18" height="13" rx="3"/><path d="m4 7 8 6 8-6"/>',
          hex,
          sw,
        ),
      ZIconName.lock => _wrap(
          '<rect x="4.5" y="10" width="15" height="10.5" rx="3"/><path d="M8 10V7.5a4 4 0 0 1 8 0V10"/>',
          hex,
          sw,
        ),
      ZIconName.eye => _wrap(
          '<path d="M2.5 12S6 5.5 12 5.5 21.5 12 21.5 12 18 18.5 12 18.5 2.5 12 2.5 12Z"/><circle cx="12" cy="12" r="3.2"/>',
          hex,
          sw,
        ),
      ZIconName.eyeOff => _wrap(
          '<path d="M9.9 5.9A9.6 9.6 0 0 1 12 5.7c6 0 9.5 6.3 9.5 6.3a17 17 0 0 1-3 3.8M6.4 7.9A17 17 0 0 0 2.5 12s3.5 6.3 9.5 6.3a9.3 9.3 0 0 0 3.6-.7"/><path d="M9.8 9.9a3.2 3.2 0 0 0 4.4 4.4"/><path d="M3.5 3.5 20.5 20.5"/>',
          hex,
          sw,
        ),
      ZIconName.filter => _wrap(
          '<path d="M3.5 6h17M6.5 12h11M10 18h4"/>',
          hex,
          sw,
        ),
      ZIconName.trash => _wrap(
          '<path d="M4.5 6.5h15M9 6.5V4h6v2.5M6.5 6.5 7.5 20h9l1-13.5"/>',
          hex,
          sw,
        ),
      ZIconName.truck => _wrap(
          '<path d="M2.8 6.5h10.4v9.8H2.8V6.5Z"/><path d="M13.2 10h3.4l3.6 3.3v3h-7V10Z"/><circle cx="7" cy="18.4" r="1.9"/><circle cx="17" cy="18.4" r="1.9"/>',
          hex,
          sw,
        ),
      ZIconName.pin => _wrap(
          '<path d="M12 21s6.5-6.1 6.5-10.6a6.5 6.5 0 0 0-13 0C5.5 14.9 12 21 12 21Z"/><circle cx="12" cy="10.2" r="2.4"/>',
          hex,
          sw,
        ),
      ZIconName.card => _wrap(
          '<rect x="2.8" y="5.5" width="18.4" height="13" rx="2.6"/><path d="M2.8 10h18.4"/>',
          hex,
          sw,
        ),
      ZIconName.ticket => _wrap(
          '<path d="M3.5 7.5h17v3.2a1.8 1.8 0 0 0 0 3.6v3.2h-17v-3.2a1.8 1.8 0 0 0 0-3.6V7.5Z"/><path d="M13.5 8.6v1.7m0 3.4v1.7"/>',
          hex,
          sw,
        ),
      ZIconName.ruler => _wrap(
          '<rect x="2.5" y="8.5" width="19" height="7" rx="2"/><path d="M7 8.5v3M11 8.5v4.5M15 8.5v3M19 8.5v4.5"/>',
          hex,
          sw,
        ),
      ZIconName.logout => _wrap(
          '<path d="M14 7.5V5.2H4.5v13.6H14V16.5"/><path d="M10 12h9.5m0 0-3-3m3 3-3 3"/>',
          hex,
          sw,
        ),
      ZIconName.bell => _wrap(
          '<path d="M18 15.5V10a6 6 0 1 0-12 0v5.5L4.5 18h15L18 15.5Z"/><path d="M9.5 21h5"/>',
          hex,
          sw,
        ),
      ZIconName.edit => _wrap(
          '<path d="M16.5 4.5 19.5 7.5 9 18H6v-3L16.5 4.5Z"/>',
          hex,
          sw,
        ),
      ZIconName.box => _wrap(
          '<path d="M3.5 7.5 12 3.5l8.5 4v9L12 20.5 3.5 16.5Z"/><path d="M3.5 7.5 12 11.5l8.5-4M12 11.5v9"/>',
          hex,
          sw,
        ),
      ZIconName.apple =>
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">'
            '<path d="M16.3 12.6c0-2.3 1.9-3.4 2-3.5-1.1-1.6-2.8-1.8-3.4-1.8-1.4-.2-2.8.9-3.5.9s-1.8-.8-3-.8c-1.5 0-3 .9-3.8 2.3-1.6 2.8-.4 7 1.2 9.3.8 1.1 1.7 2.4 2.9 2.3 1.2 0 1.6-.7 3-.7s1.8.7 3 .7c1.3 0 2.1-1.1 2.8-2.3.9-1.3 1.3-2.6 1.3-2.7 0 0-2.5-1-2.5-3.7Z" fill="$hex"/>'
            '<path d="M14.2 5.8c.6-.8 1.1-1.9 1-3-.9 0-2.1.6-2.8 1.5-.6.7-1.1 1.9-1 3 1 .1 2.1-.6 2.8-1.5Z" fill="$hex"/></svg>',
      ZIconName.google =>
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">'
            '<path d="M21.6 12.2c0-.7-.1-1.4-.2-2H12v3.9h5.4a4.6 4.6 0 0 1-2 3v2.5h3.2c1.9-1.7 3-4.3 3-7.4Z" fill="#4285F4"/>'
            '<path d="M12 22c2.7 0 5-.9 6.6-2.4l-3.2-2.5c-.9.6-2 1-3.4 1-2.6 0-4.8-1.8-5.6-4.1H3.1v2.6A10 10 0 0 0 12 22Z" fill="#34A853"/>'
            '<path d="M6.4 14c-.2-.6-.3-1.3-.3-2s.1-1.4.3-2V7.4H3.1a10 10 0 0 0 0 9.2L6.4 14Z" fill="#FBBC05"/>'
            '<path d="M12 5.9c1.5 0 2.8.5 3.8 1.5l2.8-2.8A10 10 0 0 0 3.1 7.4L6.4 10c.8-2.3 3-4.1 5.6-4.1Z" fill="#EA4335"/></svg>',
      ZIconName.brandAll =>
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">'
            '<circle cx="7" cy="7" r="2" fill="$hex"/><circle cx="12" cy="7" r="2" fill="$hex"/><circle cx="17" cy="7" r="2" fill="$hex"/>'
            '<circle cx="7" cy="12" r="2" fill="$hex"/><circle cx="12" cy="12" r="2" fill="$hex"/><circle cx="17" cy="12" r="2" fill="$hex"/>'
            '<circle cx="7" cy="17" r="2" fill="$hex"/><circle cx="12" cy="17" r="2" fill="$hex"/><circle cx="17" cy="17" r="2" fill="$hex"/></svg>',
      ZIconName.emptyBox =>
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 120 110">'
            '<path d="M10 34 60 12l50 22-50 22Z" fill="#2A2932"/>'
            '<path d="M10 34v44l50 22V56Z" fill="#1E1D25"/>'
            '<path d="M110 34v44l-50 22V56Z" fill="#17161D"/>'
            '<path d="M10 34 60 56l50-22-12-5-38 17-38-17Z" fill="#FF3B46" opacity=".9"/></svg>',
    };
  }
}
