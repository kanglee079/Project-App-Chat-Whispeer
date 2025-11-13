import 'package:get/get.dart';
import '../../data/models/topic_model.dart';
import '../../data/repositories/topic_repository.dart';
import '../../core/utils/snackbar_utils.dart';

class TopicsController extends GetxController {
  final _topicRepository = Get.find<TopicRepository>();
  final topics = <TopicModel>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadTopics();
  }

  Future<void> loadTopics() async {
    try {
      isLoading.value = true;
      final result = await _topicRepository.getAllTopics();
      topics.value = result;
    } catch (e) {
      SnackbarUtils.showError(e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}

