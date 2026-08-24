import 'package:freezed_annotation/freezed_annotation.dart';

part 'device_token.freezed.dart';
part 'device_token.g.dart';

@freezed
abstract class DeviceToken with _$DeviceToken {
  const factory DeviceToken({
    required String id,
    required String token,
    required String platform,
    String? deviceName,
    required DateTime registeredAt,
    DateTime? lastSeenAt,
  }) = _DeviceToken;

  factory DeviceToken.fromJson(Map<String, dynamic> json) =>
      _$DeviceTokenFromJson(json);
}
