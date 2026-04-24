import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'design/app_theme.dart';
import 'design/app_tokens.dart';
import 'design/components.dart';
import 'i18n/app_i18n.dart';

void main() {
  runApp(const SncftPrototypeApp());
}

class SncftPrototypeApp extends StatelessWidget {
  const SncftPrototypeApp({super.key});

  @override
  Widget build(BuildContext context) {
    const i18n = AppI18n(AppI18n.defaultLocale);

    return MaterialApp(
      title: i18n.tr('app.title'),
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      locale: i18n.materialLocale,
      supportedLocales: AppI18n.supportedLocales
          .map((locale) => Locale(locale.code))
          .toList(),
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      builder: (context, child) => AppI18nScope(
        i18n: i18n,
        child: Directionality(
          textDirection: i18n.textDirection,
          child: child ?? const SizedBox.shrink(),
        ),
      ),
      home: const PassengerPrototypeHome(),
    );
  }
}

class PassengerPrototypeHome extends StatefulWidget {
  const PassengerPrototypeHome({super.key});

  @override
  State<PassengerPrototypeHome> createState() => _PassengerPrototypeHomeState();
}

class _PassengerPrototypeHomeState extends State<PassengerPrototypeHome> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final i18n = context.i18n;
    final previewTabs = [
      i18n.tr('tab.home'),
      i18n.tr('tab.results'),
      i18n.tr('tab.trip'),
      i18n.tr('tab.missingData'),
      i18n.tr('tab.loading'),
    ];
    final screens = [
      const HomePreviewScreen(),
      const ResultsPreviewScreen(),
      const TripDetailPreviewScreen(),
      const MissingDataPreviewScreen(),
      const LoadingPreviewScreen(),
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.s5,
                AppSpacing.s3,
                AppSpacing.s5,
                AppSpacing.s4,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    i18n.tr('prototype.title'),
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: AppSpacing.s1),
                  Text(
                    i18n.tr('prototype.subtitle'),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: AppSpacing.s4),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(previewTabs.length, (index) {
                        final isSelected = selectedIndex == index;
                        return Padding(
                          padding: EdgeInsets.only(
                            right: index == previewTabs.length - 1
                                ? 0
                                : AppSpacing.s2,
                          ),
                          child: ChoiceChip(
                            label: Text(previewTabs[index]),
                            selected: isSelected,
                            onSelected: (_) {
                              setState(() => selectedIndex = index);
                            },
                            selectedColor: AppColors.turquoise.withValues(
                              alpha: 0.15,
                            ),
                            backgroundColor: AppColors.surface,
                            side: BorderSide(
                              color: isSelected
                                  ? AppColors.turquoise
                                  : AppColors.border,
                            ),
                            labelStyle: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(
                                  color: isSelected
                                      ? AppColors.midnight
                                      : AppColors.textSecondary,
                                ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                AppRadii.full,
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: KeyedSubtree(
                  key: ValueKey(selectedIndex),
                  child: screens[selectedIndex],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HomePreviewScreen extends StatelessWidget {
  const HomePreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final i18n = context.i18n;

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: AppSpacing.s6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 320,
                margin: AppInsets.screen,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadii.hero),
                ),
                clipBehavior: Clip.antiAlias,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final compact =
                        constraints.maxWidth < 340 ||
                        constraints.maxHeight < 260;

                    return Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          'assets/images/train_1.jpeg',
                          fit: BoxFit.cover,
                          alignment: const Alignment(0.6, 0),
                        ),
                        const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: AppGradients.hero,
                          ),
                        ),
                        Padding(
                          padding: compact
                              ? const EdgeInsets.all(AppSpacing.s5)
                              : AppInsets.hero,
                          child: Align(
                            alignment: Alignment.bottomLeft,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppSpacing.s3,
                                    vertical: AppSpacing.s2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(
                                      AppRadii.full,
                                    ),
                                  ),
                                  child: Text(
                                    i18n.tr('hero.badge'),
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium
                                        ?.copyWith(color: AppColors.surface),
                                  ),
                                ),
                                SizedBox(
                                  height: compact
                                      ? AppSpacing.s3
                                      : AppSpacing.s4,
                                ),
                                Text(
                                  i18n.tr('hero.title'),
                                  maxLines: compact ? 3 : 4,
                                  overflow: TextOverflow.ellipsis,
                                  style: compact
                                      ? Theme.of(
                                          context,
                                        ).textTheme.headlineMedium?.copyWith(
                                          color: AppColors.surface,
                                          fontSize: 26,
                                          height: 1.1,
                                        )
                                      : Theme.of(
                                          context,
                                        ).textTheme.displaySmall,
                                ),
                                SizedBox(
                                  height: compact
                                      ? AppSpacing.s1
                                      : AppSpacing.s2,
                                ),
                                Text(
                                  compact
                                      ? i18n.tr('hero.bodyCompact')
                                      : i18n.tr('hero.body'),
                                  maxLines: compact ? 2 : 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.bodyLarge
                                      ?.copyWith(
                                        color: Colors.white.withValues(
                                          alpha: 0.84,
                                        ),
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              Positioned(
                left: AppSpacing.s5,
                right: AppSpacing.s5,
                bottom: -132,
                child: AppSurface(
                  child: Column(
                    children: [
                      SearchInput(
                        label: i18n.tr('field.from'),
                        value: i18n.tr('value.currentLocation'),
                        variant: SearchInputVariant.from,
                      ),
                      const SizedBox(height: AppSpacing.s3),
                      SearchInput(
                        label: i18n.tr('field.to'),
                        value: 'Goubaa',
                        variant: SearchInputVariant.focused,
                      ),
                      const SizedBox(height: AppSpacing.s3),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 52,
                              decoration: BoxDecoration(
                                color: AppColors.midnight,
                                borderRadius: BorderRadius.circular(
                                  AppRadii.full,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  i18n.tr('time.leaveNow'),
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(color: AppColors.surface),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.s2),
                          Expanded(
                            child: Container(
                              height: 52,
                              decoration: BoxDecoration(
                                color: AppColors.elevated,
                                borderRadius: BorderRadius.circular(
                                  AppRadii.full,
                                ),
                                border: Border.all(
                                  color: AppColors.borderStrong,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  i18n.tr('time.departAt'),
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.s4),
                      AppButton(
                        label: i18n.tr('button.searchJourneys'),
                        icon: Icons.search_rounded,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 152),
          Padding(
            padding: AppInsets.screen,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionHeader(
                  title: i18n.tr('section.recentJourneys'),
                  action: i18n.tr('action.viewAll'),
                ),
                const SizedBox(height: AppSpacing.s3),
                Wrap(
                  spacing: AppSpacing.s2,
                  runSpacing: AppSpacing.s2,
                  children: const [
                    _RoutePill(label: 'Tunis Ville → Rades'),
                    _RoutePill(label: 'Tunis → Goubaa'),
                    _RoutePill(label: 'Ezzahra → Tunis Ville'),
                  ],
                ),
                const SizedBox(height: AppSpacing.s6),
                _SectionHeader(
                  title: i18n.tr('section.nearbyStations'),
                  action: i18n.tr('action.useMap'),
                ),
                const SizedBox(height: AppSpacing.s3),
                Row(
                  children: const [
                    Expanded(
                      child: _StationCard(
                        name: 'Tunis',
                        note: '8 min de marche',
                        color: AppColors.royal,
                      ),
                    ),
                    SizedBox(width: AppSpacing.s3),
                    Expanded(
                      child: _StationCard(
                        name: 'Sayda Manoubia',
                        note: '12 min de marche',
                        color: AppColors.turquoise,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ResultsPreviewScreen extends StatelessWidget {
  const ResultsPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final i18n = context.i18n;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s5,
        AppSpacing.s2,
        AppSpacing.s5,
        AppSpacing.s6,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppSurface(
            padding: AppInsets.denseCard,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  i18n.tr('results.summary'),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: AppSpacing.s1),
                Text(
                  i18n.tr('results.subtitle'),
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.s4),
          Wrap(
            spacing: AppSpacing.s2,
            runSpacing: AppSpacing.s2,
            children: [
              _FilterChip(label: i18n.tr('filter.earliest'), isSelected: true),
              _FilterChip(label: i18n.tr('filter.fastest')),
              _FilterChip(label: i18n.tr('filter.lowestFare')),
            ],
          ),
          const SizedBox(height: AppSpacing.s4),
          const JourneyCard(
            variant: JourneyCardVariant.bestOption,
            leaveAt: '07:42',
            walkMinutes: 10,
            waitMinutes: 3,
            departure: '07:55',
            arrival: '08:25',
            finalArrival: '08:30',
            totalMinutes: 48,
            fare: '0.700 TND',
            line: 'Ligne D',
          ),
          const SizedBox(height: AppSpacing.s4),
          const JourneyCard(
            leaveAt: '08:05',
            walkMinutes: 8,
            waitMinutes: 6,
            departure: '08:19',
            arrival: '08:49',
            finalArrival: '08:53',
            totalMinutes: 48,
            fare: '0.700 TND',
            line: 'Ligne D',
          ),
          const SizedBox(height: AppSpacing.s4),
          const JourneyCard(
            variant: JourneyCardVariant.compact,
            leaveAt: '08:24',
            walkMinutes: 8,
            waitMinutes: 2,
            departure: '08:34',
            arrival: '09:04',
            finalArrival: '09:08',
            totalMinutes: 44,
            fare: '0.700 TND',
            line: 'Ligne D',
            showAction: false,
          ),
        ],
      ),
    );
  }
}

class TripDetailPreviewScreen extends StatelessWidget {
  const TripDetailPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final i18n = context.i18n;

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: AppSpacing.s6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 208,
            margin: AppInsets.screen,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadii.hero),
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset('assets/images/train_2.jpeg', fit: BoxFit.cover),
                const DecoratedBox(
                  decoration: BoxDecoration(gradient: AppGradients.heroAccent),
                ),
                Padding(
                  padding: AppInsets.hero,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        i18n.tr('trip.header'),
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      const SizedBox(height: AppSpacing.s2),
                      Text(
                        i18n.tr('trip.subtitle'),
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.white.withValues(alpha: 0.86),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: AppInsets.screen,
            child: Wrap(
              spacing: AppSpacing.s2,
              runSpacing: AppSpacing.s2,
              children: [
                StatChip(label: i18n.tr('chip.total'), value: '48 min'),
                StatChip(label: i18n.tr('chip.fare'), value: '0.700 TND'),
                StatChip(label: i18n.tr('chip.line'), value: 'D'),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.s5),
          Padding(
            padding: AppInsets.screen,
            child: AppSurface(
              child: Column(
                children: [
                  TimelineItem(
                    variant: TimelineItemVariant.walk,
                    title: i18n.tr('timeline.walk'),
                    time: i18n.tr('timeline.walkTime'),
                    description: i18n.tr('timeline.walkDescription'),
                  ),
                  const SizedBox(height: AppSpacing.s4),
                  TimelineItem(
                    variant: TimelineItemVariant.wait,
                    title: i18n.tr('timeline.wait'),
                    time: i18n.tr('timeline.waitTime'),
                    description: i18n.tr('timeline.waitDescription'),
                  ),
                  const SizedBox(height: AppSpacing.s4),
                  TimelineItem(
                    variant: TimelineItemVariant.train,
                    title: i18n.tr('timeline.train'),
                    time: i18n.tr('timeline.trainTime'),
                    description: i18n.tr('timeline.trainDescription'),
                  ),
                  const SizedBox(height: AppSpacing.s4),
                  TimelineItem(
                    variant: TimelineItemVariant.arrival,
                    title: i18n.tr('timeline.arrival'),
                    time: i18n.tr('timeline.arrivalTime'),
                    description: i18n.tr('timeline.arrivalDescription'),
                    isLast: true,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.s5),
          Padding(
            padding: AppInsets.screen,
            child: Column(
              children: [
                AppSurface(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        i18n.tr('fare.details'),
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      SizedBox(height: AppSpacing.s3),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(i18n.tr('fare.standardSingle')),
                          Text(
                            '0.700 TND',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.s4),
                StatusBanner(
                  variant: StatusBannerVariant.info,
                  title: i18n.tr('banner.staticPreviewTitle'),
                  message: i18n.tr('banner.staticPreviewBody'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MissingDataPreviewScreen extends StatelessWidget {
  const MissingDataPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final i18n = context.i18n;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s5,
        AppSpacing.s2,
        AppSpacing.s5,
        AppSpacing.s6,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StatusBanner(
            variant: StatusBannerVariant.warning,
            title: i18n.tr('missing.title'),
            message: i18n.tr('missing.message'),
          ),
          const SizedBox(height: AppSpacing.s4),
          Container(
            height: 220,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadii.hero),
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  'assets/images/gare_tunis_design.jpeg',
                  fit: BoxFit.cover,
                ),
                const DecoratedBox(
                  decoration: BoxDecoration(gradient: AppGradients.hero),
                ),
                Padding(
                  padding: AppInsets.hero,
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      i18n.tr('missing.hero'),
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(color: AppColors.surface),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.s5),
          AppSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  i18n.tr('missing.suggestedActions'),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: AppSpacing.s3),
                Text('• ${i18n.tr('missing.action1')}'),
                SizedBox(height: AppSpacing.s2),
                Text('• ${i18n.tr('missing.action2')}'),
                SizedBox(height: AppSpacing.s2),
                Text('• ${i18n.tr('missing.action3')}'),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.s4),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  label: i18n.tr('button.searchAnotherRoute'),
                  icon: Icons.search_rounded,
                ),
              ),
              SizedBox(width: AppSpacing.s3),
              Expanded(
                child: AppButton(
                  label: i18n.tr('button.nearbyStations'),
                  variant: AppButtonVariant.secondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class LoadingPreviewScreen extends StatelessWidget {
  const LoadingPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final i18n = context.i18n;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s5,
        AppSpacing.s2,
        AppSpacing.s5,
        AppSpacing.s6,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppSurface(
            padding: AppInsets.denseCard,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  i18n.tr('loading.searching'),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: AppSpacing.s1),
                Text(i18n.tr('results.summary')),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.s4),
          const _LoadingCard(),
          const SizedBox(height: AppSpacing.s4),
          const _LoadingCard(),
          const SizedBox(height: AppSpacing.s4),
          const _LoadingCard(),
        ],
      ),
    );
  }
}

class _LoadingCard extends StatelessWidget {
  const _LoadingCard();

  @override
  Widget build(BuildContext context) {
    return AppSurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          _LoadingBar(widthFactor: 0.28, height: 24),
          SizedBox(height: AppSpacing.s3),
          _LoadingBar(widthFactor: 0.54),
          SizedBox(height: AppSpacing.s2),
          _LoadingBar(widthFactor: 0.68),
          SizedBox(height: AppSpacing.s4),
          _LoadingBar(widthFactor: 0.92, height: 70, radius: AppRadii.lg),
          SizedBox(height: AppSpacing.s4),
          _LoadingBar(widthFactor: 0.72),
        ],
      ),
    );
  }
}

class _LoadingBar extends StatelessWidget {
  const _LoadingBar({
    required this.widthFactor,
    this.height = 14,
    this.radius = AppRadii.full,
  });

  final double widthFactor;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: widthFactor,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: AppColors.border.withValues(alpha: 0.68),
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.action});

  final String title;
  final String? action;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(fontSize: 20),
          ),
        ),
        if (action != null)
          Text(
            action!,
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(color: AppColors.royal),
          ),
      ],
    );
  }
}

class _RoutePill extends StatelessWidget {
  const _RoutePill({required this.label});

  final String label;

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
      child: Text(
        label,
        style: Theme.of(
          context,
        ).textTheme.labelMedium?.copyWith(color: AppColors.textPrimary),
      ),
    );
  }
}

class _StationCard extends StatelessWidget {
  const _StationCard({
    required this.name,
    required this.note,
    required this.color,
  });

  final String name;
  final String note;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return AppSurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppRadii.md),
            ),
            child: Icon(Icons.train_rounded, color: color),
          ),
          const SizedBox(height: AppSpacing.s4),
          Text(name, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: AppSpacing.s1),
          Text(note, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, this.isSelected = false});

  final String label;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s4,
        vertical: AppSpacing.s3,
      ),
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.midnight
            : AppColors.surface.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(AppRadii.full),
        border: Border.all(
          color: isSelected ? AppColors.midnight : AppColors.border,
        ),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: isSelected ? AppColors.surface : AppColors.textPrimary,
        ),
      ),
    );
  }
}
