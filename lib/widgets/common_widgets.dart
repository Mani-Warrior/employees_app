import 'package:flutter/material.dart';

import '../utils/colors.dart';

class MyText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color color;
  final double? height;
  final FontWeight? fontWeight;
  const MyText({
    required this.text,
    this.fontSize,
    this.color = MyColors.white,
    this.fontWeight,
    this.height,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textScaler: TextScaler.noScaling,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontWeight: fontWeight,
        fontSize: fontSize,
        color: color,
        height: height,
      ),
    );
  }
}