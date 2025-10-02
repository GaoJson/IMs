import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:common/common.dart';

class BottomSheetView extends StatelessWidget {
  const BottomSheetView({
    Key? key,
    required this.items,
    this.itemHeight,
    this.textStyle,
    this.mainAxisAlignment,
    this.isOverlaySheet = false,
    this.onCancel,
  }) : super(key: key);
  final List<SheetItem> items;
  final double? itemHeight;
  final TextStyle? textStyle;
  final MainAxisAlignment? mainAxisAlignment;
  final bool isOverlaySheet;
  final Function()? onCancel;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: items.map(_parseItem).toList(),
              ),
            ),
            const SizedBox(height: 10),
            _itemBgView(
              label: StrRes.cancel,
              onTap: isOverlaySheet ? onCancel : () => Get.back(),
              borderRadius: BorderRadius.circular(6),
              alignment: MainAxisAlignment.center,
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _parseItem(SheetItem item) {
    BorderRadius? borderRadius;
    int length = items.length;
    bool isLast = items.indexOf(item) == items.length - 1;
    bool isFirst = items.indexOf(item) == 0;
    if (length == 1) {
      borderRadius = item.borderRadius ?? BorderRadius.circular(6);
    } else {
      borderRadius = item.borderRadius ??
          BorderRadius.only(
            topLeft: isFirst ? const Radius.circular(6) : Radius.zero,
            topRight: isFirst ? const Radius.circular(6) : Radius.zero,
            bottomLeft: isLast ? const Radius.circular(6) : Radius.zero,
            bottomRight: isLast ? const Radius.circular(6) : Radius.zero,
          );
    }
    return _itemBgView(
        label: item.label,
        textStyle: item.textStyle,
        icon: item.icon,
        alignment: item.alignment,
        line: !isLast,
        borderRadius: borderRadius,
        onTap: () {
          if (!isOverlaySheet) Get.back(result: item.result);
          item.onTap?.call();
        });
  }

  Widget _itemBgView({
    required String label,
    String? icon,
    Function()? onTap,
    BorderRadius? borderRadius,
    TextStyle? textStyle,
    MainAxisAlignment? alignment,
    bool line = false,
  }) =>
      Ink(
        decoration: BoxDecoration(
          color: Styles.c_FFFFFF,
          borderRadius: borderRadius,
        ),
        child: InkWell(
          onTap: onTap,
          child: Container(
            decoration: line
                ? BoxDecoration(
                    border: BorderDirectional(
                      bottom: BorderSide(color: Styles.c_E8EAEF, width: 0.5),
                    ),
                  )
                : null,
            height: itemHeight ?? 56,
            child: Row(
              mainAxisAlignment:
                  alignment ?? mainAxisAlignment ?? MainAxisAlignment.center,
              children: [
                if (null != icon) const SizedBox(width: 10),
                if (null != icon) _image(icon),
                if (null != icon) const SizedBox(width: 5),
                _text(label, textStyle),
              ],
            ),
          ),
        ),
      );

  _text(String label, TextStyle? style) =>
      label.toText..style = (style ?? textStyle ?? Styles.ts_0C1C33_17sp);

  _image(String icon) => icon.toImage
    ..width = 24
    ..height = 24;
}

class SheetItem {
  final String label;
  final TextStyle? textStyle;
  final String? icon;
  final Function()? onTap;
  final BorderRadius? borderRadius;
  final MainAxisAlignment? alignment;
  final dynamic result;

  SheetItem({
    required this.label,
    this.textStyle,
    this.icon,
    this.onTap,
    this.borderRadius,
    this.alignment,
    this.result,
  });
}
