import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../config/constances.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField(
      {super.key,
      required this.textEditingController,
      required this.hinttext,
      this.toppadding,
      this.buttompadding,
      this.validator,
      this.onChanged,
      this.prefixIcon,
      this.textInputType,
      this.obsecure});
  final TextEditingController textEditingController;
  final String hinttext;
  final double? buttompadding;
  final double? toppadding;
  final String? Function(String?)? validator;
  final Widget? prefixIcon;
  final Function(String)? onChanged;
  final TextInputType? textInputType;
  final bool? obsecure;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
          left: 8.w,
          right: 8.w,
          top: toppadding ?? 00,
          bottom: buttompadding ?? 00),
      child: SizedBox(
        height: 53.h,
        width: double.infinity,
        child: TextFormField(
          obscureText: obsecure ?? false,
          keyboardType: textInputType,
          onChanged: onChanged,
          validator: validator,
          controller: textEditingController,
          decoration: InputDecoration(
              prefixIcon: prefixIcon,
              hintText: hinttext,
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: amberApp),
                borderRadius: BorderRadius.circular(
                  25.h,
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: amberApp),
                borderRadius: BorderRadius.circular(
                  25.h,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: amberApp),
                borderRadius: BorderRadius.circular(
                  25.h,
                ),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  25.h,
                ),
                borderSide: const BorderSide(color: amberApp),
              )),
        ),
      ),
    );
  }
}
