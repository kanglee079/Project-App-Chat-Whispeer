import 'package:get/get.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';
import '../models/topic_model.dart';

class TopicRepository {
  final _apiClient = Get.find<ApiClient>();

  Future<List<TopicModel>> getAllTopics() async {
    final response = await _apiClient.get(ApiEndpoints.topics);
    final List<dynamic> data = response.data['data'] ?? [];
    return data.map((json) => TopicModel.fromJson(json)).toList();
  }
}

