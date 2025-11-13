import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../core/widgets/avatar_widget.dart';
import '../../routes/app_routes.dart';
import 'profile_controller.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();
    final isDark = Get.isDarkMode;

    return Scaffold(
      appBar: AppBar(
        title: Text('profile'.tr),
        elevation: 0,
      ),
      body: Obx(
        () => controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : RefreshIndicator(
                onRefresh: controller.loadUserInfo,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    children: [
                      // User Info Card
                      Container(
                        margin: const EdgeInsets.all(16),
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: controller.currentUser.value?.isAnonymous == false
                                ? AppColors.successGradient
                                : AppColors.warmGradient,
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            AvatarWidget(
                              imageUrl: controller.currentUser.value?.avatarUrl ?? '',
                              size: 80,
                              fallbackText: controller.currentUser.value?.nickname.isNotEmpty == true
                                  ? controller.currentUser.value!.nickname[0]
                                  : 'A',
                            ),
                            const SizedBox(height: 16),
                            Text(
                              controller.currentUser.value?.nickname ?? 'Anonymous',
                              style: AppTextStyles.heading2.copyWith(
                                color: Colors.white,
                              ),
                            ),
                            if (controller.currentUser.value?.email != null) ...[
                              const SizedBox(height: 8),
                              Text(
                                controller.currentUser.value!.email!,
                                style: AppTextStyles.body2.copyWith(
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _buildStatItem(
                                  icon: Icons.account_balance_wallet,
                                  label: 'coins'.tr,
                                  value: '${controller.currentUser.value?.coins ?? 0}',
                                  isDark: isDark,
                                ),
                                const SizedBox(width: 24),
                                _buildStatItem(
                                  icon: Icons.star,
                                  label: controller.currentUser.value?.isPro == true ? 'pro'.tr : 'free'.tr,
                                  value: '',
                                  isDark: isDark,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      // Menu Items
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.darkCard : AppColors.lightCard,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            ListTile(
                              leading: Icon(
                                Icons.account_balance_wallet_outlined,
                                color: isDark ? AppColors.darkPrimary : AppColors.lightPrimary,
                              ),
                              title: Text('wallet'.tr),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () => Get.toNamed(AppRoutes.WALLET),
                            ),
                            Divider(
                              height: 1,
                              color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
                            ),
                            ListTile(
                              leading: Icon(
                                Icons.settings_outlined,
                                color: isDark ? AppColors.darkPrimary : AppColors.lightPrimary,
                              ),
                              title: Text('settings'.tr),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () => Get.toNamed(AppRoutes.SETTINGS),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Logout Button
                      if (controller.currentUser.value?.isAnonymous == false)
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 16),
                          child: ListTile(
                            leading: const Icon(Icons.logout, color: Colors.red),
                            title: Text(
                              'logout'.tr,
                              style: const TextStyle(color: Colors.red),
                            ),
                            onTap: () {
                              Get.dialog(
                                AlertDialog(
                                  title: Text('logout'.tr),
                                  content: Text('confirm_logout'.tr),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Get.back(),
                                      child: Text('cancel'.tr),
                                    ),
                                    ElevatedButton(
                                      onPressed: () {
                                        Get.back();
                                        controller.logout();
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.red,
                                        foregroundColor: Colors.white,
                                      ),
                                      child: Text('logout'.tr),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String label,
    required String value,
    required bool isDark,
  }) {
    return Column(
      children: [
        Icon(icon, color: Colors.white70, size: 24),
        const SizedBox(height: 4),
        if (value.isNotEmpty)
          Text(
            value,
            style: AppTextStyles.bodyBold.copyWith(color: Colors.white),
          ),
        Text(
          label,
          style: AppTextStyles.caption.copyWith(color: Colors.white70),
        ),
      ],
    );
  }
}
