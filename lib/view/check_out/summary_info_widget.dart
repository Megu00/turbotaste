import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbotaste_delivery/widgets/custom_text.dart';

class SumarryInfoWidget extends StatelessWidget {
  const SumarryInfoWidget(
      {super.key, required this.content, required this.info});
  final String content;
  final String info;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomText(
            text: info,
            fontWeight: info == 'Total' ? FontWeight.bold : FontWeight.w600,
            color: info == 'Total' ? Colors.black : Colors.grey,
            size: 17.sp,
          ),
          CustomText(
            text: content,
            fontWeight: FontWeight.bold,
            color: info == 'Total' ? Colors.black : Colors.grey,
            size: 17.sp,
          ),
        ],
      ),
    );
  }
}
