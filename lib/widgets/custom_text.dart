import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  final String? text;
  final Color? color;
  final double? size;
  final FontWeight? fontWeight;
  final TextAlign? textalign;
  final Color? backgroundcolor;
  final String? fontFamily;
  final int? maxline;
  const CustomText({
    super.key,
    this.text,
    this.color,
    this.size,
    this.fontWeight,
    this.textalign,
    this.backgroundcolor,
    this.fontFamily,
    this.maxline,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      maxLines: maxline,
      overflow: TextOverflow.ellipsis,
      text!,
      textAlign: textalign,
      style: TextStyle(
          fontFamily: fontFamily,
          color: color,
          fontSize: size,
          fontWeight: fontWeight,
          backgroundColor: backgroundcolor),
    );
  }
}
