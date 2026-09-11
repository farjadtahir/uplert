import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

/// Durable storage for the app's user-owned state.
///
/// The app keeps its working state in memory; this is what makes that state
/// survive the process being killed. Reads never throw — a missing or damaged
/// file yields `null` so a bad snapshot can't stop the app from starting.
abstract class SnapshotStore {
  Future<Map<String, dynamic>?> read();

  Future<void> write(Map<String, dynamic> snapshot);

  Future<void> clear();
}

/// Writes a single JSON file in the app's private support directory.
class FileSnapshotStore implements SnapshotStore {
  FileSnapshotStore({this.fileName = 'uplert_state.json'});

  final String fileName;

  File? _cachedFile;

  /// Serialises writes so two quick edits can't interleave and corrupt the file.
  Future<void> _queue = Future<void>.value();

  Future<File> _file() async {
    final cached = _cachedFile;
    if (cached != null) return cached;
    final dir = await getApplicationSupportDirectory();
    if (!dir.existsSync()) {
      await dir.create(recursive: true);
    }
    return _cachedFile = File('${dir.path}/$fileName');
  }

  @override
  Future<Map<String, dynamic>?> read() async {
    try {
      final file = await _file();
      if (!file.existsSync()) return null;
      final raw = await file.readAsString();
      if (raw.trim().isEmpty) return null;
      final decoded = jsonDecode(raw);
      return decoded is Map<String, dynamic> ? decoded : null;
    } catch (error) {
      debugPrint('Uplert: could not read saved state ($error)');
      return null;
    }
  }

  @override
  Future<void> write(Map<String, dynamic> snapshot) {
    return _enqueue(() async {
      final file = await _file();
      // Write beside the target and rename, so a kill mid-write leaves the
      // previous good snapshot intact rather than a half-written file.
      final temp = File('${file.path}.tmp');
      await temp.writeAsString(jsonEncode(snapshot), flush: true);
      await temp.rename(file.path);
    });
  }

  @override
  Future<void> clear() {
    return _enqueue(() async {
      final file = await _file();
      if (file.existsSync()) await file.delete();
      _cachedFile = null;
    });
  }

  Future<void> _enqueue(Future<void> Function() action) {
    final next = _queue.then((_) async {
      try {
        await action();
      } catch (error) {
        // Losing a write must not break the action the user just took; the
        // in-memory state is still correct for this session.
        debugPrint('Uplert: could not save state ($error)');
      }
    });
    _queue = next;
    return next;
  }
}

/// In-memory store for tests and for builds with no writable storage.
class InMemorySnapshotStore implements SnapshotStore {
  Map<String, dynamic>? _snapshot;

  @override
  Future<Map<String, dynamic>?> read() async => _snapshot;

  @override
  Future<void> write(Map<String, dynamic> snapshot) async {
    // Round-trip through JSON so tests exercise the same encoding as the file
    // store and can't accidentally share mutable objects with the seed.
    _snapshot = jsonDecode(jsonEncode(snapshot)) as Map<String, dynamic>;
  }

  @override
  Future<void> clear() async => _snapshot = null;
}
