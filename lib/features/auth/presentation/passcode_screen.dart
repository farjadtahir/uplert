import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/env.dart';
import '../../../core/di/providers.dart';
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
    if (!ok) {
      setState(() => _submitting = false);
      final auth = ref.read(authControllerProvider);
      if (auth.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(auth.error!)),
        );
      }
    } else {
      setState(() => _submitting = false);
    }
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
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.passcodeMismatch)),
        );
        await Future<void>.delayed(const Duration(milliseconds: 400));
        if (mounted) setState(() => _shake = false);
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
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
      await Future<void>.delayed(const Duration(milliseconds: 400));
      if (mounted) setState(() => _shake = false);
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

    final title = auth.needsPasscodeSetup
        ? (_step == _PasscodeStep.enter
            ? l10n.createPasscodeTitle
            : l10n.confirmPasscodeTitle)
        : l10n.enterPasscodeTitle;

    final subtitle = auth.needsPasscodeSetup
        ? (_step == _PasscodeStep.enter
            ? l10n.createPasscodeBody
            : l10n.confirmPasscodeBody)
        : l10n.enterPasscodeBody;

    final showBiometrics = !auth.needsPasscodeSetup &&
        _biometricsAvailable == true &&
        settingsAsync.maybeWhen(
          data: (s) => s.biometricUnlockEnabled,
          orElse: () => false,
        );

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(tokens.space5),
          child: Column(
            children: [
              SizedBox(height: tokens.space6),
              Text(
                l10n.welcomeTitle,
                style: theme.textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: tokens.space2),
              Text(
                l10n.welcomeSubtitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              if (Env.useMockData) ...[
                SizedBox(height: tokens.space4),
                Material(
                  color: theme.colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(tokens.radiusSm),
                  child: Padding(
                    padding: EdgeInsets.all(tokens.space3),
                    child: Text(
                      l10n.mockModeBanner,
                      style: theme.textTheme.labelLarge,
                    ),
                  ),
                ),
              ],
              const Spacer(),
              AnimatedSlide(
                offset: _shake ? const Offset(0.04, 0) : Offset.zero,
                duration: const Duration(milliseconds: 80),
                child: Column(
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: tokens.space2),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    if (auth.isLockedOut) ...[
                      SizedBox(height: tokens.space2),
                      Text(
                        l10n.lockoutMessage(_lockoutSeconds(auth)),
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: theme.colorScheme.error,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(height: tokens.space6),
              PasscodeKeypad(
                length: auth.needsPasscodeSetup ? 6 : auth.passcodeLength,
                digits: _digits,
                enabled: !_submitting && !auth.isLockedOut,
                error: _shake,
                onChanged: (value) => setState(() => _digits = value),
                onSubmitted: _submit,
              ),
              if (showBiometrics) ...[
                SizedBox(height: tokens.space4),
                TextButton.icon(
                  onPressed: _submitting ? null : _tryBiometrics,
                  icon: const Icon(Icons.fingerprint),
                  label: Text(l10n.useBiometrics),
                ),
              ],
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}
