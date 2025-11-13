import 'package:flutter/material.dart';

import '../../core/utils/date_time_utils.dart';
import '../../data/models/comment_model.dart';
import 'avatar_widget.dart';

class CommentTile extends StatelessWidget {
  final CommentModel comment;

  const CommentTile({
    super.key,
    required this.comment,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AvatarWidget(
            imageUrl: comment.userAvatarUrl,
            size: 32,
            fallbackText:
                comment.userNickname.isNotEmpty ? comment.userNickname[0] : 'A',
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  comment.userNickname,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(comment.content),
                const SizedBox(height: 4),
                Text(
                  DateTimeUtils.timeAgo(comment.createdAt),
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
