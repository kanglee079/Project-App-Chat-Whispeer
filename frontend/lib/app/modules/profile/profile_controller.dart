import 'package:get/get.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/models/user_model.dart';
import '../../routes/app_routes.dart';
import '../../core/utils/snackbar_utils.dart';

class ProfileController extends GetxController {
  final _authRepository = Get.find<AuthRepository>();
  final currentUser = Rxn<UserModel>();
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserInfo();
  }

  Future<void> loadUserInfo() async {
    try {
      isLoading.value = true;
      final user = await _authRepository.getCurrentUser();
      currentUser.value = user;
    } catch (e) {
      SnackbarUtils.showError(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void logout() async {
    await _authRepository.logout();
    Get.offAllNamed(AppRoutes.ONBOARDING);
  }
}
