class SizeGuideRow {
  const SizeGuideRow({
    required this.eu,
    required this.cm,
    required this.us,
  });

  final int eu;
  final double cm;
  final double us;

  String get usFormatted =>
      us == us.truncateToDouble() ? us.toInt().toString() : us.toString();
}

abstract final class ZSizes {
  static const List<int> all = [38, 39, 40, 41, 42, 43, 44, 45];

  static const int preferredDefault = 42;

  static const List<SizeGuideRow> guide = [
    SizeGuideRow(eu: 38, cm: 24.0, us: 5.5),
    SizeGuideRow(eu: 39, cm: 24.7, us: 6.5),
    SizeGuideRow(eu: 40, cm: 25.4, us: 7.0),
    SizeGuideRow(eu: 41, cm: 26.0, us: 8.0),
    SizeGuideRow(eu: 42, cm: 26.7, us: 8.5),
    SizeGuideRow(eu: 43, cm: 27.3, us: 9.5),
    SizeGuideRow(eu: 44, cm: 28.0, us: 10.0),
    SizeGuideRow(eu: 45, cm: 28.6, us: 11.0),
  ];
}
