import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/uplert_tokens.dart';
import '../../l10n/app_localizations.dart';

typedef PasscodeChanged = void Function(String digits);
typedef PasscodeSubmitted = void Function(String digits);

/// Numeric passcode entry: a row of progress dots above a 3x4 keypad.
///
/// The dots borrow the app's monitor-status language — they fill with the
/// accent colour as digits land and turn the "down" red when an attempt fails.
class PasscodeKeypad extends StatefulWidget {
  const PasscodeKeypad({
    required this.length,
    required this.digits,
    required this.onChanged,
    required this.onSubmitted,
    this.enabled = true,
    this.error = false,
    this.onBiometric,
    super.key,
  });

  final int length;
  final String digits;
  final PasscodeChanged onChanged;
  final PasscodeSubmitted onSubmitted;
  final bool enabled;
  final bool error;

  /// Shown in the keypad's free bottom-left cell when biometrics are offered.
  final VoidCallback? onBiometric;

  @override
  State<PasscodeKeypad> createState() => _PasscodeKeypadState();
}

class _PasscodeKeypadState extends State<PasscodeKeypad>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shakeController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 400),
  );

  late final Animation<double> _shake = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 0.0, end: -10.0), weight: 1),
    TweenSequenceItem(tween: Tween(begin: -10.0, end: 10.0), weight: 2),
    TweenSequenceItem(tween: Tween(begin: 10.0, end: -6.0), weight: 2),
    TweenSequenceItem(tween: Tween(begin: -6.0, end: 4.0), weight: 2),
    TweenSequenceItem(tween: Tween(begin: 4.0, end: 0.0), weight: 1),
  ]).animate(CurvedAnimation(parent: _shakeController, curve: Curves.linear));

  @override
  void didUpdateWidget(covariant PasscodeKeypad oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.error && !oldWidget.error) {
      _shakeController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedBuilder(
          animation: _shake,
          builder: (context, child) => Transform.translate(
            offset: Offset(_shake.value, 0),
            child: child,
          ),
          child: _DotRow(
            length: widget.length,
            filled: widget.digits.length,
            error: widget.error,
          ),
        ),
        SizedBox(height: tokens.space5),
        _Keys(
          enabled: widget.enabled,
          canDelete: widget.digits.isNotEmpty,
          onBiometric: widget.onBiometric,
          onKey: _handleKey,
        ),
      ],
    );
  }

  void _handleKey(String key) {
    if (!widget.enabled) return;

    var next = widget.digits;
    if (key == 'back') {
      if (next.isEmpty) return;
      next = next.substring(0, next.length - 1);
      HapticFeedback.selectionClick();
    } else {
      if (next.length >= widget.length) return;
      next += key;
      HapticFeedback.lightImpact();
    }

    widget.onChanged(next);
    if (next.length == widget.length) {
      widget.onSubmitted(next);
    }
  }
}

class _DotRow extends StatelessWidget {
  const _DotRow({
    required this.length,
    required this.filled,
    required this.error,
  });

  final int length;
  final int filled;
  final bool error;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final activeColour = error ? tokens.statusDown : scheme.primary;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(length, (index) {
        final isFilled = index < filled;
        return Semantics(
          label:
              isFilled ? l10n.passcodeDigitEntered : l10n.passcodeDigitEmpty,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            curve: Curves.easeOut,
            width: isFilled ? 18 : 15,
            height: isFilled ? 18 : 15,
            margin: EdgeInsets.symmetric(horizontal: tokens.space2 + 3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isFilled ? activeColour : Colors.transparent,
              border: isFilled
                  ? null
                  : Border.all(color: scheme.outlineVariant, width: 1.5),
            ),
          ),
        );
      }),
    );
  }
}

class _Keys extends StatelessWidget {
  const _Keys({
    required this.enabled,
    required this.canDelete,
    required this.onKey,
    this.onBiometric,
  });

  final bool enabled;
  final bool canDelete;
  final ValueChanged<String> onKey;
  final VoidCallback? onBiometric;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final l10n = AppLocalizations.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        // Keep keys generous on phones but never wider than the column.
        final cell = constraints.maxWidth / 3;
        final size = (cell - tokens.space3).clamp(56.0, 76.0);

        Widget cellFor(String key) {
          if (key == 'bio') {
            if (onBiometric == null) return SizedBox(width: size, height: size);
            return _KeyButton(
              icon: Icons.fingerprint,
              size: size,
              enabled: enabled,
              flat: true,
              semanticLabel: l10n.useBiometrics,
              onTap: onBiometric!,
            );
          }
          if (key == 'back') {
            return _KeyButton(
              icon: Icons.backspace_outlined,
              size: size,
              enabled: enabled && canDelete,
              flat: true,
              semanticLabel: l10n.passcodeDelete,
              onTap: () => onKey(key),
            );
          }
          return _KeyButton(
            label: key,
            size: size,
            enabled: enabled,
            semanticLabel: l10n.passcodeDigit(key),
            onTap: () => onKey(key),
          );
        }

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final row in const [
              ['1', '2', '3'],
              ['4', '5', '6'],
              ['7', '8', '9'],
              ['bio', '0', 'back'],
            ])
              Padding(
                padding: EdgeInsets.only(bottom: tokens.space3),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (final key in row)
                      SizedBox(width: cell, child: Center(child: cellFor(key))),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

class _KeyButton extends StatelessWidget {
  const _KeyButton({
    required this.size,
    required this.enabled,
    required this.onTap,
    required this.semanticLabel,
    this.label,
    this.icon,
    this.flat = false,
  });

  final String? label;
  final IconData? icon;
  final double size;
  final bool enabled;
  final bool flat;
  final String semanticLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context);
    final foreground = enabled
        ? scheme.onSurface
        : scheme.onSurface.withValues(alpha: 0.35);

    return Semantics(
      button: true,
      enabled: enabled,
      label: semanticLabel,
      excludeSemantics: true,
      child: Material(
        color: flat ? Colors.transparent : scheme.surfaceContainerHigh,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: enabled ? onTap : null,
          child: SizedBox(
            width: size,
            height: size,
            child: Center(
              child: icon != null
                  ? Icon(icon, size: 24, color: foreground)
                  : Text(
                      label!,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: foreground,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
