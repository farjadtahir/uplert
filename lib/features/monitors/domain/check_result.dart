import 'package:freezed_annotation/freezed_annotation.dart';

part 'check_result.freezed.dart';
part 'check_result.g.dart';

@freezed
abstract class CheckResult with _$CheckResult {
  const factory CheckResult({
    required String id,
    required String monitorId,
    required DateTime timestamp,
    required bool isUp,
    int? statusCode,
    int? responseTimeMs,
    String? region,
    String? errorType,
    String? errorMessage,
    Map<String, String>? responseHeadersSnapshot,
    @Default(false) bool isDegraded,
    @Default(false) bool isMaintenance,
  }) = _CheckResult;

  factory CheckResult.fromJson(Map<String, dynamic> json) =>
      _$CheckResultFromJson(json);
}
