import 'package:flutter/material.dart';

import '../theme/tokens.dart';

/// Collectible-style card used across adventure, inventory, and pet-care surfaces.
class PkCard extends StatelessWidget {
  const PkCard({
    super.key,
    this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
  });

  final String? title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final cardContent = Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (leading != null) ...[
          leading!,
          const SizedBox(width: PockiSpacing.md),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (title != null)
                Text(
                  title!,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              if (subtitle != null) ...[
                if (title != null) const SizedBox(height: PockiSpacing.xs),
                Text(subtitle!, style: textTheme.bodyMedium),
              ],
            ],
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: PockiSpacing.md),
          trailing!,
        ],
      ],
    );

    final content = Padding(
      padding: const EdgeInsets.all(PockiSpacing.lg),
      child: cardContent,
    );

    if (onTap == null) {
      return DecoratedBox(decoration: _cardDecoration, child: content);
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: PockiRadius.lg,
        onTap: onTap,
        child: DecoratedBox(decoration: _cardDecoration, child: content),
      ),
    );
  }

  static const BoxDecoration _cardDecoration = BoxDecoration(
    color: PockiColors.surface,
    borderRadius: PockiRadius.lg,
    boxShadow: PockiShadows.sm,
  );
}

/// Tone options for the Pocki badge component.
enum PkBadgeTone { primary, secondary, success, warning, danger }

/// Badge with capsule silhouette referencing collectible badges and stickers.
class PkBadge extends StatelessWidget {
  const PkBadge({
    super.key,
    required this.label,
    this.tone = PkBadgeTone.primary,
  });

  final String label;
  final PkBadgeTone tone;

  @override
  Widget build(BuildContext context) {
    final colors = _colorsForTone(tone);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: PockiRadius.md,
        border: Border.all(color: colors.border, width: 1.2),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: PockiSpacing.md,
          vertical: PockiSpacing.xs,
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: colors.foreground,
                fontWeight: FontWeight.w700,
              ),
        ),
      ),
    );
  }

  _BadgeColors _colorsForTone(PkBadgeTone tone) {
    switch (tone) {
      case PkBadgeTone.primary:
        return const _BadgeColors(
          background: Color(0x1A2E7D32),
          border: PockiColors.primary,
          foreground: PockiColors.primary,
        );
      case PkBadgeTone.secondary:
        return const _BadgeColors(
          background: Color(0x1AFFB02E),
          border: PockiColors.secondary,
          foreground: PockiColors.onSecondary,
        );
      case PkBadgeTone.success:
        return const _BadgeColors(
          background: Color(0x1A2EC971),
          border: PockiColors.success,
          foreground: PockiColors.success,
        );
      case PkBadgeTone.warning:
        return const _BadgeColors(
          background: Color(0x1AFF8A00),
          border: PockiColors.warning,
          foreground: PockiColors.warning,
        );
      case PkBadgeTone.danger:
        return const _BadgeColors(
          background: Color(0x1AFF5D5D),
          border: PockiColors.danger,
          foreground: PockiColors.danger,
        );
    }
  }
}

class _BadgeColors {
  const _BadgeColors({
    required this.background,
    required this.border,
    required this.foreground,
  });

  final Color background;
  final Color border;
  final Color foreground;
}

/// Progress indicator wrappers so radial/linear share styling.
class PkProgress extends StatelessWidget {
  const PkProgress._({super.key, required this.type, this.value});

  factory PkProgress.linear({Key? key, double? value}) {
    return PkProgress._(key: key, type: _ProgressType.linear, value: value);
  }

  factory PkProgress.radial({Key? key, double? value}) {
    return PkProgress._(key: key, type: _ProgressType.radial, value: value);
  }

  final _ProgressType type;
  final double? value;

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case _ProgressType.linear:
        return ClipRRect(
          borderRadius: BorderRadius.circular(PockiSpacing.xs),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 6,
            backgroundColor: PockiColors.surfaceVariant,
            color: PockiColors.tertiary,
          ),
        );
      case _ProgressType.radial:
        return SizedBox.square(
          dimension: 48,
          child: CircularProgressIndicator(
            value: value,
            strokeWidth: 4,
            backgroundColor: PockiColors.surfaceVariant,
            color: PockiColors.tertiary,
          ),
        );
    }
  }
}

enum _ProgressType { linear, radial }

/// Empty state surface for gentle guidance when there is no content.
class PkEmptyState extends StatelessWidget {
  const PkEmptyState({
    super.key,
    this.illustrationSlot,
    required this.title,
    this.description,
    this.action,
  });

  final Widget? illustrationSlot;
  final String title;
  final String? description;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(PockiSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (illustrationSlot != null) ...[
              SizedBox(
                height: 160,
                child: FittedBox(fit: BoxFit.contain, child: illustrationSlot),
              ),
              const SizedBox(height: PockiSpacing.lg),
            ],
            Text(
              title,
              style: textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
            if (description != null) ...[
              const SizedBox(height: PockiSpacing.md),
              Text(
                description!,
                style: textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
            if (action != null) ...[
              const SizedBox(height: PockiSpacing.lg),
              action!,
            ],
            // Illustration cues: forest relics, badge highlights, sticker-frame silhouettes.
          ],
        ),
      ),
    );
  }
}
