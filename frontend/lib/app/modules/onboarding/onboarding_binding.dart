import 'package:get/get.dart';

import '../../data/repositories/auth_repository.dart';
import 'onboarding_controller.dart';

class OnboardingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AuthRepository());
    Get.lazyPut(() => OnboardingController());
  }
}
