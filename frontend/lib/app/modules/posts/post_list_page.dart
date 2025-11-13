import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/widgets/loading_indicator.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/post_card.dart';
import 'post_list_controller.dart';

class PostListPage extends StatelessWidget {
  const PostListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PostListController>();
    return Obx(
      () => controller.isLoading.value
          ? const LoadingIndicator()
          : controller.posts.isEmpty
              ? EmptyState(message: 'no_posts'.tr)
              : RefreshIndicator(
                  onRefresh: controller.loadPosts,
                  child: ListView.builder(
                    itemCount: controller.posts.length,
                    itemBuilder: (context, index) {
                      final post = controller.posts[index];
                      return PostCard(
                        post: post,
                        onTap: () => controller.openPostDetail(post.id),
                      );
                    },
                  ),
                ),
    );
  }
}

