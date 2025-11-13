import 'package:get/get.dart';

import '../../data/repositories/auth_repository.dart';
import 'profile_controller.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AuthRepository());
    Get.lazyPut(() => ProfileController());
  }
}
