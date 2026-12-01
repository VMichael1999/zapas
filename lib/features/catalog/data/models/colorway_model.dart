import 'package:zapas/features/catalog/domain/entities/colorway.dart';

class ColorwayModel extends Colorway {
  const ColorwayModel({
    required super.id,
    required super.name,
    required super.upperHex,
    required super.upperLightHex,
    required super.accentHex,
    super.soleHex,
    super.soleDarkHex,
    super.outsoleHex,
    super.laceHex,
  });

  factory ColorwayModel.fromJson(Map<String, dynamic> json) {
    return ColorwayModel(
      id: json['id'] as String,
      name: json['name'] as String,
      upperHex: json['upperHex'] as int,
      upperLightHex: json['upperLightHex'] as int,
      accentHex: json['accentHex'] as int,
      soleHex: json['soleHex'] as int? ?? 0xFFF4F2EE,
      soleDarkHex: json['soleDarkHex'] as int? ?? 0xFFD4D0C9,
      outsoleHex: json['outsoleHex'] as int? ?? 0xFF15141A,
      laceHex: json['laceHex'] as int? ?? 0xFFFFFFFF,
    );
  }
}
