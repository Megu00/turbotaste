import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import 'package:turbotaste_delivery/widgets/custom_text.dart';

class Settingwidget extends StatelessWidget {
  const Settingwidget(
      {super.key, required this.content, required this.imageAsset, this.onTap});
  final String content;
  final String imageAsset;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
        decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.grey.shade300))),
        height: 50.h,
        width: size.width,
        child: ListTile(
          leading: SvgPicture.asset(
            imageAsset,
            height: 26.h,
            width: 26.w,
          ),
          title: CustomText(
            text: content,
            fontWeight: FontWeight.bold,
            size: 20.sp,
          ),
          trailing: const Icon(Icons.arrow_forward_ios_sharp),
        ),
      ),
    );
  }
}
