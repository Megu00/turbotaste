import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:turbotaste_delivery/blocs/authentification/auth_Bloc.dart';
import 'package:turbotaste_delivery/blocs/authentification/auth_event.dart';
import 'package:turbotaste_delivery/widgets/custom_text.dart';

Future<void> showbottomSheet(BuildContext context, Size size) async {
  showBottomSheet(
    context: context,
    builder: (context) {
      return Container(
        height: size.height / 3.2,
        width: size.width,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
          topLeft: Radius.circular(13.h),
          topRight: Radius.circular(13.h),
        )),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 30.h,
            ),
            CustomText(
              text: 'Are Sure You Want To LogOut',
              size: 20.sp,
              fontWeight: FontWeight.w400,
            ),
            SizedBox(
              height: 40.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    width: 100.w,
                    height: 45.h,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15.h),
                        border: Border.all(color: Colors.black)),
                    child: Center(
                      child: CustomText(
                        text: 'Cancel',
                        size: 19.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    context.read<AuthBloc>().add(AuthUserSignOut());
                  },
                  child: Container(
                    width: 100.w,
                    height: 45.h,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15.h),
                        border: Border.all(color: Colors.black)),
                    child: Center(
                      child: CustomText(
                        text: 'Log Out',
                        size: 19.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      );
    },
  );
}
