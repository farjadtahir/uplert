import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_info.dart';
import '../../../core/config/env.dart';
import '../../../core/di/providers.dart';
import '../../../core/security/passcode_service.dart';
import '../../../core/theme/uplert_tokens.dart';
import '../../../core/widgets/passcode_keypad.dart';
import '../../../l10n/app_localizations.dart';
import '../../settings/presentation/settings_screen.dart';
import 'auth_controller.dart';

enum _PasscodeStep { enter, confirm }

class PasscodeScreen extends ConsumerStatefulWidget {
  const PasscodeScreen({super.key});

  @override
  ConsumerState<PasscodeScreen> createState() => _PasscodeScreenState();
}

class _PasscodeScreenState extends ConsumerState<PasscodeScreen> {
  String _digits = '';
  String? _firstPasscode;
  _PasscodeStep _step = _PasscodeStep.enter;
  bool _submitting = false;
  bool _shake = false;
  bool? _biometricsAvailable;

  @override
  void initState() {
    super.initState();
    _loadBiometrics();
  }

  Future<void> _loadBiometrics() async {
    final available = await ref.read(biometricServiceProvider).isAvailable();
    if (mounted) setState(() => _biometricsAvailable = available);
  }

  Future<void> _tryBiometrics() async {
    if (_submitting) return;
    setState(() => _submitting = true);
    final ok = await ref.read(authControllerProvider).unlockWithBiometrics();
    if (!mounted) return;
    setState(() => _submitting = false);
    if (!ok) {
      final auth = ref.read(authControllerProvider);
      if (auth.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(auth.error!)),
        );
      }
    }
  }

  void _startOver() {
    setState(() {
      _digits = '';
      _firstPasscode = null;
      _step = _PasscodeStep.enter;
    });
  }

  Future<void> _flashError(String message) async {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    await Future<void>.delayed(const Duration(milliseconds: 450));
    if (mounted) setState(() => _shake = false);
  }

  Future<void> _submit(String passcode) async {
    if (_submitting) return;
    setState(() => _submitting = true);

    final auth = ref.read(authControllerProvider);
    final l10n = AppLocalizations.of(context);

    if (auth.isLockedOut) {
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.lockoutMessage(_lockoutSeconds(auth)))),
      );
      return;
    }

    var ok = false;

    if (auth.needsPasscodeSetup) {
      if (_step == _PasscodeStep.enter) {
        setState(() {
          _firstPasscode = passcode;
          _digits = '';
          _step = _PasscodeStep.confirm;
          _submitting = false;
        });
        return;
      }
      if (_firstPasscode != passcode) {
        setState(() {
          _submitting = false;
          _digits = '';
          _shake = true;
          _step = _PasscodeStep.enter;
          _firstPasscode = null;
        });
        await _flashError(l10n.passcodeMismatch);
        return;
      }
      ok = await auth.setupPasscode(passcode);
    } else {
      ok = await auth.unlockWithPasscode(passcode);
    }

    if (!mounted) return;

    if (!ok) {
      final message = auth.error == 'locked_out'
          ? l10n.lockoutMessage(_lockoutSeconds(auth))
          : auth.error == 'wiped'
              ? l10n.dataWipedMessage
              : (auth.error ?? l10n.passcodeFailed);

      setState(() {
        _submitting = false;
        _digits = '';
        _shake = true;
        if (auth.needsPasscodeSetup && _step == _PasscodeStep.confirm) {
          _step = _PasscodeStep.enter;
          _firstPasscode = null;
        }
      });
      await _flashError(message);
      return;
    }

    setState(() => _submitting = false);
  }

  int _lockoutSeconds(AuthController auth) {
    return auth.lockoutRemaining?.inSeconds ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final auth = ref.watch(authControllerProvider);
    final settingsAsync = ref.watch(settingsProvider);

    final isSetup = auth.needsPasscodeSetup;
    final isConfirmStep = isSetup && _step == _PasscodeStep.confirm;

    final title = isSetup
        ? (isConfirmStep ? l10n.confirmPasscodeTitle : l10n.createPasscodeTitle)
        : l10n.enterPasscodeTitle;

    final subtitle = isSetup
        ? (isConfirmStep ? l10n.confirmPasscodeBody : l10n.createPasscodeBody)
        : l10n.enterPasscodeBody;

    final showBiometrics = !isSetup &&
        _biometricsAvailable == true &&
        settingsAsync.maybeWhen(
          data: (s) => s.biometricUnlockEnabled,
          orElse: () => false,
        );

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: tokens.space5,
                    vertical: tokens.space5,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const _BrandLockup(),
                      if (Env.useMockData) ...[
                        SizedBox(height: tokens.space4),
                        _MockBadge(label: l10n.mockModeBanner),
                      ],
                      SizedBox(height: tokens.space6),
                      if (isSetup)
                        Padding(
                          padding: EdgeInsets.only(bottom: tokens.space3),
                          child: _StepBadge(
                            label: l10n.passcodeStep(
                              isConfirmStep ? 2 : 1,
                              2,
                            ),
                          ),
                        ),
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: tokens.space2),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 320),
                        child: Text(
                          subtitle,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                            height: 1.4,
                          ),
                        ),
                      ),
                      if (auth.isLockedOut) ...[
                        SizedBox(height: tokens.space4),
                        _LockoutNotice(
                          message: l10n.lockoutMessage(_lockoutSeconds(auth)),
                        ),
                      ],
                      SizedBox(height: tokens.space5),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 320),
                        child: PasscodeKeypad(
                          length: PasscodeService.digits,
                          digits: _digits,
                          enabled: !_submitting && !auth.isLockedOut,
                          error: _shake,
                          onBiometric: showBiometrics ? _tryBiometrics : null,
                          onChanged: (value) => setState(() => _digits = value),
                          onSubmitted: _submit,
                        ),
                      ),
                      SizedBox(height: tokens.space2),
                      SizedBox(
                        height: tokens.space8,
                        child: isConfirmStep
                            ? TextButton(
                                onPressed: _submitting ? null : _startOver,
                                child: Text(l10n.startOver),
                              )
                            : null,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// App mark and name. Uses the flavor-aware display name so staging and dev
/// builds identify themselves on the lock screen.
class _BrandLockup extends StatelessWidget {
  const _BrandLockup();

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: theme.colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(tokens.radiusLg),
          ),
          child: Icon(
            Icons.monitor_heart_rounded,
            size: 32,
            color: theme.colorScheme.onPrimaryContainer,
          ),
        ),
        SizedBox(height: tokens.space3),
        Text(
          AppInfo.displayName,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.4,
          ),
        ),
        SizedBox(height: tokens.space1),
        Text(
          l10n.welcomeSubtitle,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _StepBadge extends StatelessWidget {
  const _StepBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: tokens.space3,
        vertical: tokens.space1,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(tokens.radiusLg),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}

class _MockBadge extends StatelessWidget {
  const _MockBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: tokens.space3,
        vertical: tokens.space1,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(tokens.radiusSm),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.onSecondaryContainer,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _LockoutNotice extends StatelessWidget {
  const _LockoutNotice({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: tokens.space3,
        vertical: tokens.space2,
      ),
      decoration: BoxDecoration(
        color: tokens.bannerBackground,
        borderRadius: BorderRadius.circular(tokens.radiusSm),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.lock_clock, size: 18, color: tokens.bannerForeground),
          SizedBox(width: tokens.space2),
          Flexible(
            child: Text(
              message,
              style: theme.textTheme.labelLarge?.copyWith(
                color: tokens.bannerForeground,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
