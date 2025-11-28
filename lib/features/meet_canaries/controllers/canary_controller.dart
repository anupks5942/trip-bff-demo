import 'package:get/get.dart';

import '../data/canary_repository.dart';
import '../data/canary_user_model.dart';

enum MatchCategory { mirrorTwin, mirror, twin, none }

class CanaryController extends GetxController {
  CanaryController(this._repository);

  final CanaryRepository _repository;

  final RxList<CanaryUser> allUsers = <CanaryUser>[].obs;
  final RxList<CanaryUser> suggestedUsers = <CanaryUser>[].obs;
  final Rx<CanaryUser?> selectedUser = Rx<CanaryUser?>(null);
  final RxBool isLoading = true.obs;
  final RxnString errorMessage = RxnString();

  CanaryUser get currentUser => _repository.currentUser;

  @override
  void onInit() {
    super.onInit();
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    try {
      isLoading.value = true;
      errorMessage.value = null;
      final users = await _repository.getAllUsers();
      _applySortedUsers(users);
    } catch (error) {
      allUsers.clear();
      suggestedUsers.clear();
      errorMessage.value = 'Couldn\'t load canaries. Tap to retry.';
    } finally {
      isLoading.value = false;
    }
  }

  void selectUser(CanaryUser user) {
    selectedUser.value = user;
  }

  MatchCategory matchCategoryFor(CanaryUser user) {
    final isMirror = user.isMirrorWith(currentUser);
    final isTwin = user.isTwinWith(currentUser);
    if (isMirror && isTwin) {
      return MatchCategory.mirrorTwin;
    }
    if (isMirror) {
      return MatchCategory.mirror;
    }
    if (isTwin) {
      return MatchCategory.twin;
    }
    return MatchCategory.none;
  }

  void _applySortedUsers(List<CanaryUser> users) {
    final sorted = List<CanaryUser>.from(users)
      ..sort((a, b) {
        final priority = _priorityFor(a).compareTo(_priorityFor(b));
        if (priority != 0) {
          return priority;
        }
        final onlineComparison = (b.isOnline ? 1 : 0) - (a.isOnline ? 1 : 0);
        if (onlineComparison != 0) {
          return onlineComparison;
        }
        return a.name.compareTo(b.name);
      });
    allUsers.assignAll(sorted);
    suggestedUsers.assignAll(sorted.take(3));
  }

  int _priorityFor(CanaryUser user) {
    final isMirror = user.isMirrorWith(currentUser);
    final isTwin = user.isTwinWith(currentUser);
    if (isMirror && isTwin) {
      return 0;
    }
    if (isMirror) {
      return 1;
    }
    if (isTwin) {
      return 2;
    }
    return 3;
  }
}
