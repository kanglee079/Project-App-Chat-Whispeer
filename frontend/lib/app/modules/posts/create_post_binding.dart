import 'package:get/get.dart';
import 'create_post_controller.dart';
import '../../data/repositories/post_repository.dart';
import '../../data/repositories/topic_repository.dart';

class CreatePostBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PostRepository());
    Get.lazyPut(() => TopicRepository());
    Get.lazyPut(() => CreatePostController());
  }
}

