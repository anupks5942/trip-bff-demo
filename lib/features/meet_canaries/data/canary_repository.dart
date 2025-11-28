import 'fake_canary_api.dart';
import 'canary_user_model.dart';

class CanaryRepository {
  CanaryRepository({FakeCanaryApi? api}) : _api = api ?? FakeCanaryApi();

  final FakeCanaryApi _api;

  final CanaryUser currentUser = const CanaryUser(
    id: 'current',
    name: 'Sky Canary',
    age: 25,
    countryFlag: '🇨🇦',
    photoUrl:
        'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=900&q=80',
    speaks: ['English'],
    learns: ['French', 'Spanish'],
    isOnline: true,
  );

  Future<List<CanaryUser>> getAllUsers() => _api.fetchUsers();

  Future<bool> matchWithUser(String userId) =>
      _api.createMatch(currentUser.id, userId);
}
