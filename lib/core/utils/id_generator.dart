import 'dart:math';

/// Locally unique id; the app never syncs, so global uniqueness isn't needed.
String generateId() {
  final timestamp = DateTime.now().microsecondsSinceEpoch;
  final randomSuffix = Random().nextInt(1 << 32);
  return '$timestamp-$randomSuffix';
}
