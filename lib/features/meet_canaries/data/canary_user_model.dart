const Map<String, String> languageFlags = {
  'English': '🇬🇧',
  'French': '🇫🇷',
  'Spanish': '🇪🇸',
};

class CanaryUser {
  const CanaryUser({
    required this.id,
    required this.name,
    required this.age,
    required this.countryFlag,
    required this.photoUrl,
    required this.speaks,
    required this.learns,
    required this.isOnline,
  });

  final String id;
  final String name;
  final int age;
  final String countryFlag;
  final String photoUrl;
  final List<String> speaks;
  final List<String> learns;
  final bool isOnline;

  bool isMirrorWith(CanaryUser other) {
    final speaksOtherLearns = other.learns.toSet().intersection(speaks.toSet());
    final learnsOtherSpeaks = other.speaks.toSet().intersection(learns.toSet());
    return speaksOtherLearns.isNotEmpty && learnsOtherSpeaks.isNotEmpty;
  }

  bool isTwinWith(CanaryUser other) {
    final sharedSpeaks = speaks.toSet().intersection(other.speaks.toSet());
    final sharedLearns = learns.toSet().intersection(other.learns.toSet());
    return sharedSpeaks.isNotEmpty && sharedLearns.isNotEmpty;
  }

  String composeSpeaksLine() {
    final flags = speaks.map((lang) => languageFlags[lang] ?? lang).join(' ');
    return 'Speak $flags';
  }

  String composeLearnsLine() {
    final flags = learns.map((lang) => languageFlags[lang] ?? lang).join(' ');
    return 'Learn $flags';
  }
}
