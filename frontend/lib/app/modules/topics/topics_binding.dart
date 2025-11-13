import 'package:get/get.dart';

import '../../data/repositories/topic_repository.dart';
import 'topics_controller.dart';

class TopicsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TopicRepository());
    Get.lazyPut(() => TopicsController());
  }
}
