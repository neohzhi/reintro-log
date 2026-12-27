import 'package:material_ui/material_ui.dart';

import 'package:reintro_log/core/constants/ui_copy.dart';
import 'package:reintro_log/core/widgets/selectable_pill.dart';

class ObservationTagGrid extends StatefulWidget {
  final List<String> primaryTags;
  final List<String> moreTags;
  final Set<String> selectedTags;
  final ValueChanged<String> onToggle;

  const ObservationTagGrid({
    super.key,
    required this.primaryTags,
    this.moreTags = const [],
    required this.selectedTags,
    required this.onToggle,
  });

  @override
  State<ObservationTagGrid> createState() => _ObservationTagGridState();
}

class _ObservationTagGridState extends State<ObservationTagGrid> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final hasHiddenSelection = widget.selectedTags.any(
      widget.moreTags.contains,
    );
    final expanded = _expanded || hasHiddenSelection;
    // Collapsing would hide selected tags, so the list stays open (no "Show
    // less") while an extra tag is selected.
    final canCollapse = expanded && !hasHiddenSelection;
    final visibleTags = [
      ...widget.primaryTags,
      if (expanded) ...widget.moreTags,
    ];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final tag in visibleTags) _buildChip(context, tag),
        if (!expanded && widget.moreTags.isNotEmpty)
          ActionPill(
            icon: Icons.expand_more,
            label: '${widget.moreTags.length} more',
            onPressed: () => setState(() => _expanded = true),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            visualDensity: VisualDensity.comfortable,
          ),
        if (canCollapse && widget.moreTags.isNotEmpty)
          ActionPill(
            icon: Icons.expand_less,
            label: UiCopy.checkInShowLess,
            onPressed: () => setState(() => _expanded = false),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            visualDensity: VisualDensity.comfortable,
          ),
      ],
    );
  }

  Widget _buildChip(BuildContext context, String tag) {
    final selected = widget.selectedTags.contains(tag);
    return SelectablePill(
      label: tag,
      selected: selected,
      onSelected: (_) => widget.onToggle(tag),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      visualDensity: VisualDensity.comfortable,
    );
  }
}
