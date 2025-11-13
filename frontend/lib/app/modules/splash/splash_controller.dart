import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../routes/app_routes.dart';
import '../../config/app_constants.dart';

class SplashController extends GetxController {
  final _storage = GetStorage();

  @override
  void onInit() {
    super.onInit();
    _checkAuth();
  }

  void _checkAuth() async {
    try {
      await Future.delayed(const Duration(seconds: 2));
      final token = _storage.read<String>(AppConstants.tokenKey);
      if (token != null && token.isNotEmpty) {
        Get.offAllNamed(AppRoutes.HOME);
      } else {
        Get.offAllNamed(AppRoutes.ONBOARDING);
      }
    } catch (e) {
      // If any error occurs, go to onboarding
      print('Splash error: $e');
      Get.offAllNamed(AppRoutes.ONBOARDING);
    }
  }
}

