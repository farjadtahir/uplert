import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:uplert/core/persistence/snapshot_store.dart';

class _FakePathProvider extends PathProviderPlatform
    with MockPlatformInterfaceMixin {
  _FakePathProvider(this.root);
  final String root;

  @override
  Future<String?> getApplicationSupportPath() async => root;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory dir;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('uplert_store_test');
    PathProviderPlatform.instance = _FakePathProvider(dir.path);
  });

  tearDown(() => dir.deleteSync(recursive: true));

  test('returns null before anything has been saved', () async {
    expect(await FileSnapshotStore().read(), isNull);
  });

  test('writes and reads back a snapshot', () async {
    final store = FileSnapshotStore();
    await store.write({'version': 1, 'monitors': []});

    expect(await FileSnapshotStore().read(), {'version': 1, 'monitors': []});
  });

  test('the newest write wins when several happen in a row', () async {
    final store = FileSnapshotStore();
    await Future.wait([
      store.write({'version': 1, 'n': 1}),
      store.write({'version': 1, 'n': 2}),
      store.write({'version': 1, 'n': 3}),
    ]);

    expect((await store.read())!['n'], 3);
  });

  test('a corrupt file reads as null instead of throwing', () async {
    File('${dir.path}/uplert_state.json').writeAsStringSync('{not json');

    expect(await FileSnapshotStore().read(), isNull);
  });

  test('no half-written file is left behind', () async {
    final store = FileSnapshotStore();
    await store.write({'version': 1, 'monitors': []});

    final leftovers = dir
        .listSync()
        .map((e) => e.path.split('/').last)
        .where((name) => name.endsWith('.tmp'));
    expect(leftovers, isEmpty);
  });

  test('clear removes the saved state', () async {
    final store = FileSnapshotStore();
    await store.write({'version': 1});
    await store.clear();

    expect(await store.read(), isNull);
    expect(File('${dir.path}/uplert_state.json').existsSync(), isFalse);
  });

  test('the file on disk is valid JSON', () async {
    await FileSnapshotStore().write({'version': 1, 'monitors': []});

    final raw = File('${dir.path}/uplert_state.json').readAsStringSync();
    expect(jsonDecode(raw), isA<Map<String, dynamic>>());
  });
}
