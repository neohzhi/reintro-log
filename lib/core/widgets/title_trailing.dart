import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// A [label] with [trailing] pinned to the top end, sharing a baseline.
///
/// Use instead of `Row(Expanded, Flexible)`, which reserves half the width for
/// [trailing] and strands it mid-row, or a shrink-wrapped `Wrap`. When the
/// label cannot fit beside [trailing] (large text, long translations),
/// [trailing] keeps the corner and the label moves below at full width.
class TitleTrailing extends MultiChildRenderObjectWidget {
  TitleTrailing({super.key, required Widget label, required Widget trailing})
    : super(children: [label, trailing]);

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderTitleTrailing(Directionality.of(context));

  @override
  void updateRenderObject(BuildContext context, RenderObject renderObject) {
    (renderObject as _RenderTitleTrailing).textDirection = Directionality.of(
      context,
    );
  }
}

typedef _Layout = ({Size size, Offset label, Offset trailing});

class _ParentData extends ContainerBoxParentData<RenderBox> {}

class _RenderTitleTrailing extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _ParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, _ParentData> {
  _RenderTitleTrailing(this._textDirection);

  static const double _gap = 8;
  static const double _runGap = 4;

  /// Share of the width a long label is owed before it moves below.
  static const double _minLabelShare = 0.4;

  TextDirection _textDirection;
  set textDirection(TextDirection value) {
    if (value == _textDirection) return;
    _textDirection = value;
    markNeedsLayout();
  }

  RenderBox get _label => firstChild!;
  RenderBox get _trailing => lastChild!;

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _ParentData) child.parentData = _ParentData();
  }

  BoxConstraints _trailingConstraints(BoxConstraints constraints) =>
      BoxConstraints(maxWidth: constraints.maxWidth);

  /// Shared by real and dry layout so the two cannot disagree.
  _Layout _computeLayout(
    BoxConstraints constraints,
    ChildLayouter layoutChild,
    ChildBaselineGetter baselineOf,
  ) {
    final trailingConstraints = _trailingConstraints(constraints);
    final trailingSize = layoutChild(_trailing, trailingConstraints);
    final labelMax = _label.getMaxIntrinsicWidth(double.infinity);
    final width = constraints.constrainWidth(
      constraints.hasBoundedWidth
          ? constraints.maxWidth
          : labelMax + _gap + trailingSize.width,
    );

    final room = math.max(0.0, width - trailingSize.width - _gap);
    // Never break a word, nor squeeze a long label into a sliver.
    final needed = math.max(
      _label.getMinIntrinsicWidth(double.infinity),
      math.min(labelMax, width * _minLabelShare),
    );
    final beside = needed <= room + precisionErrorTolerance;
    final labelConstraints = BoxConstraints(maxWidth: beside ? room : width);
    final labelSize = layoutChild(_label, labelConstraints);

    var labelTop = 0.0;
    var trailingTop = 0.0;
    if (beside) {
      final labelBaseline = baselineOf(
        _label,
        labelConstraints,
        TextBaseline.alphabetic,
      );
      final trailingBaseline = baselineOf(
        _trailing,
        trailingConstraints,
        TextBaseline.alphabetic,
      );
      if (labelBaseline != null && trailingBaseline != null) {
        labelTop = math.max(0.0, trailingBaseline - labelBaseline);
        trailingTop = math.max(0.0, labelBaseline - trailingBaseline);
      }
    } else {
      labelTop = trailingSize.height + _runGap;
    }

    final rtl = _textDirection == TextDirection.rtl;
    return (
      size: constraints.constrain(
        Size(
          width,
          math.max(
            labelTop + labelSize.height,
            trailingTop + trailingSize.height,
          ),
        ),
      ),
      label: Offset(rtl ? width - labelSize.width : 0, labelTop),
      trailing: Offset(rtl ? 0 : width - trailingSize.width, trailingTop),
    );
  }

  @override
  void performLayout() {
    final layout = _computeLayout(
      constraints,
      ChildLayoutHelper.layoutChild,
      ChildLayoutHelper.getBaseline,
    );
    _parentDataOf(_label).offset = layout.label;
    _parentDataOf(_trailing).offset = layout.trailing;
    size = layout.size;
  }

  _Layout _dryLayout(BoxConstraints constraints) => _computeLayout(
    constraints,
    ChildLayoutHelper.dryLayoutChild,
    ChildLayoutHelper.getDryBaseline,
  );

  @override
  Size computeDryLayout(BoxConstraints constraints) =>
      _dryLayout(constraints).size;

  // [trailing] is always on the first line, so it provides the baseline.
  @override
  double? computeDryBaseline(
    BoxConstraints constraints,
    TextBaseline baseline,
  ) {
    final distance = _trailing.getDryBaseline(
      _trailingConstraints(constraints),
      baseline,
    );
    return distance == null
        ? null
        : distance + _dryLayout(constraints).trailing.dy;
  }

  @override
  double? computeDistanceToActualBaseline(TextBaseline baseline) {
    final distance = _trailing.getDistanceToActualBaseline(baseline);
    return distance == null
        ? null
        : distance + _parentDataOf(_trailing).offset.dy;
  }

  @override
  double computeMinIntrinsicWidth(double height) => math.max(
    _label.getMinIntrinsicWidth(height),
    _trailing.getMinIntrinsicWidth(height),
  );

  @override
  double computeMaxIntrinsicWidth(double height) =>
      _label.getMaxIntrinsicWidth(height) +
      _gap +
      _trailing.getMaxIntrinsicWidth(height);

  @override
  double computeMinIntrinsicHeight(double width) =>
      _dryLayout(BoxConstraints(maxWidth: width)).size.height;

  @override
  double computeMaxIntrinsicHeight(double width) =>
      computeMinIntrinsicHeight(width);

  @override
  void paint(PaintingContext context, Offset offset) =>
      defaultPaint(context, offset);

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      defaultHitTestChildren(result, position: position);

  _ParentData _parentDataOf(RenderBox child) =>
      child.parentData! as _ParentData;
}
