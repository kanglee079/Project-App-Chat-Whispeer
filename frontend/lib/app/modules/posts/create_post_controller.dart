import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/topic_model.dart';
import '../../data/repositories/post_repository.dart';
import '../../data/repositories/topic_repository.dart';
import '../../core/utils/snackbar_utils.dart';

class CreatePostController extends GetxController {
  final _postRepository = Get.find<PostRepository>();
  final _topicRepository = Get.find<TopicRepository>();
  final topics = <TopicModel>[].obs;
  final selectedTopicId = Rxn<String>();
  final contentController = TextEditingController();
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadTopics();
  }

  Future<void> loadTopics() async {
    try {
      final result = await _topicRepository.getAllTopics();
      topics.value = result;
      if (result.isNotEmpty) {
        selectedTopicId.value = result.first.id;
      }
    } catch (e) {
      SnackbarUtils.showError(e.toString());
    }
  }

  Future<void> createPost() async {
    if (selectedTopicId.value == null) {
      SnackbarUtils.showError('Please select a topic');
      return;
    }
    if (contentController.text.trim().isEmpty) {
      SnackbarUtils.showError('Please enter content');
      return;
    }

    try {
      isLoading.value = true;
      await _postRepository.createPost(
        topicId: selectedTopicId.value!,
        content: contentController.text.trim(),
      );
      SnackbarUtils.showSuccess('Post created');
      Get.back();
    } catch (e) {
      SnackbarUtils.showError(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    contentController.dispose();
    super.onClose();
  }
}

