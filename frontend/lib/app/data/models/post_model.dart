import 'user_model.dart';

class PostModel {
  final String id;
  final String topicId;
  final dynamic userId; // Can be String or UserModel
  final String content;
  final List<String> tags;
  final int likeCount;
  final int commentCount;
  final DateTime createdAt;

  PostModel({
    required this.id,
    required this.topicId,
    required this.userId,
    required this.content,
    required this.tags,
    required this.likeCount,
    required this.commentCount,
    required this.createdAt,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id']?.toString() ?? json['_id']?.toString() ?? '',
      topicId: json['topicId'] is Map
          ? json['topicId']['_id']?.toString() ?? ''
          : json['topicId']?.toString() ?? '',
      userId: json['userId'] is Map
          ? UserModel.fromJson(json['userId'])
          : json['userId']?.toString() ?? '',
      content: json['content'] ?? '',
      tags: List<String>.from(json['tags'] ?? []),
      likeCount: json['likeCount'] ?? 0,
      commentCount: json['commentCount'] ?? 0,
      createdAt: json['createdAt'] != null
          ? (json['createdAt'] is String 
              ? DateTime.parse(json['createdAt']) 
              : DateTime.parse(json['createdAt'].toString()))
          : DateTime.now(),
    );
  }

  String get userNickname {
    if (userId is UserModel) {
      return (userId as UserModel).nickname;
    }
    return 'Anonymous';
  }

  String get userAvatarUrl {
    if (userId is UserModel) {
      return (userId as UserModel).avatarUrl;
    }
    return '';
  }
}

