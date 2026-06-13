class PrizeModel {
  final int id;
  final String name;
  final String type;
  final int chance;
  final int value;
  final bool isBuyable;
  final int priceInPoints;
  final String icon;
  final String description;
  PrizeModel({
    required this.description,
    required this.icon,
    required this.priceInPoints,
    required this.id,
    required this.isBuyable,
    required this.name,
    required this.type,
    required this.chance,
    required this.value,
  });

  factory PrizeModel.fromJson(Map<String, dynamic> json) {
    return PrizeModel(
      description: json['description'] ?? 'قريبا سيتم اضافة الوصف',
      icon: json['icon_url'],
      priceInPoints: json['price_in_points'] ?? 0,
      isBuyable: json['is_buyable'] == 1 ? true : false,
      id: json['id'],
      name: json['name'],
      type: json['type'],
      chance: json['chance'],
      value: json['value'],
    );
  }
}
