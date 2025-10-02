import 'package:flutter/material.dart';
import 'package:tencent_cloud_chat_demo/src/widgets/images.dart';

class Avatar extends StatelessWidget {
  const Avatar({super.key, this.imgUrl, this.text, this.size = 32});
  final String? imgUrl;
  final String? text;
  final double size;
  @override
  Widget build(BuildContext context) {
    Widget child = Text(
      text?.characters.firstOrNull ?? '',
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
      textAlign: TextAlign.center,
    );

    if (imgUrl != null) {
      child = loadImage(
        imgUrl!,
        width: size,
        height: size,
        fit: BoxFit.cover,
        placeholder: child,
      );
    }

    return Container(
      width: size,
      height: size,
      decoration:
          const ShapeDecoration(shape: CircleBorder(), color: Colors.blue),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }
}
