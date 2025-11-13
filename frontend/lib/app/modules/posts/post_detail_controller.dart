import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/post_model.dart';
import '../../data/models/comment_model.dart';
import '../../data/repositories/post_repository.dart';
import '../../data/repositories/comment_repository.dart';
import '../../core/utils/snackbar_utils.dart';

class PostDetailController extends GetxController {
  final _postRepository = Get.find<PostRepository>();
  final _commentRepository = Get.find<CommentRepository>();
  final post = Rxn<PostModel>();
  final comments = <CommentModel>[].obs;
  final isLoading = false.obs;
  final isCommentLoading = false.obs;
  final commentController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    final uri = Get.parameters;
    final postId = uri['id'] ?? '';
    if (postId.isNotEmpty) {
      loadPost(postId);
      loadComments(postId);
    }
  }

  Future<void> loadPost(String postId) async {
    try {
      isLoading.value = true;
      final result = await _postRepository.getPostById(postId);
      post.value = result;
    } catch (e) {
      SnackbarUtils.showError(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadComments(String postId) async {
    try {
      isCommentLoading.value = true;
      final result = await _commentRepository.getCommentsByPostId(postId);
      comments.value = result;
    } catch (e) {
      SnackbarUtils.showError(e.toString());
    } finally {
      isCommentLoading.value = false;
    }
  }

  Future<void> addComment() async {
    if (commentController.text.trim().isEmpty) return;
    if (post.value == null) return;

    try {
      isCommentLoading.value = true;
      await _commentRepository.createComment(
        postId: post.value!.id,
        content: commentController.text.trim(),
      );
      commentController.clear();
      await loadComments(post.value!.id);
      await loadPost(post.value!.id);
      SnackbarUtils.showSuccess('Comment added');
    } catch (e) {
      SnackbarUtils.showError(e.toString());
    } finally {
      isCommentLoading.value = false;
    }
  }

  @override
  void onClose() {
    commentController.dispose();
    super.onClose();
  }
}

