import 'package:flutter/material.dart';

import 'tokens.dart';

ButtonStyle _style(Color background, Color foreground) => FilledButton.styleFrom(
      minimumSize: const Size.fromHeight(52),
      backgroundColor: background,
      foregroundColor: foreground,
      textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    );

Widget buttonPrimary(String label, VoidCallback? onTap) => FilledButton(
      style: _style(primary, Colors.white),
      onPressed: onTap,
      child: Text(label),
    );

Widget buttonSoft(String label, VoidCallback? onTap) =>
    FilledButton(style: _style(soft, primary), onPressed: onTap, child: Text(label));

Widget buttonLink(String label, VoidCallback onTap) => TextButton(
      onPressed: onTap,
      child: Text(label, style: const TextStyle(color: primary, fontWeight: FontWeight.w700)),
    );

Widget previousNextBar({
  required VoidCallback? onPrevious,
  required VoidCallback? onNext,
  String previous = 'Câu trước',
  String next = 'Câu tiếp',
}) =>
    Row(spacing: 12, children: [
      Expanded(child: buttonSoft(previous, onPrevious)),
      Expanded(child: buttonPrimary(next, onNext)),
    ]);
