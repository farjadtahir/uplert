import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/uplert_tokens.dart';
import '../../l10n/app_localizations.dart';

typedef PasscodeChanged = void Function(String digits);
typedef PasscodeSubmitted = void Function(String digits);

class PasscodeKeypad extends StatelessWidget {
  const PasscodeKeypad({
    required this.length,
    required this.digits,
    required this.onChanged,
    required this.onSubmitted,
    this.enabled = true,
    this.error = false,
    super.key,
  });

  final int length;
  final String digits;
  final PasscodeChanged onChanged;
  final PasscodeSubmitted onSubmitted;
  final bool enabled;
  final bool error;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(length, (index) {
            final filled = index < digits.length;
            return Semantics(
              label: filled ? l10n.passcodeDigitEntered : l10n.passcodeDigitEmpty,
              child: Container(
              width: 14,
              height: 14,
              margin: EdgeInsets.symmetric(horizontal: tokens.space2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: filled
                    ? (error ? theme.colorScheme.error : theme.colorScheme.primary)
                    : theme.colorScheme.outlineVariant,
              ),
            ),
            );
          }),
        ),
        SizedBox(height: tokens.space5),
        for (final row in const [
          ['1', '2', '3'],
          ['4', '5', '6'],
          ['7', '8', '9'],
          ['', '0', 'back'],
        ])
          Padding(
            padding: EdgeInsets.only(bottom: tokens.space2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: row.map((key) {
                if (key.isEmpty) {
                  return SizedBox(width: tokens.space8 + tokens.space4);
                }
                return Semantics(
                  button: true,
                  label: key == 'back' ? l10n.passcodeDelete : l10n.passcodeDigit(key),
                  child: _KeyButton(
                  label: key == 'back' ? null : key,
                  icon: key == 'back' ? Icons.backspace_outlined : null,
                  enabled: enabled,
                  onTap: () => _handleKey(context, key),
                ),
                );
              }).toList(),
            ),
          ),
      ],
    );
  }

  void _handleKey(BuildContext context, String key) {
    if (!enabled) return;

    var next = digits;
    if (key == 'back') {
      if (next.isEmpty) return;
      next = next.substring(0, next.length - 1);
    } else {
      if (next.length >= length) return;
      next += key;
      HapticFeedback.lightImpact();
    }

    onChanged(next);
    if (next.length == length) {
      onSubmitted(next);
    }
  }
}

class _KeyButton extends StatelessWidget {
  const _KeyButton({
    required this.enabled,
    required this.onTap,
    this.label,
    this.icon,
  });

  final String? label;
  final IconData? icon;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: tokens.space2),
      child: Material(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: enabled ? onTap : null,
          child: SizedBox(
            width: tokens.space8,
            height: tokens.space8,
            child: Center(
              child: icon != null
                  ? Icon(icon, size: 22)
                  : Text(
                      label!,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
