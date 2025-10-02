import 'dart:async';

import 'package:flutter/material.dart';
import 'package:common/common.dart';

class BottomBar extends StatefulWidget {
  const BottomBar({
    Key? key,
    this.index = 0,
    this.color,
    required this.items,
  }) : super(key: key);
  final int index;
  final List<BottomBarItem> items;
  final Color? color;
  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  // 防误触相关变量
  final Map<int, int> _lastTapTime = {};
  final Duration _minTapInterval = const Duration(milliseconds: 150);
  int? _lastTappedIndex;

  // 防误触点击处理
  void _handleItemTap(int index, BottomBarItem item) {
    final now = DateTime.now().millisecondsSinceEpoch;
    final lastTap = _lastTapTime[index];

    // 只对连续点击同一个按钮进行防误触处理
    if (_lastTappedIndex == index &&
        lastTap != null &&
        (now - lastTap) < _minTapInterval.inMilliseconds) {
      return;
    }

    _lastTapTime[index] = now;
    _lastTappedIndex = index;

    // 定期清理过期的时间戳记录
    if (_lastTapTime.length > 10) {
      final currentTime = DateTime.now().millisecondsSinceEpoch;
      _lastTapTime.removeWhere((key, time) =>
          (currentTime - time) > (_minTapInterval.inMilliseconds * 10));
    }

    item.onClick?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: widget.color ?? Styles.c_FFFFFF,
        border: BorderDirectional(
          top: BorderSide(
            color: Styles.c_E8EAEF,
            width: 1,
          ),
        ),
      ),
      child: SafeUI(
        top: false,
        child: SizedBox(
          height: 56,
          child: Row(
            children: List.generate(
                widget.items.length,
                (index) => _buildItemView(
                      i: index,
                      item: widget.items.elementAt(index),
                    )).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildItemView({required int i, required BottomBarItem item}) {
    // final selected = i == index;
    var style = const TextStyle(
      color: Color(0xFF333333),
      fontSize: 12,
      fontWeight: FontWeight.w400,
    );

    final text = Text(item.label, style: style);

    return Expanded(
      child: GestureDetector(
        onTap: () => _handleItemTap(i, item),
        onDoubleTap: () => item.onDoubleClick?.call(i),
        behavior: HitTestBehavior.opaque,
        child: Container(
          color: widget.color ?? Styles.c_FFFFFF,
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  (i == widget.index
                      ? item.selectedImgRes.toImage
                      : item.unselectedImgRes.toImage)
                    ..width = item.imgWidth
                    ..height = item.imgHeight,
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Transform.translate(
                      offset: const Offset(2, -2),
                      child: UnreadCountView(count: item.count ?? 0),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              text,
              // item.label.toText
              //   ..style = i == index
              //       ? (item.selectedStyle ?? Styles.ts_0089FF_10sp_semibold)
              //       : (item.unselectedStyle ?? Styles.ts_8E9AB0_10sp_semibold),
            ],
          ),
        ),
      ),
      /*child: InkWell(
          onTap: () {
            if (item.onClick != null) item.onClick!(i);
          },
          onDoubleTap: () => item.onDoubleClick?.call(i),
          // behavior: HitTestBehavior.translucent,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  (i == index
                      ? item.selectedImgRes.toImage
                      : item.unselectedImgRes.toImage)
                    ..width = item.imgWidth
                    ..height = item.imgHeight,
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Transform.translate(
                      offset: const Offset(2, -2),
                      child: UnreadCountView(count: item.count ?? 0),
                    ),
                  ),
                ],
              ),
              4.verticalSpace,
              item.label.toText
                ..style = i == index
                    ? (item.selectedStyle ?? Styles.ts_0089FF_10sp_semibold)
                    : (item.unselectedStyle ?? Styles.ts_8E9AB0_10sp_semibold),
            ],
          ),
        ),*/
    );
  }
}

class BottomBarItem {
  final String selectedImgRes;
  final String unselectedImgRes;
  final String label;
  final TextStyle? selectedStyle;
  final TextStyle? unselectedStyle;
  final double imgWidth;
  final double imgHeight;
  final Function(int index)? onClick;
  final Function(int index)? onDoubleClick;
  final Stream<int>? steam;
  final int? count;

  BottomBarItem(
      {required this.selectedImgRes,
      required this.unselectedImgRes,
      required this.label,
      this.selectedStyle,
      this.unselectedStyle,
      required this.imgWidth,
      required this.imgHeight,
      this.onClick,
      this.onDoubleClick,
      this.steam,
      this.count});
}
