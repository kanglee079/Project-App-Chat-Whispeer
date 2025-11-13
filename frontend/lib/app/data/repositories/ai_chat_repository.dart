import 'package:get/get.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';
import '../models/ai_message_model.dart';

class AIChatRepository {
  final _apiClient = Get.find<ApiClient>();

  Future<Map<String, dynamic>> getSession() async {
    final response = await _apiClient.get(ApiEndpoints.aiChat);
    final data = response.data['data'];
    return {
      'messages': (data['messages'] as List<dynamic>?)
              ?.map((m) => AIMessageModel.fromJson(m))
              .toList() ??
          [],
      'remainingQuota': data['remainingQuota'] ?? 0,
      'dailyLimit': data['dailyLimit'] ?? 10,
    };
  }

  Future<Map<String, dynamic>> sendMessage(String message) async {
    final response = await _apiClient.post(
      '${ApiEndpoints.aiChat}/message',
      data: {'message': message},
    );
    final data = response.data['data'];
    return {
      'userMessage': AIMessageModel.fromJson(data['userMessage']),
      'assistantMessage': AIMessageModel.fromJson(data['assistantMessage']),
      'remainingQuota': data['remainingQuota'] ?? 0,
      'dailyLimit': data['dailyLimit'] ?? 10,
    };
  }
}

