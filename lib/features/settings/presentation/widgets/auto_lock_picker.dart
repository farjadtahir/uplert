import 'package:flutter/material.dart';

import '../../../../core/accessibility/accessibility_utils.dart';
import '../../../../core/domain/enums.dart';
import '../../../../core/theme/uplert_tokens.dart';
import '../../../../l10n/app_localizations.dart';

class AutoLockPicker extends StatelessWidget {
  const AutoLockPicker({
    required this.selected,
    required this.onChanged,
    super.key,
  });

  final AutoLockTiming selected;
  final ValueChanged<AutoLockTiming> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(
            tokens.space4,
            tokens.space4,
            tokens.space4,
            tokens.space3,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _AutoLockIcon(
                icon: Icons.lock_clock_outlined,
                color: theme.colorScheme.primary,
                selected: true,
              ),
              SizedBox(width: tokens.space3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.autoLock,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: tokens.space1 / 2),
                    Text(
                      l10n.autoLockSubtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: tokens.space4),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(tokens.radiusSm),
              border: Border.all(
                color: theme.colorScheme.primary.withValues(alpha: 0.18),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: tokens.space3,
                vertical: tokens.space2,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    size: 16,
                    color: theme.colorScheme.primary,
                  ),
                  SizedBox(width: tokens.space2),
                  Expanded(
                    child: Text(
                      l10n.autoLockSelectedSummary(
                        _labelFor(l10n, selected),
                      ),
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: tokens.space2),
        for (final timing in AutoLockTiming.values) ...[
          _AutoLockOptionTile(
            timing: timing,
            title: _labelFor(l10n, timing),
            subtitle: _subtitleFor(l10n, timing),
            icon: _iconFor(timing),
            selected: timing == selected,
            onTap: () => onChanged(timing),
          ),
        ],
        SizedBox(height: tokens.space2),
      ],
    );
  }

  static String labelFor(AppLocalizations l10n, AutoLockTiming timing) =>
      _labelFor(l10n, timing);

  static String _labelFor(AppLocalizations l10n, AutoLockTiming timing) =>
      switch (timing) {
        AutoLockTiming.immediately => l10n.autoLockImmediately,
        AutoLockTiming.oneMinute => l10n.autoLockOneMinute,
        AutoLockTiming.fiveMinutes => l10n.autoLockFiveMinutes,
        AutoLockTiming.fifteenMinutes => l10n.autoLockFifteenMinutes,
        AutoLockTiming.never => l10n.autoLockNever,
      };

  static String _subtitleFor(AppLocalizations l10n, AutoLockTiming timing) =>
      switch (timing) {
        AutoLockTiming.immediately => l10n.autoLockImmediatelySubtitle,
        AutoLockTiming.oneMinute => l10n.autoLockOneMinuteSubtitle,
        AutoLockTiming.fiveMinutes => l10n.autoLockFiveMinutesSubtitle,
        AutoLockTiming.fifteenMinutes => l10n.autoLockFifteenMinutesSubtitle,
        AutoLockTiming.never => l10n.autoLockNeverSubtitle,
      };

  static IconData _iconFor(AutoLockTiming timing) => switch (timing) {
        AutoLockTiming.immediately => Icons.phonelink_lock_outlined,
        AutoLockTiming.oneMinute => Icons.timer_10_select_outlined,
        AutoLockTiming.fiveMinutes => Icons.timer_outlined,
        AutoLockTiming.fifteenMinutes => Icons.hourglass_bottom_outlined,
        AutoLockTiming.never => Icons.lock_open_outlined,
      };
}

class _AutoLockOptionTile extends StatelessWidget {
  const _AutoLockOptionTile({
    required this.timing,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final AutoLockTiming timing;
  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final duration = motionDuration(context);

    return Semantics(
      button: true,
      selected: selected,
      label: '$title. $subtitle',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: AnimatedContainer(
            duration: duration,
            curve: motionCurve(context),
            margin: EdgeInsets.symmetric(
              horizontal: tokens.space3,
              vertical: tokens.space1 / 2,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: tokens.space3,
              vertical: tokens.space3,
            ),
            decoration: BoxDecoration(
              color: selected
                  ? colorScheme.primaryContainer.withValues(alpha: 0.55)
                  : colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(tokens.radiusSm),
              border: Border.all(
                color: selected
                    ? colorScheme.primary.withValues(alpha: 0.45)
                    : colorScheme.outlineVariant.withValues(alpha: 0.35),
                width: selected ? 1.5 : 1,
              ),
            ),
            child: Row(
              children: [
                _AutoLockIcon(
                  icon: icon,
                  color: selected
                      ? colorScheme.primary
                      : colorScheme.onSurfaceVariant,
                  selected: selected,
                ),
                SizedBox(width: tokens.space3),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight:
                              selected ? FontWeight.w700 : FontWeight.w600,
                          color: selected
                              ? colorScheme.onPrimaryContainer
                              : colorScheme.onSurface,
                        ),
                      ),
                      SizedBox(height: tokens.space1 / 2),
                      Text(
                        subtitle,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: selected
                              ? colorScheme.onPrimaryContainer
                                  .withValues(alpha: 0.85)
                              : colorScheme.onSurfaceVariant,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: tokens.space2),
                AnimatedSwitcher(
                  duration: duration,
                  child: selected
                      ? Icon(
                          Icons.check_circle,
                          key: const ValueKey('selected'),
                          color: colorScheme.primary,
                          size: 22,
                        )
                      : Icon(
                          Icons.circle_outlined,
                          key: const ValueKey('unselected'),
                          color: colorScheme.outline.withValues(alpha: 0.65),
                          size: 22,
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AutoLockIcon extends StatelessWidget {
  const _AutoLockIcon({
    required this.icon,
    required this.color,
    required this.selected,
  });

  final IconData icon;
  final Color color;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return AnimatedContainer(
      duration: motionDuration(context),
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: color.withValues(alpha: selected ? 0.18 : 0.1),
        borderRadius: BorderRadius.circular(tokens.radiusSm),
      ),
      child: Icon(icon, size: 20, color: color),
    );
  }
}
