import 'package:flutter/material.dart';

import 'tokens.dart';
import 'text.dart';

Widget pill(String label, {Color color = soft, Color textColor = primary, VoidCallback? onTap}) =>
    Material(
      color: color,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          child: Text(label,
              style: TextStyle(color: textColor, fontSize: 13, fontWeight: FontWeight.w700)),
        ),
      ),
    );

Widget homeBanner({
  required String label,
  required String subject,
  required String info,
  required String tag,
}) =>
    box(
      color: primary,
      border: primary,
      Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 4, children: [
            Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
            Text(subject,
                style: const TextStyle(
                    color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800)),
            Text(info, style: const TextStyle(color: Colors.white)),
            pill(tag, color: ink, textColor: Colors.white),
          ]),
        ),
        svg('computer', 130),
      ]),
    );

Widget rulesCard(String title, List<String> rules) => box(
      Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 12, children: [
        textHeading(title),
        for (final rule in rules)
          Row(spacing: 10, children: [
            const Icon(Icons.check_box, size: 18, color: primary),
            Expanded(child: Text(rule, style: const TextStyle(color: ink, fontSize: 13))),
          ]),
      ]),
    );

Widget errorCard(String title, String message) => box(
      padding: 24,
      Column(spacing: 12, children: [
        CircleAvatar(radius: 28, backgroundColor: yellowBg, child: svg('exclamation_point', 28)),
        textTitle(title),
        textCaption(message),
      ]),
    );

Widget resumeCard({
  required String time,
  required int current,
  required int answered,
  required int total,
}) =>
    box(
      Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 10, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          pill('Đang làm', color: yellowBg, textColor: ink),
          Text(time, style: titleStyle.copyWith(color: primary)),
        ]),
        textTitle('Bạn đang ở câu $current'),
        const Divider(color: line),
        Text('Đã trả lời $answered/$total câu', style: captionStyle),
        LinearProgressIndicator(value: answered / total, color: primary, backgroundColor: line),
        const Text('Thời gian vẫn chạy khi thoát ứng dụng.', style: captionStyle),
      ]),
    );
