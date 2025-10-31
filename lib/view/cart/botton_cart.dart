import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';

import '../../models/food_model.dart';

class BottonCart extends StatelessWidget {
  const BottonCart(
      {super.key, required this.box, this.onTap, required this.iconData});
  final Box<FoodModel> box;
  final Function()? onTap;
  final IconData iconData;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28.h,
        height: 28.w,
        decoration: ShapeDecoration(
          color: const Color(0xFF4DB066),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40),
          ),
        ),
        child: Center(
          child: Icon(
            iconData,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
