import 'package:get/get.dart';

import '../../data/repositories/ai_chat_repository.dart';
import 'ai_chat_controller.dart';

class AIChatBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AIChatRepository());
    Get.lazyPut(() => AIChatController());
  }
}
