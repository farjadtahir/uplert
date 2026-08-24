import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/providers.dart';
import '../../../core/theme/uplert_tokens.dart';
import '../../../core/widgets/passcode_keypad.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/auth_controller.dart';

enum _ChangePasscodeStep { current, enter, confirm }

class ChangePasscodeScreen extends ConsumerStatefulWidget {
  const ChangePasscodeScreen({super.key});

  @override
  ConsumerState<ChangePasscodeScreen> createState() =>
      _ChangePasscodeScreenState();
}

class _ChangePasscodeScreenState extends ConsumerState<ChangePasscodeScreen> {
  String _digits = '';
  _ChangePasscodeStep _step = _ChangePasscodeStep.current;
  String? _currentPasscode;
  String? _newPasscode;
  bool _submitting = false;
  bool _shake = false;

  Future<void> _submit(String passcode) async {
    if (_submitting) return;
    setState(() => _submitting = true);
    final l10n = AppLocalizations.of(context);
    final auth = ref.read(authControllerProvider);

    switch (_step) {
      case _ChangePasscodeStep.current:
        final valid = await ref.read(passcodeServiceProvider).verify(passcode);
        if (!valid) {
          _fail(l10n.passcodeFailed);
          return;
        }
        setState(() {
          _currentPasscode = passcode;
          _digits = '';
          _step = _ChangePasscodeStep.enter;
          _submitting = false;
        });
      case _ChangePasscodeStep.enter:
        setState(() {
          _newPasscode = passcode;
          _digits = '';
          _step = _ChangePasscodeStep.confirm;
          _submitting = false;
        });
      case _ChangePasscodeStep.confirm:
        if (_newPasscode != passcode) {
          _fail(l10n.passcodeMismatch);
          setState(() {
            _step = _ChangePasscodeStep.enter;
            _newPasscode = null;
          });
          return;
        }
        final ok = await auth.changePasscode(_currentPasscode!, passcode);
        if (!mounted) return;
        if (ok) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.passcodeChanged)),
          );
          context.pop();
        } else {
          _fail(auth.error ?? l10n.errorGenericBody);
        }
    }
  }

  void _fail(String message) {
    setState(() {
      _submitting = false;
      _digits = '';
      _shake = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
    Future<void>.delayed(const Duration(milliseconds: 400), () {
      if (mounted) setState(() => _shake = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final auth = ref.watch(authControllerProvider);

    final title = switch (_step) {
      _ChangePasscodeStep.current => l10n.enterCurrentPasscode,
      _ChangePasscodeStep.enter => l10n.createPasscodeTitle,
      _ChangePasscodeStep.confirm => l10n.confirmPasscodeTitle,
    };

    return Scaffold(
      appBar: AppBar(title: Text(l10n.changePasscode)),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(tokens.space5),
          child: Column(
            children: [
              const Spacer(),
              AnimatedSlide(
                offset: _shake ? const Offset(0.04, 0) : Offset.zero,
                duration: const Duration(milliseconds: 80),
                child: Text(
                  title,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: tokens.space6),
              PasscodeKeypad(
                length: _step == _ChangePasscodeStep.current
                    ? auth.passcodeLength
                    : 6,
                digits: _digits,
                enabled: !_submitting,
                error: _shake,
                onChanged: (value) => setState(() => _digits = value),
                onSubmitted: _submit,
              ),
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}
