import 'package:get/get.dart';
import '../../routes/app_routes.dart';
import '../../core/utils/snackbar_utils.dart';
import '../../data/repositories/auth_repository.dart';

class OnboardingController extends GetxController {
  final _authRepository = Get.find<AuthRepository>();
  final isLoading = false.obs;

  void createAnonymousUser() async {
    try {
      isLoading.value = true;
      await _authRepository.createAnonymousUser();
      Get.offAllNamed(AppRoutes.HOME);
    } catch (e) {
      SnackbarUtils.showError(e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}

