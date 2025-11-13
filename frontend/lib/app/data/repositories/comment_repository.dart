import 'package:get/get.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';
import '../models/comment_model.dart';

class CommentRepository {
  final _apiClient = Get.find<ApiClient>();

  Future<List<CommentModel>> getCommentsByPostId(String postId) async {
    final response = await _apiClient.get(ApiEndpoints.postComments(postId));
    final List<dynamic> data = response.data['data'] ?? [];
    return data.map((json) => CommentModel.fromJson(json)).toList();
  }

  Future<CommentModel> createComment({
    required String postId,
    required String content,
  }) async {
    final response = await _apiClient.post(
      ApiEndpoints.postComments(postId),
      data: {'content': content},
    );
    return CommentModel.fromJson(response.data['data']);
  }
}

