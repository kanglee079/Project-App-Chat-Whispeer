class AIMessageModel {
  final String role; // 'user' or 'assistant'
  final String content;
  final DateTime createdAt;

  AIMessageModel({
    required this.role,
    required this.content,
    required this.createdAt,
  });

  factory AIMessageModel.fromJson(Map<String, dynamic> json) {
    return AIMessageModel(
      role: json['role'] ?? '',
      content: json['content'] ?? '',
      createdAt: json['createdAt'] != null
          ? (json['createdAt'] is String 
              ? DateTime.parse(json['createdAt']) 
              : DateTime.parse(json['createdAt'].toString()))
          : DateTime.now(),
    );
  }

  bool get isUser => role == 'user';
  bool get isAssistant => role == 'assistant';
}

