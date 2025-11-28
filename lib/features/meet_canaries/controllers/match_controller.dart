import 'package:get/get.dart';

import '../data/canary_repository.dart';
import '../data/canary_user_model.dart';

class MatchController extends GetxController {
  MatchController(this._repository);

  final CanaryRepository _repository;
  final RxBool isMatching = false.obs;

  Future<bool> startMatching(CanaryUser user) async {
    if (isMatching.value) {
      return false;
    }
    isMatching.value = true;
    try {
      final result = await _repository.matchWithUser(user.id);
      return result;
    } finally {
      isMatching.value = false;
    }
  }
}
