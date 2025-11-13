import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/ai_message_model.dart';
import '../../data/repositories/ai_chat_repository.dart';
import '../../routes/app_routes.dart';
import '../../core/utils/snackbar_utils.dart';

class AIChatController extends GetxController {
  final _aiChatRepository = Get.find<AIChatRepository>();
  final messages = <AIMessageModel>[].obs;
  final remainingQuota = 0.obs;
  final dailyLimit = 10.obs;
  final isLoading = false.obs;
  final isSending = false.obs;
  final messageController = TextEditingController();
  final requiresLogin = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadSession();
  }

  Future<void> loadSession() async {
    try {
      isLoading.value = true;
      final result = await _aiChatRepository.getSession();
      messages.value = result['messages'] as List<AIMessageModel>;
      remainingQuota.value = result['remainingQuota'] as int;
      dailyLimit.value = result['dailyLimit'] as int;
      requiresLogin.value = false;
    } catch (e) {
      final errorMsg = e.toString().toLowerCase();
      if (errorMsg.contains('login') || errorMsg.contains('register') || errorMsg.contains('403')) {
        requiresLogin.value = true;
      } else {
        SnackbarUtils.showError(e.toString());
      }
    } finally {
      isLoading.value = false;
    }
  }

  void goToLogin() {
    Get.toNamed(AppRoutes.LOGIN);
  }

  Future<void> sendMessage() async {
    if (messageController.text.trim().isEmpty) return;
    if (remainingQuota.value <= 0) {
      SnackbarUtils.showError('Daily quota reached');
      return;
    }

    final userMessage = messageController.text.trim();
    messageController.clear();

    try {
      isSending.value = true;
      final result = await _aiChatRepository.sendMessage(userMessage);
      messages.add(result['userMessage'] as AIMessageModel);
      messages.add(result['assistantMessage'] as AIMessageModel);
      remainingQuota.value = result['remainingQuota'] as int;
      dailyLimit.value = result['dailyLimit'] as int;
    } catch (e) {
      SnackbarUtils.showError(e.toString());
    } finally {
      isSending.value = false;
    }
  }

  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }
}

