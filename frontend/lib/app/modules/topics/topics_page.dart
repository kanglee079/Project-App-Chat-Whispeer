import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/widgets/empty_state.dart';
import '../../core/widgets/loading_indicator.dart';
// import '../../modules/posts/post_list_page.dart';
import '../../routes/app_routes.dart';
import 'topics_controller.dart';

class TopicsPage extends StatelessWidget {
  const TopicsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TopicsController>();
    return Scaffold(
      appBar: AppBar(title: Text('topics'.tr)),
      body: Obx(
        () => controller.isLoading.value
            ? const LoadingIndicator()
            : controller.topics.isEmpty
                ? EmptyState(message: 'no_topics'.tr)
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: controller.topics.length,
                    itemBuilder: (context, index) {
                      final topic = controller.topics[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          title: Text(topic.name),
                          subtitle: Text(topic.description),
                          onTap: () {
                            Get.toNamed(
                              AppRoutes.POST_LIST,
                              arguments: {'topicId': topic.id},
                            );
                          },
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}
