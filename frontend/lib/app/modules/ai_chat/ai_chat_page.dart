import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/widgets/loading_indicator.dart';
import '../../core/widgets/empty_state.dart';
import 'ai_chat_controller.dart';

class AIChatPage extends StatelessWidget {
  const AIChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AIChatController>();
    return Scaffold(
      appBar: AppBar(
        title: Text('ai_chat'.tr),
        actions: [
          Obx(
            () => Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: Text(
                  '${controller.remainingQuota.value}/${controller.dailyLimit.value}',
                  style: const TextStyle(fontSize: 14),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Obx(
        () => controller.isLoading.value
            ? const LoadingIndicator()
            : controller.requiresLogin.value
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.lock_outline,
                            size: 64,
                            color: Theme.of(context).primaryColor,
                          ),
                          const SizedBox(height: 24),
                          Text(
                            'login_required'.tr,
                            style: Theme.of(context).textTheme.headlineSmall,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'login_required_message'.tr,
                            style: Theme.of(context).textTheme.bodyMedium,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 32),
                          ElevatedButton(
                            onPressed: controller.goToLogin,
                            child: Text('login'.tr),
                          ),
                        ],
                      ),
                    ),
                  )
                : Column(
                    children: [
                      Expanded(
                        child: controller.messages.isEmpty
                            ? EmptyState(
                                message: 'Bắt đầu trò chuyện với AI trị liệu',
                                icon: Icons.chat_bubble_outline,
                              )
                            : ListView.builder(
                            padding: const EdgeInsets.all(16),
                            itemCount: controller.messages.length,
                            itemBuilder: (context, index) {
                              final message = controller.messages[index];
                              final isUser = message.isUser;
                              return Align(
                                alignment: isUser
                                    ? Alignment.centerRight
                                    : Alignment.centerLeft,
                                child: Container(
                                  margin: const EdgeInsets.only(bottom: 12),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: isUser
                                        ? Theme.of(context).primaryColor
                                        : Colors.grey[300],
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Text(
                                    message.content,
                                    style: TextStyle(
                                      color: isUser ? Colors.white : Colors.black87,
                                    ),
                                  ),
                                ),
                              );
                            },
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
                            controller: controller.messageController,
                            decoration: InputDecoration(
                              hintText: 'type_message'.tr,
                              enabled: controller.remainingQuota.value > 0,
                            ),
                            onSubmitted: (_) => controller.sendMessage(),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Obx(
                          () => IconButton(
                            onPressed: controller.isSending.value ||
                                    controller.remainingQuota.value <= 0
                                ? null
                                : controller.sendMessage,
                            icon: controller.isSending.value
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(strokeWidth: 2),
                                  )
                                : const Icon(Icons.send),
                          ),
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

