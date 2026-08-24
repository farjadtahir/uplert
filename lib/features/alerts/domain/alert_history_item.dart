import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/domain/enums.dart';

part 'alert_history_item.freezed.dart';
part 'alert_history_item.g.dart';

@freezed
abstract class AlertHistoryItem with _$AlertHistoryItem {
  const factory AlertHistoryItem({
    required String id,
    required AlertType type,
    required String monitorId,
    String? incidentId,
    required DateTime deliveredAt,
    @Default(false) bool isRead,
    String? title,
    String? body,
    String? monitorName,
  }) = _AlertHistoryItem;

  factory AlertHistoryItem.fromJson(Map<String, dynamic> json) =>
      _$AlertHistoryItemFromJson(json);
}
