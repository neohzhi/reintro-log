import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Active bottom-nav branch index of [MainShell], kept in sync by [MainShell].
///
/// Branch screens stay alive offstage, so they use this provider to react to
/// tab switches; `StatefulNavigationShell.of(context)` doesn't notify offstage
/// branches.
class ActiveShellBranchIndexNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void set(int index) {
    if (state != index) state = index;
  }
}

final activeShellBranchIndexProvider =
    NotifierProvider<ActiveShellBranchIndexNotifier, int>(
      ActiveShellBranchIndexNotifier.new,
    );
