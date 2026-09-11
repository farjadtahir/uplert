import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/config/app_info.dart';
import 'core/di/providers.dart';
import 'core/persistence/snapshot_store.dart';
import 'core/theme/theme_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppInfo.initialize();
  final prefs = await SharedPreferences.getInstance();

  // Load whatever the last session saved before any screen is built, so the
  // app starts with the user's monitors rather than an empty seed.
  final snapshotStore = FileSnapshotStore();
  final snapshot = await snapshotStore.read();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        snapshotStoreProvider.overrideWithValue(snapshotStore),
        restoredSnapshotProvider.overrideWithValue(snapshot),
      ],
      child: const UplertApp(),
    ),
  );
}
