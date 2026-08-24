import 'package:freezed_annotation/freezed_annotation.dart';

part 'monitor_group.freezed.dart';
part 'monitor_group.g.dart';

@freezed
abstract class MonitorGroup with _$MonitorGroup {
  const factory MonitorGroup({
    required String id,
    required String name,
    /// ARGB colour as 0xAARRGGBB int for transport; mapped to Color in UI via tokens.
    required int colour,
    String? icon,
    @Default(<String>[]) List<String> monitorIds,
  }) = _MonitorGroup;

  factory MonitorGroup.fromJson(Map<String, dynamic> json) =>
      _$MonitorGroupFromJson(json);
}
