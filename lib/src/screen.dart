import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'tokens.dart';

/// Khung màn hình. Khoảng cách giữa các khối được chèn tự động.
Widget screen({
  required List<Widget> children,
  PreferredSizeWidget? appBar,
  List<Widget> bottom = const [],
}) =>
    Scaffold(
      backgroundColor: background,
      appBar: appBar,
      body: SafeArea(
        child: Column(children: [
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: children.length,
              separatorBuilder: (_, __) => const Divider(height: 12, color: Colors.transparent),
              itemBuilder: (_, i) => children[i],
            ),
          ),
          if (bottom.isNotEmpty)
            Container(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
              child: Column(mainAxisSize: MainAxisSize.min, spacing: 10, children: bottom),
            ),
        ]),
      ),
    );

Widget loading() => const ColoredBox(
      color: background,
      child: Center(child: CircularProgressIndicator(color: primary)),
    );

PreferredSizeWidget appBar({
  String title = '',
  VoidCallback? onBack,
  Widget? center,
  Widget? action,
}) {
  final isHome = onBack == null;

  return AppBar(
    backgroundColor: background,
    surfaceTintColor: Colors.transparent,
    scrolledUnderElevation: 0,
    systemOverlayStyle: SystemUiOverlayStyle.dark.copyWith(statusBarColor: background),
    automaticallyImplyLeading: false,
    leading: isHome ? null : BackButton(color: ink, onPressed: onBack),
    centerTitle: !isHome,
    title: center ??
        Text(title, style: titleStyle.copyWith(fontSize: isHome ? 26 : 17)),
    actions: [if (action != null) action],
  );
}

/// Đồng hồ trên app bar, chuyển đỏ khi gấp.
Widget timer(String time, {bool urgent = false}) => Chip(
      backgroundColor: urgent ? redBg : soft,
      side: BorderSide.none,
      avatar: svg('clock', 18),
      label: Text(time,
          style: TextStyle(color: urgent ? red : primary, fontWeight: FontWeight.w700)),
    );
