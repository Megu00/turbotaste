import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbotaste_delivery/widgets/custom_text.dart';
import 'package:turbotaste_delivery/widgets/top_screen.dart';

class ContactUs extends StatelessWidget {
  const ContactUs({super.key});
  static const List<List<String>> info = [
    ['assets/images/support.png', 'Support'],
    ['assets/images/support.png', 'Support'],
    ['assets/images/support.png', 'Support'],
    ['assets/images/support.png', 'Support']
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          minimum: EdgeInsets.all(4.h),
          child: ListView(
            children: [
              const TopScreen(content: 'Support'),
              SizedBox(
                height: 10.h,
              ),
              _buildsupportInfo(
                  'Spport', 'assets/images/support.png', '0799491736'),
              _buildsupportInfo(
                  'Spport', 'assets/images/whatsApp.png', '0799491736'),
              _buildsupportInfo(
                  'Spport', 'assets/images/facebook.png', '0799491736'),
              _buildsupportInfo(
                  'Spport', 'assets/images/website.png', 'www.turbo_tast.com'),
              _buildsupportInfo(
                  'Spport', 'assets/images/instagram.png', 'www.turbo_tast.com')
            ],
          )),
    );
  }

  Widget _buildsupportInfo(
    String title,
    String image,
    String content,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 15.h),
      child: ExpansionTile(
        title: CustomText(
          text: title,
          fontWeight: FontWeight.bold,
          size: 20.sp,
        ),
        leading: Image.asset(
          image,
          height: 30.h,
          width: 30.w,
        ),
        children: [
          Row(
            children: [
              SizedBox(
                width: 10.w,
              ),
              CircleAvatar(
                radius: 10.h,
              ),
              SizedBox(
                width: 4.w,
              ),
              CustomText(
                text: content,
                fontWeight: FontWeight.bold,
                size: 20.sp,
              )
            ],
          )
        ],
      ),
    );
  }
}
