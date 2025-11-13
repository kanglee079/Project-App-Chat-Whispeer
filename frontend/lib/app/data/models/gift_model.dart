class GiftModel {
  final String id;
  final String name;
  final String icon;
  final int priceCoins;

  GiftModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.priceCoins,
  });

  factory GiftModel.fromJson(Map<String, dynamic> json) {
    return GiftModel(
      id: json['id']?.toString() ?? json['_id']?.toString() ?? '',
      name: json['name'] ?? '',
      icon: json['icon'] ?? '',
      priceCoins: json['priceCoins'] ?? 0,
    );
  }
}

