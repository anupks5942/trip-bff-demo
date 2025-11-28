import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';

import '../controllers/match_controller.dart';
import '../data/canary_user_model.dart';
import '../views/profile_screen.dart';
import 'ui_constants.dart';

Future<void> showMatchingBottomSheet(BuildContext context, CanaryUser user) {
  final matchController = Get.find<MatchController>();
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) =>
        _MatchingBottomSheet(user: user, matchController: matchController),
  );
}

class _MatchingBottomSheet extends StatefulWidget {
  const _MatchingBottomSheet({
    required this.user,
    required this.matchController,
  });

  final CanaryUser user;
  final MatchController matchController;

  @override
  State<_MatchingBottomSheet> createState() => _MatchingBottomSheetState();
}

class _MatchingBottomSheetState extends State<_MatchingBottomSheet> {
  bool _matched = false;
  bool _success = false;

  @override
  void initState() {
    super.initState();
    _startMatchingFlow();
  }

  Future<void> _startMatchingFlow() async {
    final result = await widget.matchController.startMatching(widget.user);
    if (!mounted) {
      return;
    }
    setState(() {
      _matched = true;
      _success = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final radius = const Radius.circular(32);
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.only(topLeft: radius, topRight: radius),
        child: Container(
          color: const Color(0xFF121212),
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
          child: AnimatedSwitcher(
            duration: 300.ms,
            child: _matched
                ? _SuccessContent(user: widget.user, success: _success)
                : _LoadingContent(theme: theme, userName: widget.user.name),
          ),
        ),
      ),
    );
  }
}

class _LoadingContent extends StatelessWidget {
  const _LoadingContent({required this.theme, required this.userName});

  final ThemeData theme;
  final String userName;

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey('loading'),
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Matching...',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 16),
        CircularProgressIndicator(
              valueColor: const AlwaysStoppedAnimation<Color>(kAccentColor),
            )
            .animate(onPlay: (controller) => controller.repeat())
            .scale(duration: 400.ms),
        const SizedBox(height: 20),
        Text(
          'Finding the best vibe with $userName',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(color: Colors.white70),
        ),
      ],
    );
  }
}

class _SuccessContent extends StatelessWidget {
  const _SuccessContent({required this.user, required this.success});

  final CanaryUser user;
  final bool success;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final title = success
        ? 'Yes! You matched with ${user.name} 🎉'
        : 'Hmm, let\'s try again later';
    final body = success
        ? 'You can now view their profile and start practicing.'
        : 'Something went off-beat. Maybe give it another go?';
    return Animate(
      key: const ValueKey('success'),
      effects: [
        FadeEffect(duration: 250.ms),
        MoveEffect(
          begin: const Offset(0, 18),
          end: Offset.zero,
          duration: 300.ms,
        ),
      ],
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            body,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(color: Colors.white70),
          ),
          const SizedBox(height: 24),
          if (success)
            ElevatedButton(
              onPressed: () {
                Get.back();
                Get.toNamed(ProfileScreen.routeName, arguments: user);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kAccentColor,
                foregroundColor: Colors.black,
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text('View Profile'),
            ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () => Get.back(),
            child: Text(success ? 'Not now' : 'Close'),
          ),
        ],
      ),
    );
  }
}
