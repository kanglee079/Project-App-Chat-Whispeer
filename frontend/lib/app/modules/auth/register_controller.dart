import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/repositories/auth_repository.dart';
import '../../routes/app_routes.dart';
import '../../core/utils/snackbar_utils.dart';

class RegisterController extends GetxController {
  final _authRepository = Get.find<AuthRepository>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nicknameController = TextEditingController();
  final isLoading = false.obs;

  Future<void> register() async {
    if (emailController.text.isEmpty ||
        passwordController.text.isEmpty ||
        nicknameController.text.isEmpty) {
      SnackbarUtils.showError('all_fields_required'.tr);
      return;
    }

    if (passwordController.text.length < 6) {
      SnackbarUtils.showError('password_min_length'.tr);
      return;
    }

    try {
      isLoading.value = true;
      // Get anonymous user ID if exists
      final anonymousUserId = _authRepository.getUserId();
      await _authRepository.register(
        email: emailController.text.trim(),
        password: passwordController.text,
        nickname: nicknameController.text.trim(),
        anonymousUserId: anonymousUserId,
      );
      Get.offAllNamed(AppRoutes.HOME);
      SnackbarUtils.showSuccess('register_success'.tr);
    } catch (e) {
      SnackbarUtils.showError(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void goToLogin() {
    Get.back();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    nicknameController.dispose();
    super.onClose();
  }
}

