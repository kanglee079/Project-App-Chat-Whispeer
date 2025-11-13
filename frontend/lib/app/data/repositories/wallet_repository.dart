import 'package:get/get.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';
import '../models/wallet_model.dart';

class WalletRepository {
  final _apiClient = Get.find<ApiClient>();

  Future<WalletModel> getWallet() async {
    final response = await _apiClient.get(ApiEndpoints.wallet);
    return WalletModel.fromJson(response.data['data']);
  }
}

