import 'package:get/get.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';

class ReportRepository {
  final _apiClient = Get.find<ApiClient>();

  Future<void> createReport({
    required String targetType, // 'post' | 'comment' | 'user'
    required String targetId,
    required String reason,
  }) async {
    await _apiClient.post(
      ApiEndpoints.report,
      data: {
        'targetType': targetType,
        'targetId': targetId,
        'reason': reason,
      },
    );
  }
}

