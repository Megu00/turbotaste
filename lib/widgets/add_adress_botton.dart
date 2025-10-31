import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:turbotaste_delivery/widgets/custom_text.dart';

class AddAdressBotton extends StatelessWidget {
  const AddAdressBotton({super.key, required this.onTap});
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: DottedBorder(
          borderType: BorderType.RRect,
          radius: const Radius.circular(12),
          strokeCap: StrokeCap.square,
          child: Container(
            height: 38.h,
            width: double.infinity,
            color: Colors.grey.shade200,
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.add),
                  SizedBox(
                    width: 8.w,
                  ),
                  CustomText(
                    text: 'Choose Adress',
                    fontWeight: FontWeight.w400,
                    size: 18.sp,
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
