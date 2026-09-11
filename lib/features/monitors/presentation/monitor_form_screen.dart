import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/providers.dart';
import '../../../core/domain/enums.dart';
import '../domain/check_result.dart';
import 'monitor_detail_screen.dart';
import '../../../core/theme/uplert_tokens.dart';
import '../../../core/widgets/empty_error_state.dart';
import '../../../l10n/app_localizations.dart';
import '../../dashboard/presentation/dashboard_list_controller.dart';
import '../../dashboard/presentation/dashboard_screen.dart';
import '../../settings/presentation/widgets/settings_widgets.dart';
import '../domain/monitor_group.dart';
import 'monitor_form_controller.dart';
import 'monitor_form_validator.dart';

final monitorGroupsProvider = FutureProvider.autoDispose<List<MonitorGroup>>(
  (ref) => ref.watch(monitorRepositoryProvider).listGroups(),
);

class MonitorFormScreen extends ConsumerStatefulWidget {
  const MonitorFormScreen({this.monitorId, super.key});

  final String? monitorId;

  @override
  ConsumerState<MonitorFormScreen> createState() => _MonitorFormScreenState();
}

class _MonitorFormScreenState extends ConsumerState<MonitorFormScreen> {
  bool _allowPop = false;
  late final TextEditingController _nameController;
  late final TextEditingController _urlController;
  late final TextEditingController _keywordController;
  late final TextEditingController _keywordNotController;
  late final TextEditingController _tagsController;
  late final TextEditingController _notesController;
  late final TextEditingController _statusCodesController;
  late final TextEditingController _degradedController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _urlController = TextEditingController();
    _keywordController = TextEditingController();
    _keywordNotController = TextEditingController();
    _tagsController = TextEditingController();
    _notesController = TextEditingController();
    _statusCodesController = TextEditingController(text: '200, 201, 204');
    _degradedController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _urlController.dispose();
    _keywordController.dispose();
    _keywordNotController.dispose();
    _tagsController.dispose();
    _notesController.dispose();
    _statusCodesController.dispose();
    _degradedController.dispose();
    super.dispose();
  }

  void _syncControllers(MonitorFormState form) {
    if (_nameController.text != form.monitor.name) {
      _nameController.text = form.monitor.name;
    }
    if (_urlController.text != form.monitor.url) {
      _urlController.text = form.monitor.url;
    }
    if (_keywordController.text != (form.monitor.keywordMustContain ?? '')) {
      _keywordController.text = form.monitor.keywordMustContain ?? '';
    }
    if (_keywordNotController.text !=
        (form.monitor.keywordMustNotContain ?? '')) {
      _keywordNotController.text = form.monitor.keywordMustNotContain ?? '';
    }
    if (_tagsController.text != form.tagsInput) {
      _tagsController.text = form.tagsInput;
    }
    if (_notesController.text != (form.monitor.notes ?? '')) {
      _notesController.text = form.monitor.notes ?? '';
    }
    if (_statusCodesController.text != form.statusCodesInput) {
      _statusCodesController.text = form.statusCodesInput;
    }
    final degraded = form.monitor.degradedThresholdMs?.toString() ?? '';
    if (_degradedController.text != degraded) {
      _degradedController.text = degraded;
    }
  }

  Future<bool> _onWillPop() async {
    final form = ref.read(monitorFormControllerProvider(widget.monitorId));
    if (!form.isDirty) return true;

    final l10n = AppLocalizations.of(context);
    final discard = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.unsavedChangesTitle),
        content: Text(l10n.unsavedChangesBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.discard),
          ),
        ],
      ),
    );
    return discard ?? false;
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final controller =
        ref.read(monitorFormControllerProvider(widget.monitorId).notifier);
    final saved = await controller.save();
    if (!mounted) return;

    if (saved != null) {
      ref.invalidate(dashboardSummaryProvider);
      ref.invalidate(dashboardListControllerProvider);
      ref.invalidate(monitorDetailProvider(saved.id));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.monitorSaved)),
      );
      context.pop(saved.id);
    }
  }

  String? _errorText(AppLocalizations l10n, Map<String, String> errors, String key) {
    final code = errors[key];
    if (code == null) return null;
    return switch (code) {
      'required' => l10n.validationRequired,
      'invalid' => l10n.validationInvalid,
      'range' => l10n.validationRange,
      _ => l10n.validationInvalid,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final form = ref.watch(monitorFormControllerProvider(widget.monitorId));
    final controller =
        ref.read(monitorFormControllerProvider(widget.monitorId).notifier);
    final groupsAsync = ref.watch(monitorGroupsProvider);

    if (!form.isLoading) {
      _syncControllers(form);
    }

    if (form.isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.addMonitorTitle)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (form.loadError != null && form.isEdit && form.monitor.name.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.editMonitorTitle)),
        body: ErrorState(
          title: l10n.errorGenericTitle,
          body: l10n.errorGenericBody,
          retryLabel: l10n.retry,
          onRetry: () => ref.invalidate(
            monitorFormControllerProvider(widget.monitorId),
          ),
        ),
      );
    }

    final stepLabels = [
      l10n.formStepBasics,
      l10n.formStepSchedule,
      l10n.formStepAlerting,
      l10n.formStepAdvanced,
    ];

    return PopScope(
      canPop: _allowPop || !form.isDirty,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        if (await _onWillPop() && context.mounted) {
          setState(() => _allowPop = true);
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted) context.pop();
          });
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(form.isEdit ? l10n.editMonitorTitle : l10n.addMonitorTitle),
          actions: [
            if (form.isSaving)
              Padding(
                padding: EdgeInsets.all(tokens.space3),
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: theme.colorScheme.primary,
                  ),
                ),
              )
            else
              TextButton(
                onPressed: _save,
                child: Text(l10n.save),
              ),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                tokens.space4,
                tokens.space2,
                tokens.space4,
                tokens.space3,
              ),
              child: Row(
                children: [
                  for (var i = 0; i < stepLabels.length; i++) ...[
                    Expanded(
                      child: _StepIndicator(
                        label: stepLabels[i],
                        index: i,
                        current: form.step,
                        onTap: () => controller.setStep(i),
                      ),
                    ),
                    if (i < stepLabels.length - 1)
                      SizedBox(width: tokens.space1),
                  ],
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(tokens.space4),
                child: switch (form.step) {
                  0 => _BasicsStep(
                      l10n: l10n,
                      form: form,
                      controller: controller,
                      groupsAsync: groupsAsync,
                      nameController: _nameController,
                      urlController: _urlController,
                      keywordController: _keywordController,
                      keywordNotController: _keywordNotController,
                      tagsController: _tagsController,
                      notesController: _notesController,
                      errorText: _errorText,
                    ),
                  1 => _ScheduleStep(
                      l10n: l10n,
                      form: form,
                      controller: controller,
                      errorText: _errorText,
                    ),
                  2 => _AlertingStep(
                      l10n: l10n,
                      form: form,
                      controller: controller,
                      degradedController: _degradedController,
                      errorText: _errorText,
                    ),
                  _ => _AdvancedStep(
                      l10n: l10n,
                      form: form,
                      controller: controller,
                      statusCodesController: _statusCodesController,
                      errorText: _errorText,
                    ),
                },
              ),
            ),
            if (form.loadError != null)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: tokens.space4),
                child: Text(
                  l10n.errorGenericBody,
                  style: TextStyle(color: theme.colorScheme.error),
                  semanticsLabel: l10n.errorGenericBody,
                ),
              ),
            if (form.testResult != null)
              _TestResultBanner(result: form.testResult!, l10n: l10n),
            _FormNavBar(
              step: form.step,
              isTesting: form.isTesting,
              onBack: form.step > 0 ? controller.previousStep : null,
              onNext: form.isSaving ? null : form.step < 3
                  ? () {
                      if (controller.nextStep()) return;
                    }
                  : _save,
              onTest: controller.runTestCheck,
              l10n: l10n,
            ),
          ],
        ),
      ),
    );
  }
}

class _StepIndicator extends StatelessWidget {
  const _StepIndicator({
    required this.label,
    required this.index,
    required this.current,
    required this.onTap,
  });

  final String label;
  final int index;
  final int current;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final active = index == current;
    final done = index < current;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(context.tokens.radiusSm),
      child: Column(
        children: [
          CircleAvatar(
            radius: 14,
            backgroundColor: active || done
                ? theme.colorScheme.primary
                : theme.colorScheme.surfaceContainerHighest,
            child: Text(
              '${index + 1}',
              style: theme.textTheme.labelSmall?.copyWith(
                color: active || done
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelSmall?.copyWith(
              fontWeight: active ? FontWeight.w700 : FontWeight.w500,
              color: active
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _BasicsStep extends StatelessWidget {
  const _BasicsStep({
    required this.l10n,
    required this.form,
    required this.controller,
    required this.groupsAsync,
    required this.nameController,
    required this.urlController,
    required this.keywordController,
    required this.keywordNotController,
    required this.tagsController,
    required this.notesController,
    required this.errorText,
  });

  final AppLocalizations l10n;
  final MonitorFormState form;
  final MonitorFormController controller;
  final AsyncValue<List<MonitorGroup>> groupsAsync;
  final TextEditingController nameController;
  final TextEditingController urlController;
  final TextEditingController keywordController;
  final TextEditingController keywordNotController;
  final TextEditingController tagsController;
  final TextEditingController notesController;
  final String? Function(AppLocalizations, Map<String, String>, String) errorText;

  @override
  Widget build(BuildContext context) {
    final monitor = form.monitor;
    final showHttp = monitor.monitorType == MonitorType.http ||
        monitor.monitorType == MonitorType.https ||
        monitor.monitorType == MonitorType.keyword;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: nameController,
          decoration: InputDecoration(
            labelText: l10n.monitorName,
            errorText: errorText(l10n, form.fieldErrors, 'name'),
          ),
          onChanged: controller.updateName,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: urlController,
          decoration: InputDecoration(
            labelText: l10n.monitorUrl,
            hintText: l10n.monitorUrlHint,
            errorText: errorText(l10n, form.fieldErrors, 'url'),
          ),
          keyboardType: TextInputType.url,
          autocorrect: false,
          onChanged: controller.updateUrl,
        ),
        const SizedBox(height: 16),
        Text(l10n.monitorType, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: MonitorType.values.map((type) {
            return ChoiceChip(
              label: Text(_typeLabel(l10n, type)),
              selected: monitor.monitorType == type,
              onSelected: (_) => controller.updateMonitorType(type),
            );
          }).toList(),
        ),
        if (showHttp) ...[
          const SizedBox(height: 16),
          DropdownButtonFormField<HttpMethod>(
            initialValue: monitor.httpMethod,
            decoration: InputDecoration(labelText: l10n.httpMethod),
            items: HttpMethod.values
                .map(
                  (m) => DropdownMenuItem(
                    value: m,
                    child: Text(m.name.toUpperCase()),
                  ),
                )
                .toList(),
            onChanged: (v) {
              if (v != null) controller.updateHttpMethod(v);
            },
          ),
        ],
        if (monitor.monitorType == MonitorType.keyword) ...[
          const SizedBox(height: 12),
          TextFormField(
            controller: keywordController,
            decoration: InputDecoration(
              labelText: l10n.keywordMustContain,
              errorText:
                  errorText(l10n, form.fieldErrors, 'keywordMustContain'),
            ),
            onChanged: controller.updateKeywordMustContain,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: keywordNotController,
            decoration: InputDecoration(labelText: l10n.keywordMustNotContain),
            onChanged: controller.updateKeywordMustNotContain,
          ),
        ],
        const SizedBox(height: 16),
        groupsAsync.when(
          loading: () => const SizedBox.shrink(),
          error: (_, _) => const SizedBox.shrink(),
          data: (groups) {
            if (groups.isEmpty) return const SizedBox.shrink();
            return DropdownButtonFormField<String?>(
              initialValue: monitor.groupId,
              decoration: InputDecoration(labelText: l10n.monitorGroup),
              items: [
                DropdownMenuItem(value: null, child: Text(l10n.filterAll)),
                ...groups.map(
                  (g) => DropdownMenuItem(value: g.id, child: Text(g.name)),
                ),
              ],
              onChanged: controller.updateGroupId,
            );
          },
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: tagsController,
          decoration: InputDecoration(
            labelText: l10n.monitorTags,
            hintText: l10n.monitorTagsHint,
          ),
          onChanged: controller.updateTagsInput,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: notesController,
          decoration: InputDecoration(labelText: l10n.monitorNotes),
          maxLines: 3,
          onChanged: controller.updateNotes,
        ),
      ],
    );
  }

  String _typeLabel(AppLocalizations l10n, MonitorType type) => switch (type) {
        MonitorType.http => 'HTTP',
        MonitorType.https => 'HTTPS',
        MonitorType.keyword => l10n.monitorTypeKeyword,
        MonitorType.ping => 'Ping',
        MonitorType.tcpPort => l10n.monitorTypeTcp,
        MonitorType.dns => 'DNS',
        MonitorType.sslExpiry => l10n.monitorTypeSsl,
        MonitorType.heartbeat => l10n.monitorTypeHeartbeat,
      };
}

class _ScheduleStep extends StatelessWidget {
  const _ScheduleStep({
    required this.l10n,
    required this.form,
    required this.controller,
    required this.errorText,
  });

  final AppLocalizations l10n;
  final MonitorFormState form;
  final MonitorFormController controller;
  final String? Function(AppLocalizations, Map<String, String>, String) errorText;

  @override
  Widget build(BuildContext context) {
    final monitor = form.monitor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.checkInterval, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: kAllowedCheckIntervals.map((seconds) {
            return ChoiceChip(
              label: Text(intervalLabel(seconds)),
              selected: monitor.checkIntervalSeconds == seconds,
              onSelected: (_) => controller.updateCheckInterval(seconds),
            );
          }).toList(),
        ),
        if (form.fieldErrors.containsKey('checkIntervalSeconds'))
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              errorText(l10n, form.fieldErrors, 'checkIntervalSeconds')!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        const SizedBox(height: 16),
        TextFormField(
          initialValue: monitor.timeoutSeconds.toString(),
          decoration: InputDecoration(
            labelText: l10n.timeoutSeconds,
            errorText: errorText(l10n, form.fieldErrors, 'timeoutSeconds'),
          ),
          keyboardType: TextInputType.number,
          onChanged: (v) {
            final n = int.tryParse(v);
            if (n != null) controller.updateTimeout(n);
          },
        ),
        const SizedBox(height: 12),
        TextFormField(
          initialValue: monitor.retriesBeforeDown.toString(),
          decoration: InputDecoration(
            labelText: l10n.retriesBeforeDown,
            errorText: errorText(l10n, form.fieldErrors, 'retriesBeforeDown'),
          ),
          keyboardType: TextInputType.number,
          onChanged: (v) {
            final n = int.tryParse(v);
            if (n != null) controller.updateRetries(n);
          },
        ),
        const SizedBox(height: 16),
        SettingsSectionCard(
          title: l10n.formStepSchedule,
          children: [
            SettingsSwitchTile(
              icon: Icons.redo,
              title: l10n.followRedirects,
              subtitle: l10n.followRedirectsSubtitle,
              value: monitor.followRedirects,
              onChanged: controller.updateFollowRedirects,
            ),
            SettingsSwitchTile(
              icon: Icons.verified_user_outlined,
              title: l10n.verifySsl,
              subtitle: l10n.verifySslSubtitle,
              value: monitor.verifySsl,
              onChanged: controller.updateVerifySsl,
            ),
            SettingsSwitchTile(
              icon: Icons.pause_circle_outline,
              title: l10n.statusPaused,
              subtitle: l10n.startPausedSubtitle,
              value: monitor.isPaused,
              onChanged: controller.updatePaused,
            ),
          ],
        ),
      ],
    );
  }
}

class _AlertingStep extends StatelessWidget {
  const _AlertingStep({
    required this.l10n,
    required this.form,
    required this.controller,
    required this.degradedController,
    required this.errorText,
  });

  final AppLocalizations l10n;
  final MonitorFormState form;
  final MonitorFormController controller;
  final TextEditingController degradedController;
  final String? Function(AppLocalizations, Map<String, String>, String) errorText;

  @override
  Widget build(BuildContext context) {
    final monitor = form.monitor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.priority, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        SegmentedButton<MonitorPriority>(
          segments: MonitorPriority.values
              .map(
                (p) => ButtonSegment(
                  value: p,
                  label: Text(_priorityLabel(l10n, p)),
                ),
              )
              .toList(),
          selected: {monitor.priority},
          onSelectionChanged: (s) => controller.updatePriority(s.first),
        ),
        const SizedBox(height: 16),
        SettingsSectionCard(
          title: l10n.formStepAlerting,
          children: [
            SettingsSwitchTile(
              icon: Icons.nightlight_outlined,
              title: l10n.bypassQuietHours,
              subtitle: l10n.bypassQuietHoursSubtitle,
              value: monitor.bypassQuietHours,
              onChanged: controller.updateBypassQuietHours,
            ),
            SettingsSwitchTile(
              icon: Icons.notifications_active_outlined,
              title: l10n.repeatUntilAcknowledged,
              subtitle: l10n.repeatUntilAcknowledgedSubtitle,
              value: monitor.repeatUntilAcknowledged,
              onChanged: controller.updateRepeatUntilAcknowledged,
            ),
          ],
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: degradedController,
          decoration: InputDecoration(
            labelText: l10n.degradedThresholdMs,
            hintText: l10n.degradedThresholdHint,
            errorText: errorText(l10n, form.fieldErrors, 'degradedThresholdMs'),
          ),
          keyboardType: TextInputType.number,
          onChanged: controller.updateDegradedThreshold,
        ),
      ],
    );
  }

  String _priorityLabel(AppLocalizations l10n, MonitorPriority p) =>
      switch (p) {
        MonitorPriority.critical => l10n.priorityCritical,
        MonitorPriority.high => l10n.priorityHigh,
        MonitorPriority.normal => l10n.priorityNormal,
        MonitorPriority.low => l10n.priorityLow,
      };
}

class _AdvancedStep extends StatelessWidget {
  const _AdvancedStep({
    required this.l10n,
    required this.form,
    required this.controller,
    required this.statusCodesController,
    required this.errorText,
  });

  final AppLocalizations l10n;
  final MonitorFormState form;
  final MonitorFormController controller;
  final TextEditingController statusCodesController;
  final String? Function(AppLocalizations, Map<String, String>, String) errorText;

  @override
  Widget build(BuildContext context) {
    final monitor = form.monitor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: statusCodesController,
          decoration: InputDecoration(
            labelText: l10n.expectedStatusCodes,
            hintText: '200, 201, 204',
            errorText: errorText(l10n, form.fieldErrors, 'expectedStatusCodes'),
          ),
          onChanged: controller.updateStatusCodesInput,
        ),
        const SizedBox(height: 16),
        TextFormField(
          initialValue: monitor.sslExpiryWarningDays.toString(),
          decoration: InputDecoration(
            labelText: l10n.sslExpiryWarningDays,
            errorText: errorText(l10n, form.fieldErrors, 'sslExpiryWarningDays'),
          ),
          keyboardType: TextInputType.number,
          onChanged: (v) {
            final n = int.tryParse(v);
            if (n != null) controller.updateSslWarningDays(n);
          },
        ),
        const SizedBox(height: 12),
        TextFormField(
          initialValue: monitor.domainExpiryWarningDays.toString(),
          decoration: InputDecoration(
            labelText: l10n.domainExpiryWarningDays,
            errorText:
                errorText(l10n, form.fieldErrors, 'domainExpiryWarningDays'),
          ),
          keyboardType: TextInputType.number,
          onChanged: (v) {
            final n = int.tryParse(v);
            if (n != null) controller.updateDomainWarningDays(n);
          },
        ),
      ],
    );
  }
}

class _TestResultBanner extends StatelessWidget {
  const _TestResultBanner({required this.result, required this.l10n});

  final CheckResult result;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final up = result.isUp;
    return Material(
      color: up ? theme.colorScheme.primaryContainer : theme.colorScheme.errorContainer,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            Icon(up ? Icons.check_circle : Icons.error, size: 18),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                l10n.testCheckResult(
                  result.statusCode?.toString() ?? '—',
                  result.responseTimeMs ?? 0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FormNavBar extends StatelessWidget {
  const _FormNavBar({
    required this.step,
    required this.isTesting,
    required this.onBack,
    required this.onNext,
    required this.onTest,
    required this.l10n,
  });

  final int step;
  final bool isTesting;
  final VoidCallback? onBack;
  final VoidCallback? onNext;
  final Future<void> Function() onTest;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.all(tokens.space4),
        child: Row(
          children: [
            if (onBack != null)
              OutlinedButton(onPressed: onBack, child: Text(l10n.back))
            else
              const SizedBox.shrink(),
            const Spacer(),
            OutlinedButton(
              onPressed: isTesting ? null : onTest,
              child: isTesting
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l10n.testCheck),
            ),
            SizedBox(width: tokens.space2),
            FilledButton(
              onPressed: onNext,
              child: Text(step < 3 ? l10n.continueLabel : l10n.save),
            ),
          ],
        ),
      ),
    );
  }
}
