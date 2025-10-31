// ignore: file_names

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class MySnackBar {
  showsnakbar(String content, BuildContext context) async {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: CustomText(
      text: content,
      fontWeight: FontWeight.bold,
      size: 15.sp,
    )));
  }
}
