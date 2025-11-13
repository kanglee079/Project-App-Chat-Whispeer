import 'package:get/get.dart';
import 'home_controller.dart';
import '../posts/post_list_binding.dart';
import '../ai_chat/ai_chat_binding.dart';
import '../profile/profile_binding.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController());
    // Initialize bindings for child pages
    PostListBinding().dependencies();
    AIChatBinding().dependencies();
    ProfileBinding().dependencies();
  }
}

