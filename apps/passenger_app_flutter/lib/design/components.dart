import 'package:flutter/material.dart';

import 'app_tokens.dart';
import '../i18n/app_i18n.dart';

enum AppButtonVariant { primary, secondary, disabled }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    this.icon,
    this.variant = AppButtonVariant.primary,
  });

  final String label;
  final IconData? icon;
  final AppButtonVariant variant;

  @override
  Widget build(BuildContext context) {
    final isPrimary = variant == AppButtonVariant.primary;
    final isDisabled = variant == AppButtonVariant.disabled;

    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: isPrimary
            ? AppColors.midnight
            : isDisabled
            ? AppColors.border
            : AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: isPrimary
            ? null
            : Border.all(
                color: isDisabled ? AppColors.border : AppColors.borderStrong,
              ),
        boxShadow: isPrimary ? AppShadows.subtle : null,
      ),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: 18,
              color: isPrimary ? AppColors.surface : AppColors.midnight,
            ),
            const SizedBox(width: AppSpacing.s2),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: isPrimary
                  ? AppColors.surface
                  : isDisabled
                  ? AppColors.textMuted
                  : AppColors.midnight,
            ),
          ),
        ],
      ),
    );
  }
}

class AppSurface extends StatelessWidget {
  const AppSurface({
    super.key,
    required this.child,
    this.padding = AppInsets.card,
    this.gradient,
    this.backgroundColor,
    this.borderColor,
    this.radius = AppRadii.xl,
    this.boxShadow = AppShadows.card,
  });

  final Widget child;
  final EdgeInsets padding;
  final Gradient? gradient;
  final Color? backgroundColor;
  final Color? borderColor;
  final double radius;
  final List<BoxShadow>? boxShadow;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: gradient == null ? backgroundColor ?? AppColors.surface : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderColor ?? Colors.transparent),
        boxShadow: boxShadow,
      ),
      child: child,
    );
  }
}

enum SearchInputVariant { from, to, focused, filled }

class SearchInput extends StatelessWidget {
  const SearchInput({
    super.key,
    required this.label,
    required this.value,
    required this.variant,
    this.trailing,
  });

  final String label;
  final String value;
  final SearchInputVariant variant;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final isFocused = variant == SearchInputVariant.focused;
    final accent = switch (variant) {
      SearchInputVariant.from => AppColors.turquoise,
      SearchInputVariant.to => AppColors.royal,
      SearchInputVariant.focused => AppColors.turquoise,
      SearchInputVariant.filled => AppColors.midnight,
    };
    final icon = switch (variant) {
      SearchInputVariant.from => Icons.near_me_rounded,
      SearchInputVariant.to => Icons.south_east_rounded,
      SearchInputVariant.focused => Icons.edit_location_alt_rounded,
      SearchInputVariant.filled => Icons.location_on_outlined,
    };

    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s4,
        vertical: 14,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(
          color: isFocused ? AppColors.turquoise : AppColors.border,
        ),
        boxShadow: isFocused ? AppShadows.subtle : null,
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppRadii.md),
            ),
            child: Icon(icon, color: accent, size: 20),
          ),
          const SizedBox(width: AppSpacing.s3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: Theme.of(
                    context,
                  ).textTheme.labelMedium?.copyWith(color: AppColors.textMuted),
                ),
                const SizedBox(height: AppSpacing.s1),
                Text(
                  value,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          trailing ??
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.textMuted,
              ),
        ],
      ),
    );
  }
}

class JourneySegmentChip extends StatelessWidget {
  const JourneySegmentChip({
    super.key,
    required this.label,
    required this.icon,
  });

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s3,
        vertical: AppSpacing.s2,
      ),
      decoration: BoxDecoration(
        color: AppColors.elevated,
        borderRadius: BorderRadius.circular(AppRadii.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.textSecondary),
          const SizedBox(width: AppSpacing.s2),
          Text(label, style: Theme.of(context).textTheme.labelMedium),
        ],
      ),
    );
  }
}

enum JourneyCardVariant { defaultOption, bestOption, compact }

class JourneyCard extends StatelessWidget {
  const JourneyCard({
    super.key,
    required this.leaveAt,
    required this.walkMinutes,
    required this.waitMinutes,
    required this.departure,
    required this.arrival,
    required this.finalArrival,
    required this.totalMinutes,
    required this.fare,
    required this.line,
    this.variant = JourneyCardVariant.defaultOption,
    this.showAction = true,
  });

  final String leaveAt;
  final int walkMinutes;
  final int waitMinutes;
  final String departure;
  final String arrival;
  final String finalArrival;
  final int totalMinutes;
  final String fare;
  final String line;
  final JourneyCardVariant variant;
  final bool showAction;

  @override
  Widget build(BuildContext context) {
    final isBest = variant == JourneyCardVariant.bestOption;
    final isCompact = variant == JourneyCardVariant.compact;
    final i18n = context.i18n;

    return AppSurface(
      padding: isCompact ? AppInsets.denseCard : AppInsets.card,
      gradient: isBest ? AppGradients.bestCard : null,
      borderColor: isBest ? AppColors.turquoise.withValues(alpha: 0.28) : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (isBest) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.s3,
                          vertical: AppSpacing.s2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.turquoise.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(AppRadii.full),
                        ),
                        child: Text(
                          i18n.tr('journey.bestOption'),
                          style: Theme.of(context).textTheme.labelMedium
                              ?.copyWith(color: AppColors.midnight),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.s3),
                    ],
                    Text(
                      leaveAt,
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(fontSize: isCompact ? 20 : 26),
                    ),
                    const SizedBox(height: AppSpacing.s1),
                    Text(
                      i18n.tr('journey.leaveHome'),
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s3,
                  vertical: AppSpacing.s2,
                ),
                decoration: BoxDecoration(
                  color: AppColors.midnight,
                  borderRadius: BorderRadius.circular(AppRadii.full),
                ),
                child: Text(
                  line,
                  style: Theme.of(
                    context,
                  ).textTheme.labelMedium?.copyWith(color: AppColors.surface),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s4),
          Wrap(
            spacing: AppSpacing.s2,
            runSpacing: AppSpacing.s2,
            children: [
              JourneySegmentChip(
                label: i18n.tr('journey.walkMin', {'count': '$walkMinutes'}),
                icon: Icons.directions_walk_rounded,
              ),
              JourneySegmentChip(
                label: i18n.tr('journey.waitMin', {'count': '$waitMinutes'}),
                icon: Icons.schedule_rounded,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s4),
          Container(
            padding: const EdgeInsets.all(AppSpacing.s4),
            decoration: BoxDecoration(
              color: AppColors.surface.withValues(alpha: 0.82),
              borderRadius: BorderRadius.circular(AppRadii.lg),
            ),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: AppColors.royal.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(AppRadii.md),
                  ),
                  child: const Icon(
                    Icons.train_rounded,
                    color: AppColors.royal,
                  ),
                ),
                const SizedBox(width: AppSpacing.s3),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$departure → $arrival',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        i18n.tr('journey.directTrain'),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.s4),
          Row(
            children: [
              Expanded(
                child: Text(
                  i18n.tr('journey.arriveTotal', {
                    'time': finalArrival,
                    'count': '$totalMinutes',
                  }),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                fare,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(color: AppColors.midnight),
              ),
            ],
          ),
          if (showAction && !isCompact) ...[
            const SizedBox(height: AppSpacing.s4),
            AppButton(
              label: i18n.tr('button.viewDetails'),
              icon: Icons.east_rounded,
            ),
          ],
        ],
      ),
    );
  }
}

enum TimelineItemVariant { walk, wait, train, arrival }

class TimelineItem extends StatelessWidget {
  const TimelineItem({
    super.key,
    required this.variant,
    required this.title,
    required this.time,
    required this.description,
    this.isLast = false,
  });

  final TimelineItemVariant variant;
  final String title;
  final String time;
  final String description;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (variant) {
      TimelineItemVariant.walk => (
        Icons.directions_walk_rounded,
        AppColors.turquoise,
      ),
      TimelineItemVariant.wait => (Icons.schedule_rounded, AppColors.warning),
      TimelineItemVariant.train => (Icons.train_rounded, AppColors.royal),
      TimelineItemVariant.arrival => (Icons.flag_rounded, AppColors.success),
    };

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 44,
          child: Column(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(AppRadii.full),
                ),
                child: Icon(icon, size: 18, color: color),
              ),
              if (!isLast)
                Container(
                  width: 2,
                  height: 56,
                  margin: const EdgeInsets.symmetric(vertical: AppSpacing.s2),
                  color: AppColors.border,
                ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.s3),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: AppSpacing.s1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: AppSpacing.s1),
                Text(
                  time,
                  style: Theme.of(
                    context,
                  ).textTheme.labelMedium?.copyWith(color: AppColors.midnight),
                ),
                const SizedBox(height: AppSpacing.s1),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

enum StatusBannerVariant { warning, success, info }

class StatusBanner extends StatelessWidget {
  const StatusBanner({
    super.key,
    required this.title,
    required this.message,
    this.variant = StatusBannerVariant.info,
  });

  final String title;
  final String message;
  final StatusBannerVariant variant;

  @override
  Widget build(BuildContext context) {
    final (color, background, icon) = switch (variant) {
      StatusBannerVariant.warning => (
        AppColors.warning,
        const Color(0x1FE4A93A),
        Icons.warning_amber_rounded,
      ),
      StatusBannerVariant.success => (
        AppColors.success,
        const Color(0x1F18A46C),
        Icons.check_circle_outline_rounded,
      ),
      StatusBannerVariant.info => (
        AppColors.info,
        const Color(0x1A2C7BE5),
        Icons.info_outline_rounded,
      ),
    };

    return Container(
      padding: const EdgeInsets.all(AppSpacing.s4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(width: AppSpacing.s3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: AppSpacing.s1),
                Text(message, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class StatChip extends StatelessWidget {
  const StatChip({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s4,
        vertical: AppSpacing.s3,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadii.full),
        boxShadow: AppShadows.subtle,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: AppColors.midnight),
          ),
          const SizedBox(width: AppSpacing.s2),
          Text(label, style: Theme.of(context).textTheme.labelMedium),
        ],
      ),
    );
  }
}
