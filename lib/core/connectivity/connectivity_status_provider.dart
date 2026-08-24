import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final connectivityStatusProvider = StreamProvider.autoDispose<List<ConnectivityResult>>((ref) {
  return Connectivity().onConnectivityChanged;
});

final isOfflineProvider = Provider.autoDispose<bool>((ref) {
  final async = ref.watch(connectivityStatusProvider);
  return async.maybeWhen(
    data: (results) => results.every((r) => r == ConnectivityResult.none),
    orElse: () => false,
  );
});
