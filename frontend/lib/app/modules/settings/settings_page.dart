import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import 'settings_controller.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SettingsController>();
    final isDark = Get.isDarkMode;

    return Scaffold(
      appBar: AppBar(
        title: Text('settings'.tr),
        elevation: 0,
      ),
      body: Obx(
        () {
          // Show loading if checking auth status
          if (controller.currentUser.value == null && controller.isLoggedIn.value) {
            return const Center(child: CircularProgressIndicator());
          }
          
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Auth Section
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: controller.isLoggedIn.value
                        ? AppColors.successGradient
                        : AppColors.warmGradient,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: controller.isLoggedIn.value && controller.currentUser.value != null
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.check_circle, color: Colors.white),
                              const SizedBox(width: 8),
                              Text(
                                'registered_user'.tr,
                                style: AppTextStyles.heading3.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            controller.currentUser.value?.email ?? '',
                            style: AppTextStyles.body1.copyWith(
                              color: Colors.white70,
                            ),
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton(
                              onPressed: controller.logout,
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white,
                                side: const BorderSide(color: Colors.white),
                              ),
                              child: Text('logout'.tr),
                            ),
                          ),
                        ],
                      )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.info_outline, color: Colors.white),
                            const SizedBox(width: 8),
                            Text(
                              'anonymous_mode'.tr,
                              style: AppTextStyles.heading3.copyWith(
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'anonymous_mode_desc'.tr,
                          style: AppTextStyles.body2.copyWith(
                            color: Colors.white70,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: controller.goToLogin,
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  side: const BorderSide(color: Colors.white),
                                ),
                                child: Text('login'.tr),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: controller.goToRegister,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: AppColors.lightPrimary,
                                ),
                                child: Text('register'.tr),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
            ),
            const SizedBox(height: 24),
            // Settings Section
            Container(
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkCard : AppColors.lightCard,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(
                      Icons.dark_mode_outlined,
                      color: isDark ? AppColors.darkPrimary : AppColors.lightPrimary,
                    ),
                    title: Text('dark_mode'.tr),
                    trailing: Switch(
                      value: controller.isDarkMode.value,
                      onChanged: (_) => controller.toggleTheme(),
                    ),
                  ),
                  Divider(
                    height: 1,
                    color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
                  ),
                  ListTile(
                    leading: Icon(
                      Icons.language_outlined,
                      color: isDark ? AppColors.darkPrimary : AppColors.lightPrimary,
                    ),
                    title: Text('language'.tr),
                    subtitle: Text(
                      controller.language.value == 'vi_VN' ? 'Tiếng Việt' : 'English',
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Get.dialog(
                        AlertDialog(
                          title: Text('select_language'.tr),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ListTile(
                                title: const Text('Tiếng Việt'),
                                onTap: () {
                                  controller.changeLanguage('vi_VN');
                                  Get.back();
                                },
                              ),
                              ListTile(
                                title: const Text('English'),
                                onTap: () {
                                  controller.changeLanguage('en_US');
                                  Get.back();
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // About Section
            Container(
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkCard : AppColors.lightCard,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(
                      Icons.description_outlined,
                      color: isDark ? AppColors.darkPrimary : AppColors.lightPrimary,
                    ),
                    title: Text('terms_of_service'.tr),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      // TODO: Show terms
                    },
                  ),
                  Divider(
                    height: 1,
                    color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
                  ),
                  ListTile(
                    leading: Icon(
                      Icons.privacy_tip_outlined,
                      color: isDark ? AppColors.darkPrimary : AppColors.lightPrimary,
                    ),
                    title: Text('privacy_policy'.tr),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      // TODO: Show privacy policy
                    },
                  ),
                ],
              ),
            ),
          ],
        );
        },
      ),
    );
  }
}

