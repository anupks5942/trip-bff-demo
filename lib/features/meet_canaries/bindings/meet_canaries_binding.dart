import 'package:get/get.dart';

import '../controllers/canary_controller.dart';
import '../controllers/match_controller.dart';
import '../data/canary_repository.dart';

class MeetCanariesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CanaryRepository>(() => CanaryRepository(), fenix: true);
    Get.lazyPut<CanaryController>(() => CanaryController(Get.find()));
    Get.lazyPut<MatchController>(() => MatchController(Get.find()));
  }
}
