import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:turbotaste_delivery/blocs/adduserimage/adduser_image_cubit.dart';
import 'package:turbotaste_delivery/blocs/user/user_bloc.dart';

import 'package:turbotaste_delivery/view/orders/userOrders_view.dart';

import 'package:turbotaste_delivery/view/profile/profile_widget.dart';
import 'package:turbotaste_delivery/view/profile/user_info_view.dart';
import 'package:turbotaste_delivery/view/settings/contact_us.dart';
import 'package:turbotaste_delivery/view/settings/manage_adress.dart';
import 'package:turbotaste_delivery/view/settings/setting_view.dart';
import 'package:turbotaste_delivery/widgets/custom_text.dart';
import 'package:turbotaste_delivery/widgets/modal_sheet.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final LoaddedUserInfoState state =
        context.read<UserBloc>().state as LoaddedUserInfoState;
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
              top: -30.h,
              left: -13.w,
              child: Image.asset(
                'assets/images/shape9.png',
                height: 130.h,
                width: 100.w,
              )),
          Positioned(
              bottom: 200.h,
              right: 30.w,
              child: Image.asset(
                'assets/images/shape10.png',
                fit: BoxFit.contain,
              )),
          Positioned(
              bottom: 130.h,
              left: 30.w,
              child: Image.asset(
                'assets/images/shape17.png',
                fit: BoxFit.contain,
              )),
          Positioned(
            top: 20.h,
            left: 15.w,
            child: CustomText(
              text: 'Profile',
              size: 30.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 35.h),
            child: BlocBuilder<AdduserImageCubit, AdduserImageState>(
              builder: (context, imagestate) {
                if (imagestate is LoadingAddUserImage) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                return ListView(
                  children: [
                    ProfileWidget(
                      imagePath: state.userModel.userimage,
                      userModel: state.userModel,
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Center(
                      child: CustomText(
                        text: state.userModel.username,
                        fontWeight: FontWeight.bold,
                        size: 20.sp,
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    profileInfo(context, size.width, 'Your Profile',
                        'assets/images/user.svg', const UserInfoView()),
                    profileInfo(context, size.width, 'Manage Adress',
                        'assets/images/position.svg', const ManageAdressView()),
                    profileInfo(context, size.width, 'Orders',
                        'assets/images/orders.svg', UserOrdersView()),
                    profileInfo(context, size.width, 'Settings',
                        'assets/images/settings.svg', const SettingView()),
                    profileInfo(context, size.width, 'Contact Us',
                        'assets/images/help_center.svg', const ContactUs()),
                    logout(context, size)
                  ],
                );
              },
            ),
          )
        ],
      ),
    );
  }

  Widget profileInfo(BuildContext context, double width, String content,
      String imageAsset, Widget screen) {
    return GestureDetector(
      onTap: () => Navigator.push(
          context, MaterialPageRoute(builder: (context) => screen)),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
        decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.grey.shade300))),
        height: 50.h,
        width: width,
        child: ListTile(
          leading: SvgPicture.asset(
            imageAsset,
            height: 30.h,
            width: 30.w,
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

  Widget logout(BuildContext context, Size size) {
    return GestureDetector(
      onTap: () {
        showbottomSheet(context, size);
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
        decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.grey.shade300))),
        height: 50.h,
        width: size.width,
        child: ListTile(
          leading: SvgPicture.asset(
            'assets/images/logout.svg',
            height: 30.h,
            width: 30.w,
          ),
          title: CustomText(
            text: 'Log Out',
            fontWeight: FontWeight.bold,
            size: 20.sp,
          ),
          trailing: const Icon(Icons.arrow_forward_ios_sharp),
        ),
      ),
    );
  }
}
