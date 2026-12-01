import 'package:equatable/equatable.dart';

class Colorway extends Equatable {
  const Colorway({
    required this.id,
    required this.name,
    required this.upperHex,
    required this.upperLightHex,
    required this.accentHex,
    this.soleHex = 0xFFF4F2EE,
    this.soleDarkHex = 0xFFD4D0C9,
    this.outsoleHex = 0xFF15141A,
    this.laceHex = 0xFFFFFFFF,
  });

  final String id;
  final String name;
  final int upperHex;
  final int upperLightHex;
  final int accentHex;
  final int soleHex;
  final int soleDarkHex;
  final int outsoleHex;
  final int laceHex;

  @override
  List<Object?> get props => [
        id,
        name,
        upperHex,
        upperLightHex,
        accentHex,
        soleHex,
        soleDarkHex,
        outsoleHex,
        laceHex,
      ];
}
