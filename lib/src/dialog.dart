import 'package:flutter/material.dart';

import 'tokens.dart';
import 'button.dart';
import 'question.dart';
import 'result.dart';
import 'text.dart';

Future<void> _sheet(BuildContext context, String title, List<Widget> Function(BuildContext) body) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: Colors.white,
      builder: (sheet) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 12, children: [
            Row(children: [Expanded(child: textTitle(title)), const CloseButton()]),
            ...body(sheet),
          ]),
        ),
      ),
    );

Future<void> showQuestionListSheet(
  BuildContext context, {
  required List<CellStatus> cells,
  required int current,
  required List<int> flags,
  required ValueChanged<int> onSelect,
  required VoidCallback onSubmit,
}) {
  final answered = cells.where((c) => c == CellStatus.answered).length;

  return _sheet(
    context,
    'Danh sách câu hỏi',
    (sheet) => [
      textCaption('Đã làm ($answered) · Chưa làm (${cells.length - answered}) · '
          'Đánh dấu (${flags.length})'),
      questionGrid(
        cells: cells,
        current: current,
        flags: flags,
        onTap: (i) {
          Navigator.pop(sheet);
          onSelect(i);
        },
      ),
      textCaption('Chọn số câu để chuyển đến câu đó.'),
      buttonPrimary('Nộp bài', () {
        Navigator.pop(sheet);
        onSubmit();
      }),
    ],
  );
}

/// [firstBlank] là -1 khi không còn câu trống.
Future<void> showSubmitSheet(
  BuildContext context, {
  required int answered,
  required int blank,
  required int flagged,
  required int firstBlank,
  required ValueChanged<int> onGoTo,
  required VoidCallback onConfirm,
}) =>
    _sheet(
      context,
      'Nộp bài ngay?',
      (sheet) => [
        statRow(
          first: answered,
          second: blank,
          third: flagged,
          labels: const ['Đã trả lời', 'Còn trống', 'Đánh dấu'],
        ),
        if (firstBlank >= 0) textBold('Câu ${firstBlank + 1} chưa có đáp án.'),
        textCaption('Sau khi nộp, bạn sẽ không thể sửa bài.'),
        if (firstBlank >= 0)
          buttonLink('Quay lại câu ${firstBlank + 1}', () {
            Navigator.pop(sheet);
            onGoTo(firstBlank);
          }),
        buttonPrimary('Xác nhận nộp bài', () {
          Navigator.pop(sheet);
          onConfirm();
        }),
      ],
    );

Future<void> showTimeUpDialog(BuildContext context, String message) => showDialog<void>(
      context: context,
      builder: (dialog) => Dialog(
        backgroundColor: Colors.white,
        child: Container(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, spacing: 12, children: [
            CircleAvatar(radius: 28, backgroundColor: yellowBg, child: svg('clock', 28)),
            textTitle('Đã hết giờ làm bài'),
            textCaption(message),
            buttonPrimary('Xem kết quả', () => Navigator.pop(dialog)),
          ]),
        ),
      ),
    );
