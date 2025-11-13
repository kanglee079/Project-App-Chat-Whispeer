import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/repositories/auth_repository.dart';
import '../../routes/app_routes.dart';
import '../../core/utils/snackbar_utils.dart';

class LoginController extends GetxController {
  final _authRepository = Get.find<AuthRepository>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final isLoading = false.obs;

  Future<void> login() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      SnackbarUtils.showError('email_password_required'.tr);
      return;
    }

    try {
      isLoading.value = true;
      // Get anonymous user ID if exists
      final anonymousUserId = _authRepository.getUserId();
      await _authRepository.login(
        email: emailController.text.trim(),
        password: passwordController.text,
        anonymousUserId: anonymousUserId,
      );
      Get.offAllNamed(AppRoutes.HOME);
      SnackbarUtils.showSuccess('login_success'.tr);
    } catch (e) {
      SnackbarUtils.showError(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void goToRegister() {
    Get.toNamed(AppRoutes.REGISTER);
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}

