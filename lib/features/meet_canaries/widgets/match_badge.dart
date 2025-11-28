import 'package:flutter/material.dart';

import '../controllers/canary_controller.dart';

class MatchBadges extends StatelessWidget {
  const MatchBadges({
    super.key,
    required this.category,
    this.textStyle,
    this.alignment = Alignment.centerLeft,
  });

  final MatchCategory category;
  final TextStyle? textStyle;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final badges = _buildBadges(context);
    if (badges.isEmpty) {
      return const SizedBox.shrink();
    }
    return Align(
      alignment: alignment,
      child: Wrap(
        spacing: 8,
        runSpacing: 4,
        children: badges,
      ),
    );
  }

  List<Widget> _buildBadges(BuildContext context) {
    final theme = Theme.of(context);
    final style = textStyle ?? theme.textTheme.labelMedium;
    final badgeStyle = style?.copyWith(fontWeight: FontWeight.w600);
    final List<Widget> widgets = [];
    if (category == MatchCategory.mirror || category == MatchCategory.mirrorTwin) {
      widgets.add(_BadgeChip(label: '🪞 Mirror Canary', style: badgeStyle));
    }
    if (category == MatchCategory.twin || category == MatchCategory.mirrorTwin) {
      widgets.add(_BadgeChip(label: '👯‍♂️ Twin Canary', style: badgeStyle));
    }
    return widgets;
  }
}

class _BadgeChip extends StatelessWidget {
  const _BadgeChip({required this.label, this.style});

  final String label;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Text(label, style: style),
    );
  }
}
