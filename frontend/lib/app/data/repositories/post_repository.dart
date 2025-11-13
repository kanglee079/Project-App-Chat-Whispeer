import 'package:get/get.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';
import '../models/post_model.dart';

class PostRepository {
  final _apiClient = Get.find<ApiClient>();

  Future<List<PostModel>> getPosts({
    String? topicId,
    int page = 1,
    int limit = 20,
  }) async {
    final queryParams = <String, dynamic>{
      'page': page,
      'limit': limit,
    };
    if (topicId != null) {
      queryParams['topicId'] = topicId;
    }
    final response = await _apiClient.get(
      ApiEndpoints.posts,
      queryParameters: queryParams,
    );
    final List<dynamic> data = response.data['data'] ?? [];
    return data.map((json) => PostModel.fromJson(json)).toList();
  }

  Future<PostModel> getPostById(String id) async {
    final response = await _apiClient.get(ApiEndpoints.postDetail(id));
    return PostModel.fromJson(response.data['data']);
  }

  Future<PostModel> createPost({
    required String topicId,
    required String content,
    List<String> tags = const [],
  }) async {
    final response = await _apiClient.post(
      ApiEndpoints.posts,
      data: {
        'topicId': topicId,
        'content': content,
        'tags': tags,
      },
    );
    return PostModel.fromJson(response.data['data']);
  }
}

