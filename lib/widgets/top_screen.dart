import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:turbotaste_delivery/widgets/custom_text.dart';

class TopScreen extends StatelessWidget {
  const TopScreen({super.key, required this.content});
  final String content;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
      child: Row(
        children: [
          SizedBox(
            width: 10.w,
          ),
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: SvgPicture.asset(
              'assets/images/arow_back.svg',
              height: 28.h,
              width: 28.w,
            ),
          ),
          SizedBox(
            width: 40.w,
          ),
          Center(
            child: CustomText(
              text: content,
              fontWeight: FontWeight.bold,
              size: 22.sp,
            ),
          )
        ],
      ),
    );
  }
}
