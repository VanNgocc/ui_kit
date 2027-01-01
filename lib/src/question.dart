import 'package:flutter/material.dart';

import 'tokens.dart';

enum OptionStatus { idle, selected, correct, wrong }

enum CellStatus { empty, answered, correct, wrong, blank }

Widget optionTile({
  required int index,
  required String text,
  OptionStatus status = OptionStatus.idle,
  VoidCallback? onTap,
}) {
  final (accent, fill, icon) = switch (status) {
    OptionStatus.idle => (line, Colors.white, Icons.circle_outlined),
    OptionStatus.selected => (primary, soft, Icons.check),
    OptionStatus.correct => (green, greenBg, Icons.check),
    OptionStatus.wrong => (red, redBg, Icons.close),
  };
  final idle = status == OptionStatus.idle;

  return box(
    color: fill,
    border: accent,
    padding: 14,
    onTap: onTap,
    Row(spacing: 12, children: [
      CircleAvatar(
        radius: 16,
        backgroundColor: idle ? background : accent,
        child: Text('ABCD'[index], style: TextStyle(color: idle ? ink : Colors.white)),
      ),
      Expanded(child: Text(text, style: boldStyle)),
      Icon(icon, color: accent),
    ]),
  );
}

/// Thanh tiến độ chia đoạn.
Widget progressBar(List<bool> filled) => Row(spacing: 4, children: [
      for (final on in filled)
        Expanded(child: Container(height: 4, color: on ? primary : line)),
    ]);

/// Một dòng hai đầu, ví dụ số câu bên trái và nút bên phải.
Widget spread(Widget left, Widget right) =>
    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [left, right]);

Widget flagButton({required bool flagged, required VoidCallback onTap}) => TextButton.icon(
      onPressed: onTap,
      icon: flagged ? svg('yellow_flag', 16) : const Icon(Icons.outlined_flag, color: muted),
      label: Text(flagged ? 'Đã đánh dấu' : 'Đánh dấu', style: boldStyle),
    );

Widget warningBanner(String message) => box(
      color: redBg,
      border: redBg,
      padding: 12,
      Text(message,
          textAlign: TextAlign.center, style: const TextStyle(color: red, fontSize: 12)),
    );

Widget successBanner(String message, {required bool success}) => box(
      color: success ? greenBg : redBg,
      border: success ? green : red,
      Text(message, style: TextStyle(color: success ? green : red, fontWeight: FontWeight.w700)),
    );

Widget questionGrid({
  required List<CellStatus> cells,
  int? current,
  List<int> flags = const [],
  ValueChanged<int>? onTap,
}) =>
    GridView.count(
      crossAxisCount: 5,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        for (final (i, cell) in cells.indexed)
          Badge(
            isLabelVisible: flags.contains(i),
            backgroundColor: yellow,
            smallSize: 12,
            child: SizedBox.expand(child: _cell(i, cell, i == current, onTap)),
          ),
      ],
    );

Widget _cell(int i, CellStatus status, bool active, ValueChanged<int>? onTap) {
  final (fill, color, mark) = switch (status) {
    CellStatus.empty => (background, ink, ''),
    CellStatus.answered => (primary, Colors.white, ''),
    CellStatus.correct => (greenBg, green, '\n✓'),
    CellStatus.wrong => (redBg, red, '\n×'),
    CellStatus.blank => (Colors.white, muted, '\n—'),
  };

  return box(
    color: fill,
    border: active ? ink : line,
    padding: 0,
    onTap: onTap == null ? null : () => onTap(i),
    Center(
      child: Text('${i + 1}$mark',
          textAlign: TextAlign.center,
          style: TextStyle(color: color, fontWeight: FontWeight.w700)),
    ),
  );
}
