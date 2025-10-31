import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../config/constances.dart';

import '../../widgets/custom_text.dart';

class MenueWidget extends StatelessWidget {
  const MenueWidget(
      {super.key,
      required this.title,
      required this.image,
      required this.heigth});
  final String title;
  final String image;

  final double heigth;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 7.w),
      child: SizedBox(
        height: heigth,
        width: 100.w,
        child: Stack(
          children: [
            Positioned(
                bottom: 0.0,
                right: 0.0,
                left: 0.0,
                child: Container(
                  height: 60.h,
                  width: 130.w,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20.h),
                          topRight: Radius.circular(20.h),
                          bottomLeft: Radius.circular(14.h),
                          bottomRight: Radius.circular(14.h)),
                      color: const Color(0xff3AA856),
                      boxShadow: [
                        BoxShadow(blurRadius: 10, color: Colors.grey.shade400)
                      ]),
                  child: Align(
                      alignment: Alignment.bottomCenter,
                      child: CustomText(
                        text: title,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        size: 17.h,
                      )),
                )),
            Positioned(
              top: 0.h,
              right: 0.0,
              left: 0.0,
              child: SizedBox(
                height: 90.h,
                width: 90.w,
                child: CachedNetworkImage(
                  imageUrl: image,
                  progressIndicatorBuilder: (context, url, downloadProgress) =>
                      Center(
                    child: CircularProgressIndicator(
                        color: greencolor, value: downloadProgress.progress),
                  ),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
