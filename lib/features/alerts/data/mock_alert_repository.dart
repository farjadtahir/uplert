import '../../monitors/data/mock_seed.dart';
import '../domain/alert_history_item.dart';
import '../domain/alert_repository.dart';
import '../domain/notification_profile.dart';

class MockAlertRepository implements AlertRepository {
  MockAlertRepository(this._seed, {this.onChanged});

  /// Called after a saved notification profile changes.
  final Future<void> Function()? onChanged;

  final MockSeed _seed;

  @override
  Future<List<AlertHistoryItem>> listAlertHistory({
    bool? unreadOnly,
    String? type,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 60));
    var items = List<AlertHistoryItem>.from(_seed.alerts);
    if (unreadOnly == true) {
      items = items.where((a) => !a.isRead).toList();
    }
    if (type != null) {
      items = items.where((a) => a.type.name == type).toList();
    }
    items.sort((a, b) => b.deliveredAt.compareTo(a.deliveredAt));
    return items;
  }

  @override
  Future<void> markRead(String id) async {
    final i = _seed.alerts.indexWhere((a) => a.id == id);
    if (i >= 0) {
      _seed.alerts[i] = _seed.alerts[i].copyWith(isRead: true);
    }
  }

  @override
  Future<void> clearAll() async {
    _seed.alerts.clear();
  }

  @override
  Future<AlertHistoryItem> recordDelivered(AlertHistoryItem item) async {
    _seed.alerts.insert(0, item);
    return item;
  }

  @override
  Future<List<NotificationProfile>> listProfiles() async => _seed.profiles;

  @override
  Future<NotificationProfile> upsertProfile(NotificationProfile profile) async {
    final i = _seed.profiles.indexWhere((p) => p.id == profile.id);
    if (i >= 0) {
      _seed.profiles[i] = profile;
    } else {
      _seed.profiles.add(profile);
    }
    await onChanged?.call();
    return profile;
  }
}
