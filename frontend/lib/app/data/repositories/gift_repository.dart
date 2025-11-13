import 'package:get/get.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';
import '../models/gift_model.dart';

class GiftRepository {
  final _apiClient = Get.find<ApiClient>();

  Future<List<GiftModel>> getAllGifts() async {
    final response = await _apiClient.get(ApiEndpoints.gifts);
    final List<dynamic> data = response.data['data'] ?? [];
    return data.map((json) => GiftModel.fromJson(json)).toList();
  }

  Future<Map<String, dynamic>> sendGift({
    required String giftId,
    required String targetType, // 'post' | 'user'
    required String targetId,
  }) async {
    final response = await _apiClient.post(
      ApiEndpoints.sendGift,
      data: {
        'giftId': giftId,
        'targetType': targetType,
        'targetId': targetId,
      },
    );
    return response.data['data'];
  }
}

