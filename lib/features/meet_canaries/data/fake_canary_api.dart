import 'dart:async';
import 'dart:math';

import 'canary_user_model.dart';

class FakeCanaryApi {
  FakeCanaryApi() : _random = Random();

  final Random _random;

  final List<CanaryUser> _users = [
    const CanaryUser(
      id: 'mateo',
      name: 'Mateo Alvarez',
      age: 28,
      countryFlag: '🇪🇸',
      photoUrl:
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=900&q=80',
      speaks: ['Spanish'],
      learns: ['English'],
      isOnline: true,
    ),
    const CanaryUser(
      id: 'elena',
      name: 'Elena Rossi',
      age: 26,
      countryFlag: '🇮🇹',
      photoUrl:
          'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=900&q=80',
      speaks: ['English'],
      learns: ['French'],
      isOnline: false,
    ),
    const CanaryUser(
      id: 'maya',
      name: 'Maya Laurent',
      age: 29,
      countryFlag: '🇫🇷',
      photoUrl:
          'https://images.unsplash.com/photo-1521572267360-ee0c2909d518?auto=format&fit=crop&w=900&q=80',
      speaks: ['English', 'French'],
      learns: ['English', 'French'],
      isOnline: true,
    ),
    const CanaryUser(
      id: 'sofia',
      name: 'Sofia Martinez',
      age: 24,
      countryFlag: '🇲🇽',
      photoUrl:
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=900&q=80',
      speaks: ['French'],
      learns: ['Spanish'],
      isOnline: true,
    ),
    const CanaryUser(
      id: 'noah',
      name: 'Noah Clarke',
      age: 31,
      countryFlag: '🇬🇧',
      photoUrl:
          'https://images.unsplash.com/photo-1544723795-3fb6469f5b39?auto=format&fit=crop&w=900&q=80',
      speaks: ['English', 'Spanish'],
      learns: ['Spanish'],
      isOnline: false,
    ),
    const CanaryUser(
      id: 'luisa',
      name: 'Luisa Fernández',
      age: 27,
      countryFlag: '🇦🇷',
      photoUrl:
          'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?auto=format&fit=crop&w=900&q=80',
      speaks: ['Spanish', 'French'],
      learns: ['French'],
      isOnline: true,
    ),
  ];

  Future<List<CanaryUser>> fetchUsers() async {
    await Future.delayed(const Duration(milliseconds: 700));
    if (_random.nextInt(10) == 0) {
      throw Exception('Network hiccup');
    }
    return List<CanaryUser>.unmodifiable(_users);
  }

  Future<bool> createMatch(String currentUserId, String targetUserId) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }
}
