import 'package:get/get.dart';
import '../../data/repositories/auth_repository.dart';
import 'settings_controller.dart';

class SettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AuthRepository());
    Get.lazyPut(() => SettingsController());
  }
}

