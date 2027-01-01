import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// Nội bộ ui_kit: app không import file này.
const background = Color(0xFFF6F6FD);
const primary = Color(0xFF5143CE);
const soft = Color(0xFFEEEBFD);
const line = Color(0xFFE4E3F3);
const ink = Color(0xFF25235A);
const muted = Color(0xFF6E6C91);
const green = Color(0xFF0B7A5C);
const greenBg = Color(0xFFDFF7EF);
const red = Color(0xFFC0354A);
const redBg = Color(0xFFFFE8EC);
const yellow = Color(0xFFF5B942);
const yellowBg = Color(0xFFFFF0CC);

const titleStyle = TextStyle(color: ink, fontSize: 21, fontWeight: FontWeight.w800, height: 1.35);
const boldStyle = TextStyle(color: ink, fontWeight: FontWeight.w700);
const captionStyle = TextStyle(color: muted, fontSize: 12);

Widget svg(String name, double size) =>
    SvgPicture.asset('assets/$name.svg', package: 'ui_kit', width: size, height: size);

/// Khung trắng bo góc dùng chung cho mọi card.
Widget box(Widget child,
        {Color color = Colors.white,
        Color border = line,
        VoidCallback? onTap,
        double padding = 16}) =>
    Material(
      color: color,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: border),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(width: double.infinity, padding: EdgeInsets.all(padding), child: child),
      ),
    );
