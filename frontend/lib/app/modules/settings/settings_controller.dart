import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/models/user_model.dart';
import '../../routes/app_routes.dart';
import '../../config/app_constants.dart';
import '../../core/utils/snackbar_utils.dart';

class SettingsController extends GetxController {
  final _authRepository = Get.find<AuthRepository>();
  final _storage = GetStorage();
  final isDarkMode = false.obs;
  final language = 'vi_VN'.obs;
  final currentUser = Rxn<UserModel>();
  final isLoggedIn = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadSettings();
    // Use Future.microtask to avoid calling setState during build
    Future.microtask(() => checkAuthStatus());
  }

  void loadSettings() {
    // Load saved settings
    final savedTheme = _storage.read<bool>(AppConstants.themeKey);
    if (savedTheme != null) {
      isDarkMode.value = savedTheme;
      Get.changeThemeMode(savedTheme ? ThemeMode.dark : ThemeMode.light);
    }
  }

  Future<void> checkAuthStatus() async {
    final token = _authRepository.getToken();
    final userId = _authRepository.getUserId();
    isLoggedIn.value = token != null && userId != null;
    
    if (isLoggedIn.value) {
      try {
        final user = await _authRepository.getCurrentUser();
        currentUser.value = user;
        isLoggedIn.value = !user.isAnonymous;
      } catch (e) {
        // If error, user might be anonymous or token invalid
        isLoggedIn.value = false;
      }
    }
  }

  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    Get.changeThemeMode(
      isDarkMode.value ? ThemeMode.dark : ThemeMode.light,
    );
    _storage.write(AppConstants.themeKey, isDarkMode.value);
  }

  void changeLanguage(String lang) {
    language.value = lang;
    Get.updateLocale(Locale(lang.split('_')[0], lang.split('_')[1]));
    _storage.write(AppConstants.languageKey, lang);
  }

  void goToLogin() {
    Get.toNamed(AppRoutes.LOGIN);
  }

  void goToRegister() {
    Get.toNamed(AppRoutes.REGISTER);
  }

  Future<void> logout() async {
    try {
      await _authRepository.logout();
      isLoggedIn.value = false;
      currentUser.value = null;
      Get.offAllNamed(AppRoutes.ONBOARDING);
      SnackbarUtils.showSuccess('logout_success'.tr);
    } catch (e) {
      SnackbarUtils.showError(e.toString());
    }
  }
}

