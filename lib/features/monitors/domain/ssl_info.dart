import 'package:freezed_annotation/freezed_annotation.dart';

part 'ssl_info.freezed.dart';
part 'ssl_info.g.dart';

@freezed
abstract class SslInfo with _$SslInfo {
  const factory SslInfo({
    required String monitorId,
    String? issuer,
    String? subject,
    DateTime? validFrom,
    DateTime? validTo,
    int? daysRemaining,
    @Default(true) bool isValid,
    @Default(<String>[]) List<String> chainWarnings,
  }) = _SslInfo;

  factory SslInfo.fromJson(Map<String, dynamic> json) =>
      _$SslInfoFromJson(json);
}
