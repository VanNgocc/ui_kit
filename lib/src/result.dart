import 'package:flutter/material.dart';

import 'tokens.dart';
import 'home.dart';

Widget statRow({
  required int first,
  required int second,
  required int third,
  required List<String> labels,
}) {
  Widget stat(int value, String label, Color fill, Color color) => Expanded(
        child: box(
          color: fill,
          padding: 10,
          Column(children: [
            Text('$value', style: titleStyle.copyWith(color: color)),
            Text(label, style: TextStyle(color: color, fontSize: 12)),
          ]),
        ),
      );

  return Row(spacing: 10, children: [
    stat(first, labels[0], soft, primary),
    stat(second, labels[1], redBg, red),
    stat(third, labels[2], yellowBg, ink),
  ]);
}

Widget scoreCard({
  required int score,
  required int total,
  required bool passed,
  required String subject,
  required String subtitle,
}) =>
    box(
      color: ink,
      border: ink,
      padding: 20,
      Row(spacing: 20, children: [
        Stack(alignment: Alignment.center, children: [
          Container(
            width: 100,
            height: 100,
            child: CircularProgressIndicator(
              value: score / total,
              strokeWidth: 9,
              color: const Color(0xFF86E3C4),
              backgroundColor: Colors.white24,
            ),
          ),
          Text('$score/$total', style: titleStyle.copyWith(color: Colors.white)),
        ]),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 8, children: [
            pill(passed ? 'Đạt' : 'Chưa đạt',
                color: passed ? greenBg : redBg, textColor: passed ? green : red),
            Text(subject, style: titleStyle.copyWith(color: Colors.white)),
            Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 12)),
          ]),
        ),
      ]),
    );

Widget filterBar({
  required List<String> labels,
  required int selected,
  required ValueChanged<int> onSelect,
}) =>
    Wrap(spacing: 10, children: [
      for (final (i, label) in labels.indexed)
        pill(label,
            color: selected == i ? primary : Colors.white,
            textColor: selected == i ? Colors.white : ink,
            onTap: () => onSelect(i)),
    ]);
