import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';

import '../controllers/canary_controller.dart';
import '../widgets/canary_user_card.dart';
import '../widgets/matching_bottom_sheet.dart';
import '../widgets/suggested_canary_card.dart';
import '../widgets/ui_constants.dart';

class MeetCanariesScreen extends StatefulWidget {
  const MeetCanariesScreen({super.key});

  static const routeName = '/';

  @override
  State<MeetCanariesScreen> createState() => _MeetCanariesScreenState();
}

class _MeetCanariesScreenState extends State<MeetCanariesScreen> {
  final ScrollController _scrollController = ScrollController();
  final _allSectionKey = GlobalKey();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CanaryController>();
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(kAccentColor),
              ),
            );
          }

          if (controller.errorMessage.value != null) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    controller.errorMessage.value!,
                    style: theme.textTheme.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: controller.fetchUsers,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final users = controller.allUsers;
          final suggested = controller.suggestedUsers;

          return SingleChildScrollView(
            controller: _scrollController,
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 40 + 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Meet other canaries',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Connect and help each other practice',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Text(
                      'Suggested matches',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: _scrollToAll,
                      child: const Text('See all >'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                if (suggested.isEmpty)
                  const _SuggestedEmptyState()
                else
                  SizedBox(
                    height: 360,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: suggested.length,
                      padding: const EdgeInsets.only(right: 12),
                      separatorBuilder: (_, _) => const SizedBox(width: 20),
                      itemBuilder: (context, index) {
                        final user = suggested[index];
                        final category = controller.matchCategoryFor(user);
                        return Animate(
                          delay: (index * 120).ms,
                          effects: [
                            FadeEffect(duration: 380.ms, curve: Curves.easeOut),
                            MoveEffect(
                              begin: const Offset(0, 24),
                              end: Offset.zero,
                              duration: 420.ms,
                              curve: Curves.easeOut,
                            ),
                            ScaleEffect(
                              begin: const Offset(0.95, 0.95),
                              end: const Offset(1, 1),
                              duration: 420.ms,
                              curve: Curves.easeOut,
                            ),
                          ],
                          child: SuggestedCanaryCard(
                            user: user,
                            category: category,
                            onLearnTap: () {
                              controller.selectUser(user);
                              showMatchingBottomSheet(context, user);
                            },
                          ),
                        );
                      },
                    ),
                  ),
                const SizedBox(height: 36),
                Container(key: _allSectionKey),
                Text(
                  'All canaries',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 16),
                if (users.isEmpty)
                  _EmptyMatchesPlaceholder(theme: theme)
                else
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final user = users[index];
                      final category = controller.matchCategoryFor(user);
                      return Animate(
                        delay: (index * 90).ms,
                        effects: [
                          FadeEffect(duration: 320.ms, curve: Curves.easeOut),
                          MoveEffect(
                            begin: const Offset(0, 28),
                            end: Offset.zero,
                            duration: 360.ms,
                            curve: Curves.easeOut,
                          ),
                        ],
                        child: CanaryUserCard(
                          user: user,
                          category: category,
                          onLearnTap: () {
                            controller.selectUser(user);
                            showMatchingBottomSheet(context, user);
                          },
                        ),
                      );
                    },
                    separatorBuilder: (_, _) => const SizedBox(height: 20),
                    itemCount: users.length,
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }

  void _scrollToAll() {
    final context = _allSectionKey.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }
}

class _EmptyMatchesPlaceholder extends StatelessWidget {
  const _EmptyMatchesPlaceholder({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('🐤', style: theme.textTheme.displayMedium),
          const SizedBox(height: 12),
          Text(
            'No canaries match your languages yet.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'We will let you know once a perfect match lands.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}

class _SuggestedEmptyState extends StatelessWidget {
  const _SuggestedEmptyState();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('🪺', style: theme.textTheme.displayMedium),
          const SizedBox(height: 12),
          Text(
            'No top canaries right now',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'Keep exploring below while we hatch fresh matches for you.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
