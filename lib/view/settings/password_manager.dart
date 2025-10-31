import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbotaste_delivery/widgets/custom_text.dart';
import 'package:turbotaste_delivery/widgets/customtextField.dart';
import 'package:turbotaste_delivery/widgets/top_screen.dart';

class PasswordManager extends StatelessWidget {
  PasswordManager({super.key});
  final TextEditingController currentPass = TextEditingController();
  final TextEditingController newPass = TextEditingController();
  final TextEditingController confirmNewPass = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
            minimum: EdgeInsets.all(4.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const TopScreen(content: 'Password Manger'),
                Padding(
                  padding: EdgeInsets.only(left: 10.w, top: 20.h, bottom: 5.h),
                  child: CustomText(
                    text: 'Current Password',
                    size: 20.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                CustomTextFormField(
                    textEditingController: currentPass,
                    hinttext: 'Current Password'),
                Padding(
                  padding: EdgeInsets.only(left: 10.w, top: 20.h, bottom: 5.h),
                  child: CustomText(
                    text: 'New Password',
                    size: 20.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                CustomTextFormField(
                    textEditingController: newPass, hinttext: 'New Password'),
                Padding(
                  padding: EdgeInsets.only(left: 10.w, top: 20.h, bottom: 5.h),
                  child: CustomText(
                    text: 'Confirm New Password',
                    size: 20.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                CustomTextFormField(
                    textEditingController: confirmNewPass,
                    hinttext: 'Confirm New Password')
              ],
            )));
  }
}
