import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/presentation/auth_controller.dart';

Future<void> signOut(WidgetRef ref) {
  return ref.read(authControllerProvider).signOut();
}
