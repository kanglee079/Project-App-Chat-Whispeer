import 'package:get/get.dart';
import '../../data/models/wallet_model.dart';
import '../../data/repositories/wallet_repository.dart';
import '../../core/utils/snackbar_utils.dart';

class WalletController extends GetxController {
  final _walletRepository = Get.find<WalletRepository>();
  final wallet = Rxn<WalletModel>();
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadWallet();
  }

  Future<void> loadWallet() async {
    try {
      isLoading.value = true;
      final result = await _walletRepository.getWallet();
      wallet.value = result;
    } catch (e) {
      SnackbarUtils.showError(e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}

