import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/primary_button.dart';
import 'create_post_controller.dart';

class CreatePostPage extends StatelessWidget {
  const CreatePostPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CreatePostController>();
    return Scaffold(
      appBar: AppBar(title: Text('create_post'.tr)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Obx(
              () => DropdownButtonFormField<String>(
                value: controller.selectedTopicId.value,
                items: controller.topics.map((topic) {
                  return DropdownMenuItem(
                    value: topic.id,
                    child: Text(topic.name),
                  );
                }).toList(),
                onChanged: (value) {
                  controller.selectedTopicId.value = value;
                },
                decoration: InputDecoration(
                  labelText: 'topics'.tr,
                ),
              ),
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: controller.contentController,
              label: 'content'.tr,
              hint: 'Chia sẻ suy nghĩ của bạn...',
              maxLines: 10,
              maxLength: 5000,
            ),
            const Spacer(),
            Obx(
              () => PrimaryButton(
                text: 'create'.tr,
                onPressed: controller.createPost,
                isLoading: controller.isLoading.value,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
