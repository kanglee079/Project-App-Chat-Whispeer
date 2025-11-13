import 'package:get/get.dart';

import '../../data/repositories/comment_repository.dart';
import '../../data/repositories/post_repository.dart';
import 'post_detail_controller.dart';

class PostDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PostRepository());
    Get.lazyPut(() => CommentRepository());
    Get.lazyPut(() => PostDetailController());
  }
}
