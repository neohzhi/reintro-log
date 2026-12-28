import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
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
    final l10n = context.l10n;
    final hasHiddenSelection = widget.selectedTags.any(
      widget.moreTags.contains,
    );
    final expanded = _expanded || hasHiddenSelection;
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
            label: l10n.checkInMoreTags(widget.moreTags.length),
            onPressed: () => setState(() => _expanded = true),
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 8,
              vertical: 4,
            ),
            visualDensity: VisualDensity.comfortable,
          ),
        if (canCollapse && widget.moreTags.isNotEmpty)
          ActionPill(
            icon: Icons.expand_less,
            label: l10n.checkInShowLess,
            onPressed: () => setState(() => _expanded = false),
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 8,
              vertical: 4,
            ),
            visualDensity: VisualDensity.comfortable,
          ),
      ],
    );
  }

  Widget _buildChip(BuildContext context, String canonicalTag) {
    final selected = widget.selectedTags.contains(canonicalTag);
    return SelectablePill(
      label: localizedObservationTag(canonicalTag, context.l10n),
      selected: selected,
      onSelected: (_) => widget.onToggle(canonicalTag),
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      visualDensity: VisualDensity.comfortable,
    );
  }
}
