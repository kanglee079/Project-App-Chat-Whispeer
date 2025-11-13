import 'package:get/get.dart';

import '../../data/repositories/post_repository.dart';
import 'post_list_controller.dart';

class PostListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PostRepository());
    Get.lazyPut(() => PostListController());
  }
}
