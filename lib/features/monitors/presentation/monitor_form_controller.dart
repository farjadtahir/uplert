import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/di/providers.dart';
import '../../../core/domain/enums.dart';
import '../domain/check_result.dart';
import '../domain/monitor.dart';
import 'monitor_form_validator.dart';

final monitorFormControllerProvider = AutoDisposeNotifierProviderFamily<
    MonitorFormController, MonitorFormState, String?>(MonitorFormController.new);

class MonitorFormState {
  const MonitorFormState({
    required this.monitor,
    this.tagsInput = '',
    this.statusCodesInput = '200, 201, 204',
    this.step = 0,
    this.fieldErrors = const {},
    this.isDirty = false,
    this.isLoading = false,
    this.isSaving = false,
    this.isTesting = false,
    this.testResult,
    this.loadError,
    this.isEdit = false,
  });

  final Monitor monitor;
  final String tagsInput;
  final String statusCodesInput;
  final int step;
  final Map<String, String> fieldErrors;
  final bool isDirty;
  final bool isLoading;
  final bool isSaving;
  final bool isTesting;
  final CheckResult? testResult;
  final String? loadError;
  final bool isEdit;

  MonitorFormState copyWith({
    Monitor? monitor,
    String? tagsInput,
    String? statusCodesInput,
    int? step,
    Map<String, String>? fieldErrors,
    bool? isDirty,
    bool? isLoading,
    bool? isSaving,
    bool? isTesting,
    CheckResult? testResult,
    bool clearTestResult = false,
    String? loadError,
    bool clearLoadError = false,
    bool? isEdit,
    bool clearErrors = false,
  }) {
    return MonitorFormState(
      monitor: monitor ?? this.monitor,
      tagsInput: tagsInput ?? this.tagsInput,
      statusCodesInput: statusCodesInput ?? this.statusCodesInput,
      step: step ?? this.step,
      fieldErrors: clearErrors ? const {} : (fieldErrors ?? this.fieldErrors),
      isDirty: isDirty ?? this.isDirty,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      isTesting: isTesting ?? this.isTesting,
      testResult: clearTestResult ? null : (testResult ?? this.testResult),
      loadError: clearLoadError ? null : (loadError ?? this.loadError),
      isEdit: isEdit ?? this.isEdit,
    );
  }
}

class MonitorFormController
    extends AutoDisposeFamilyNotifier<MonitorFormState, String?> {
  @override
  MonitorFormState build(String? monitorId) {
    if (monitorId != null) {
      Future.microtask(() => _loadExisting(monitorId));
      return MonitorFormState(
        monitor: _emptyDraft(),
        isLoading: true,
        isEdit: true,
      );
    }
    return MonitorFormState(monitor: _emptyDraft());
  }

  Monitor _emptyDraft() {
    final now = DateTime.now().toUtc();
    return Monitor(
      id: const Uuid().v4(),
      name: '',
      url: '',
      monitorType: MonitorType.https,
      createdAt: now,
      updatedAt: now,
    );
  }

  Future<void> _loadExisting(String id) async {
    try {
      final monitor = await ref.read(monitorRepositoryProvider).getMonitor(id);
      state = state.copyWith(
        monitor: monitor,
        tagsInput: monitor.tags.join(', '),
        statusCodesInput: monitor.expectedStatusCodes.join(', '),
        isLoading: false,
        isEdit: true,
        clearLoadError: true,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, loadError: e.toString());
    }
  }

  void setStep(int step) {
    state = state.copyWith(step: step, clearErrors: true);
  }

  bool nextStep() {
    final validation = validateMonitorForm(
      monitor: _draftWithParsedFields(),
      validateAllSteps: false,
      step: state.step,
    );
    if (!validation.isValid) {
      state = state.copyWith(fieldErrors: validation.fieldErrors);
      return false;
    }
    if (state.step < 3) {
      state = state.copyWith(step: state.step + 1, clearErrors: true);
    }
    return true;
  }

  void previousStep() {
    if (state.step > 0) {
      state = state.copyWith(step: state.step - 1, clearErrors: true);
    }
  }

  void updateName(String value) {
    state = state.copyWith(
      monitor: state.monitor.copyWith(name: value),
      isDirty: true,
    );
  }

  void updateUrl(String value) {
    state = state.copyWith(
      monitor: state.monitor.copyWith(url: value),
      isDirty: true,
    );
  }

  void updateMonitorType(MonitorType type) {
    state = state.copyWith(
      monitor: state.monitor.copyWith(monitorType: type),
      isDirty: true,
    );
  }

  void updateHttpMethod(HttpMethod method) {
    state = state.copyWith(
      monitor: state.monitor.copyWith(httpMethod: method),
      isDirty: true,
    );
  }

  void updateKeywordMustContain(String? value) {
    state = state.copyWith(
      monitor: state.monitor.copyWith(keywordMustContain: value),
      isDirty: true,
    );
  }

  void updateKeywordMustNotContain(String? value) {
    state = state.copyWith(
      monitor: state.monitor.copyWith(keywordMustNotContain: value),
      isDirty: true,
    );
  }

  void updateTagsInput(String value) {
    state = state.copyWith(tagsInput: value, isDirty: true);
  }

  void updateNotes(String? value) {
    state = state.copyWith(
      monitor: state.monitor.copyWith(notes: value),
      isDirty: true,
    );
  }

  void updateGroupId(String? groupId) {
    state = state.copyWith(
      monitor: state.monitor.copyWith(groupId: groupId),
      isDirty: true,
    );
  }

  void updateCheckInterval(int seconds) {
    state = state.copyWith(
      monitor: state.monitor.copyWith(checkIntervalSeconds: seconds),
      isDirty: true,
    );
  }

  void updateTimeout(int seconds) {
    state = state.copyWith(
      monitor: state.monitor.copyWith(timeoutSeconds: seconds),
      isDirty: true,
    );
  }

  void updateRetries(int retries) {
    state = state.copyWith(
      monitor: state.monitor.copyWith(retriesBeforeDown: retries),
      isDirty: true,
    );
  }

  void updateFollowRedirects(bool value) {
    state = state.copyWith(
      monitor: state.monitor.copyWith(followRedirects: value),
      isDirty: true,
    );
  }

  void updateVerifySsl(bool value) {
    state = state.copyWith(
      monitor: state.monitor.copyWith(verifySsl: value),
      isDirty: true,
    );
  }

  void updatePaused(bool value) {
    state = state.copyWith(
      monitor: state.monitor.copyWith(isPaused: value),
      isDirty: true,
    );
  }

  void updatePriority(MonitorPriority priority) {
    state = state.copyWith(
      monitor: state.monitor.copyWith(priority: priority),
      isDirty: true,
    );
  }

  void updateBypassQuietHours(bool value) {
    state = state.copyWith(
      monitor: state.monitor.copyWith(bypassQuietHours: value),
      isDirty: true,
    );
  }

  void updateRepeatUntilAcknowledged(bool value) {
    state = state.copyWith(
      monitor: state.monitor.copyWith(repeatUntilAcknowledged: value),
      isDirty: true,
    );
  }

  void updateDegradedThreshold(String? raw) {
    final ms = raw == null || raw.trim().isEmpty ? null : int.tryParse(raw);
    state = state.copyWith(
      monitor: state.monitor.copyWith(degradedThresholdMs: ms),
      isDirty: true,
    );
  }

  void updateStatusCodesInput(String value) {
    state = state.copyWith(statusCodesInput: value, isDirty: true);
  }

  void updateSslWarningDays(int days) {
    state = state.copyWith(
      monitor: state.monitor.copyWith(sslExpiryWarningDays: days),
      isDirty: true,
    );
  }

  void updateDomainWarningDays(int days) {
    state = state.copyWith(
      monitor: state.monitor.copyWith(domainExpiryWarningDays: days),
      isDirty: true,
    );
  }

  Monitor _draftWithParsedFields() {
    final normalizedUrl = normalizeMonitorUrl(
      state.monitor.url,
      state.monitor.monitorType,
    );
    return state.monitor.copyWith(
      url: normalizedUrl,
      tags: parseTags(state.tagsInput),
      expectedStatusCodes: parseStatusCodes(state.statusCodesInput),
    );
  }

  Future<Monitor?> save() async {
    if (state.isSaving) return null;
    final draft = _draftWithParsedFields();
    final validation = validateMonitorForm(
      monitor: draft,
      validateAllSteps: true,
    );
    if (!validation.isValid) {
      state = state.copyWith(fieldErrors: validation.fieldErrors);
      return null;
    }

    state = state.copyWith(isSaving: true, clearErrors: true, clearLoadError: true);
    try {
      final repo = ref.read(monitorRepositoryProvider);
      final now = DateTime.now().toUtc();
      final toSave = draft.copyWith(
        updatedAt: now,
        createdAt: state.isEdit ? draft.createdAt : now,
        currentStatus: state.isEdit
            ? draft.currentStatus
            : MonitorStatus.unknown,
        nextCheckAt: now.add(Duration(seconds: draft.checkIntervalSeconds)),
      );

      final saved = state.isEdit
          ? await repo.updateMonitor(toSave)
          : await repo.createMonitor(toSave);

      state = state.copyWith(isSaving: false, isDirty: false, monitor: saved);
      return saved;
    } catch (e) {
      state = state.copyWith(isSaving: false, loadError: e.toString());
      return null;
    }
  }

  Future<void> runTestCheck() async {
    if (state.isTesting || state.isSaving) return;
    final draft = _draftWithParsedFields();
    final validation = validateMonitorForm(
      monitor: draft,
      validateAllSteps: false,
      step: 0,
    );
    if (!validation.isValid) {
      state = state.copyWith(fieldErrors: validation.fieldErrors);
      return;
    }

    state = state.copyWith(isTesting: true, clearTestResult: true, clearLoadError: true);
    try {
      final repo = ref.read(monitorRepositoryProvider);
      final result = state.isEdit
          ? await repo.checkNow(state.monitor.id)
          : await repo.testCheckDraft(draft);
      state = state.copyWith(isTesting: false, testResult: result);
    } catch (e) {
      state = state.copyWith(isTesting: false, loadError: e.toString());
    }
  }
}
