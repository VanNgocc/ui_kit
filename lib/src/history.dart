import 'package:flutter/material.dart';

import 'text.dart';
import 'tokens.dart';

Widget chartCard({
  required String title,
  required List<int> scores,
  required int firstAttempt,
}) =>
    box(
      Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 16, children: [
        textBold(title),
        _ScoreChart(scores: scores, firstAttempt: firstAttempt),
      ]),
    );

Widget attemptTile({
  required int score,
  required String title,
  required String subtitle,
  required VoidCallback onTap,
}) =>
    box(
      padding: 12,
      onTap: onTap,
      Row(spacing: 12, children: [
        CircleAvatar(
          backgroundColor: score >= 7 ? greenBg : yellowBg,
          child: Text('$score/10', style: boldStyle.copyWith(fontSize: 12)),
        ),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            textBold(title),
            Text(subtitle, style: captionStyle),
          ]),
        ),
        const Icon(Icons.chevron_right, color: ink),
      ]),
    );

/// Biểu đồ đường, cũ đến mới, trục điểm 0–10. Một điểm thì chỉ vẽ chấm.
class _ScoreChart extends StatelessWidget {
  const _ScoreChart({required this.scores, required this.firstAttempt});

  final List<int> scores;
  final int firstAttempt;

  @override
  Widget build(BuildContext context) => Container(
        height: 180,
        width: double.infinity,
        child: CustomPaint(painter: _ChartPainter(scores, firstAttempt)),
      );
}

class _ChartPainter extends CustomPainter {
  _ChartPainter(this.scores, this.firstAttempt);

  final List<int> scores;
  final int firstAttempt;

  @override
  void paint(Canvas canvas, Size size) {
    const left = 28.0;
    const top = 20.0;
    final bottom = size.height - 24;
    double y(int score) => bottom - (bottom - top) * score / 10;
    final grid = Paint()..color = soft;
    for (final value in [0, 5, 10]) {
      canvas.drawLine(Offset(left, y(value)), Offset(size.width, y(value)), grid);
      _text(canvas, '$value', Offset(10, y(value)));
    }

    final step = (size.width - left) / scores.length;
    final points = [
      for (var i = 0; i < scores.length; i++) Offset(left + step * (i + 0.5), y(scores[i])),
    ];
    final line = Paint()
      ..color = primary
      ..strokeWidth = 2.5;
    for (var i = 1; i < points.length; i++) {
      canvas.drawLine(points[i - 1], points[i], line);
    }
    for (var i = 0; i < points.length; i++) {
      canvas.drawCircle(points[i], 4.5, line);
      _text(canvas, '${scores[i]}', points[i].translate(0, -14));
      _text(canvas, 'Lần ${firstAttempt + i}', Offset(points[i].dx, size.height - 8));
    }
  }

  void _text(Canvas canvas, String value, Offset center) {
    final painter = TextPainter(
      text: TextSpan(text: value, style: const TextStyle(color: ink, fontSize: 11)),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(canvas, center - Offset(painter.width / 2, painter.height / 2));
    painter.dispose();
  }

  @override
  bool shouldRepaint(_ChartPainter old) => old.scores != scores;
}
