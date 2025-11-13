import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/utils/date_time_utils.dart';
import '../../core/widgets/avatar_widget.dart';
import '../../core/widgets/comment_tile.dart';
import '../../core/widgets/loading_indicator.dart';
import 'post_detail_controller.dart';

class PostDetailPage extends StatelessWidget {
  const PostDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PostDetailController>();
    return Scaffold(
      appBar: AppBar(title: Text('posts'.tr)),
      body: Obx(
        () => controller.isLoading.value
            ? const LoadingIndicator()
            : controller.post.value == null
                ? const Center(child: Text('Không tìm thấy bài viết'))
                : Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  AvatarWidget(
                                    imageUrl:
                                        controller.post.value!.userAvatarUrl,
                                    size: 48,
                                    fallbackText: controller
                                            .post.value!.userNickname.isNotEmpty
                                        ? controller.post.value!.userNickname[0]
                                        : 'A',
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          controller.post.value!.userNickname,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        Text(
                                          DateTimeUtils.timeAgo(
                                            controller.post.value!.createdAt,
                                          ),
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
                              const SizedBox(height: 16),
                              Text(
                                controller.post.value!.content,
                                style: const TextStyle(fontSize: 16),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  Icon(Icons.favorite_outline,
                                      size: 18, color: Colors.grey[600]),
                                  const SizedBox(width: 4),
                                  Text('${controller.post.value!.likeCount}'),
                                  const SizedBox(width: 16),
                                  Icon(Icons.comment_outlined,
                                      size: 18, color: Colors.grey[600]),
                                  const SizedBox(width: 4),
                                  Text(
                                      '${controller.post.value!.commentCount}'),
                                ],
                              ),
                              const Divider(height: 32),
                              Text(
                                'comments'.tr,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 16),
                              controller.isCommentLoading.value
                                  ? const LoadingIndicator()
                                  : controller.comments.isEmpty
                                      ? Text('no_comments'.tr)
                                      : ListView.builder(
                                          shrinkWrap: true,
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          itemCount: controller.comments.length,
                                          itemBuilder: (context, index) {
                                            return CommentTile(
                                              comment:
                                                  controller.comments[index],
                                            );
                                          },
                                        ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 4,
                              offset: const Offset(0, -2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: controller.commentController,
                                decoration: InputDecoration(
                                  hintText: 'add_comment'.tr,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            IconButton(
                              onPressed: controller.addComment,
                              icon: const Icon(Icons.send),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
      ),
    );
  }
}
