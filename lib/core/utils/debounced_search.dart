import 'dart:async';

import 'package:material_ui/material_ui.dart';

/// State for a search box that filters a list: the controller and focus node,
/// the text as typed, and a debounced copy the list filters against so it
/// isn't re-filtered on every keystroke.
mixin DebouncedSearch<T extends StatefulWidget> on State<T> {
  static const _debounceDuration = Duration(milliseconds: 300);

  final searchController = TextEditingController();

  /// Owned explicitly so dialogs and deletes can unfocus it first; otherwise
  /// the keyboard can stay open behind a dialog, or the field can keep focus
  /// after its screen scrolls away.
  final searchFocusNode = FocusNode();

  /// Current text; drives the clear button without lagging behind the keyboard.
  String rawQuery = '';

  /// Debounced text; read it through [searchQuery].
  String debouncedQuery = '';

  Timer? _debounceTimer;

  /// The debounced text, trimmed: what to filter and highlight against.
  String get searchQuery => debouncedQuery.trim();

  void onSearchChanged(String value) {
    setState(() => rawQuery = value);
    _debounceTimer?.cancel();
    _debounceTimer = Timer(_debounceDuration, () {
      if (mounted && debouncedQuery != value) {
        setState(() => debouncedQuery = value);
      }
    });
  }

  void clearSearch() {
    _debounceTimer?.cancel();
    searchController.clear();
    setState(() {
      rawQuery = '';
      debouncedQuery = '';
    });
  }

  void unfocusSearch() {
    if (searchFocusNode.hasFocus) searchFocusNode.unfocus();
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    searchController.dispose();
    searchFocusNode.dispose();
    super.dispose();
  }
}
