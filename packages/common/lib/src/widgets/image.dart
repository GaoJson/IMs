import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

/// 从`packages/assets`资源库获取图片资源
class AImage extends StatelessWidget {
  const AImage(
    this.name, {
    super.key,
    this.height,
    this.width,
    this.fit,
    this.color,
    this.alignment,
    this.placeholder,
    this.builder,
  });

  final String name;
  final double? height;
  final double? width;
  final BoxFit? fit;
  final Color? color;
  final Alignment? alignment;
  final Widget? placeholder;
  final ImageFrameBuilder? builder;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      name,
      key: key,
      height: height,
      width: width,
      color: color,
      fit: fit,
      alignment: alignment ?? Alignment.center,
      frameBuilder: builder,
      errorBuilder: (context, error, stackTrace) {
        return placeholder ?? SizedBox(height: height, width: width);
      },
      package: 'common',
    );
  }
}
