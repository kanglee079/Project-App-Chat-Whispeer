class WalletModel {
  final int coins;
  final bool isPro;
  final DateTime? proExpireAt;
  final List<TransactionModel> recentTransactions;

  WalletModel({
    required this.coins,
    required this.isPro,
    this.proExpireAt,
    required this.recentTransactions,
  });

  factory WalletModel.fromJson(Map<String, dynamic> json) {
    return WalletModel(
      coins: json['coins'] ?? 0,
      isPro: json['isPro'] ?? false,
      proExpireAt: json['proExpireAt'] != null
          ? (json['proExpireAt'] is String 
              ? DateTime.parse(json['proExpireAt']) 
              : DateTime.parse(json['proExpireAt'].toString()))
          : null,
      recentTransactions: (json['recentTransactions'] as List<dynamic>?)
              ?.map((t) => TransactionModel.fromJson(t))
              .toList() ??
          [],
    );
  }
}

class TransactionModel {
  final String id;
  final String type; // 'topup' | 'gift' | 'subscription'
  final int amount;
  final Map<String, dynamic> meta;
  final DateTime createdAt;

  TransactionModel({
    required this.id,
    required this.type,
    required this.amount,
    required this.meta,
    required this.createdAt,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id']?.toString() ?? json['_id']?.toString() ?? '',
      type: json['type'] ?? '',
      amount: json['amount'] ?? 0,
      meta: json['meta'] ?? {},
      createdAt: json['createdAt'] != null
          ? (json['createdAt'] is String 
              ? DateTime.parse(json['createdAt']) 
              : DateTime.parse(json['createdAt'].toString()))
          : DateTime.now(),
    );
  }
}

