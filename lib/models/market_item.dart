class MarketItem {
  final String name;
  final String emoji;
  final double pricePerKg;
  final double changePercent;
  final String unit;

  const MarketItem({
    required this.name,
    required this.emoji,
    required this.pricePerKg,
    required this.changePercent,
    required this.unit,
  });

  bool get isUp => changePercent >= 0;
}
