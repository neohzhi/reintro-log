import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:reintro_log/app/navigation_shell_provider.dart';

/// For a `ConsumerState` with its own multi-select mode inside
/// `StatefulShellRoute.indexedStack`: clears the selection when the bottom-nav
/// tab changes.
///
/// Shell screens stay alive offstage, so `dispose()` never runs. This listens
/// to [activeShellBranchIndexProvider] with `ref.listenManual`, which keeps
/// firing while offstage.
///
/// Usage:
/// ```dart
/// class _MyScreenState extends ConsumerState<MyScreen>
///     with ClearsSelectionOnTabChange<MyScreen> {
///   final Set<String> _selectedIds = {};
///
///   @override
///   bool get hasActiveSelection => _selectedIds.isNotEmpty;
///
///   @override
///   void clearSelectionForTabChange() => setState(_selectedIds.clear);
/// }
/// ```
mixin ClearsSelectionOnTabChange<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  ProviderSubscription<int>? _activeBranchIndexSubscription;

  bool get hasActiveSelection;

  /// Clears the selection; implementations should wrap the mutation in
  /// `setState`.
  void clearSelectionForTabChange();

  @override
  void initState() {
    super.initState();
    // listenManual (not ref.listen in build) keeps firing for the State's
    // lifetime, including offstage, when build doesn't run.
    _activeBranchIndexSubscription = ref.listenManual<int>(
      activeShellBranchIndexProvider,
      (previous, next) {
        // A selection implies this screen was visible, so an index change while
        // one exists means it just left view.
        if (previous != null && previous != next && hasActiveSelection) {
          clearSelectionForTabChange();
        }
      },
    );
  }

  @override
  void dispose() {
    _activeBranchIndexSubscription?.close();
    super.dispose();
  }
}
