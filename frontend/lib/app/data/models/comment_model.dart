import 'user_model.dart';

class CommentModel {
  final String id;
  final String postId;
  final dynamic userId; // Can be String or UserModel
  final String content;
  final int likeCount;
  final DateTime createdAt;

  CommentModel({
    required this.id,
    required this.postId,
    required this.userId,
    required this.content,
    required this.likeCount,
    required this.createdAt,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      id: json['id']?.toString() ?? json['_id']?.toString() ?? '',
      postId: json['postId'] is Map
          ? json['postId']['_id']?.toString() ?? ''
          : json['postId']?.toString() ?? '',
      userId: json['userId'] is Map
          ? UserModel.fromJson(json['userId'])
          : json['userId']?.toString() ?? '',
      content: json['content'] ?? '',
      likeCount: json['likeCount'] ?? 0,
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

