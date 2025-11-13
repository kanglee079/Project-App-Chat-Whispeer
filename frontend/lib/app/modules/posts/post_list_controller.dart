import 'package:get/get.dart';
import '../../data/models/post_model.dart';
import '../../data/repositories/post_repository.dart';
import '../../core/utils/snackbar_utils.dart';
import '../../routes/app_routes.dart';

class PostListController extends GetxController {
  final _postRepository = Get.find<PostRepository>();
  final posts = <PostModel>[].obs;
  final isLoading = false.obs;
  String? topicId;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>?;
    topicId = args?['topicId'] as String?;
    loadPosts();
  }

  Future<void> loadPosts() async {
    try {
      isLoading.value = true;
      final result = await _postRepository.getPosts(topicId: topicId);
      posts.value = result;
    } catch (e) {
      SnackbarUtils.showError(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void openPostDetail(String postId) {
    Get.toNamed(AppRoutes.POST_DETAIL, parameters: {'id': postId});
  }
}

