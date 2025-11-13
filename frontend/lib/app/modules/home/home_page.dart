import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../routes/app_routes.dart';
import 'home_controller.dart';
import '../posts/post_list_page.dart';
import '../ai_chat/ai_chat_page.dart';
import '../profile/profile_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    return Obx(
      () => Scaffold(
        body: IndexedStack(
          index: controller.currentIndex.value,
          children: const [
            PostListPage(),
            AIChatPage(),
            ProfilePage(),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: controller.currentIndex.value,
          onTap: controller.changeTab,
          type: BottomNavigationBarType.fixed,
          items: [
            BottomNavigationBarItem(
              icon: const Icon(Icons.home),
              label: 'home'.tr,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.chat_bubble_outline),
              label: 'ai_chat'.tr,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.person_outline),
              label: 'profile'.tr,
            ),
          ],
        ),
        floatingActionButton: controller.currentIndex.value == 0
            ? FloatingActionButton(
                onPressed: () => Get.toNamed(AppRoutes.CREATE_POST),
                child: const Icon(Icons.add),
              )
            : null,
      ),
    );
  }
}

