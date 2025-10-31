import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../config/constances.dart';

class TitleWidget extends StatelessWidget {
  const TitleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
        text: TextSpan(children: [
      TextSpan(
          text: 'Tu',
          style: TextStyle(
              fontWeight: FontWeight.bold, color: redcolor, fontSize: 25.sp)),
      TextSpan(
          text: 'rbo',
          style: TextStyle(
              fontWeight: FontWeight.bold, color: amberApp, fontSize: 25.sp)),
      TextSpan(
          text: ' Tast',
          style: TextStyle(
              fontWeight: FontWeight.bold, color: redcolor, fontSize: 25.sp)),
      TextSpan(
          text: 'e',
          style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black,
              fontSize: 25.sp))
    ]));
  }
}
