class UserModel {
  final String id;
  final String? email;
  final String nickname;
  final String avatarUrl;
  final String bio;
  final bool isPro;
  final int coins;
  final bool isAnonymous;

  UserModel({
    required this.id,
    this.email,
    required this.nickname,
    required this.avatarUrl,
    required this.bio,
    required this.isPro,
    required this.coins,
    required this.isAnonymous,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id']?.toString() ?? json['_id']?.toString() ?? '',
      email: json['email'] as String?,
      nickname: json['nickname'] ?? '',
      avatarUrl: json['avatarUrl'] ?? '',
      bio: json['bio'] ?? '',
      isPro: json['isPro'] ?? false,
      coins: json['coins'] ?? 0,
      isAnonymous: json['isAnonymous'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'nickname': nickname,
      'avatarUrl': avatarUrl,
      'bio': bio,
      'isPro': isPro,
      'coins': coins,
      'isAnonymous': isAnonymous,
    };
  }
}

