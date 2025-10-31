import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbotaste_delivery/view/settings/password_manager.dart';

import 'package:turbotaste_delivery/view/settings/setiing_widget.dart';

import 'package:turbotaste_delivery/widgets/top_screen.dart';

class SettingView extends StatelessWidget {
  const SettingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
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
          SafeArea(
            child: Column(
              children: [
                const TopScreen(content: 'Settings'),
                const Settingwidget(
                    content: 'Notification Settings',
                    imageAsset: 'assets/images/noti.svg'),
                Settingwidget(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(
                      builder: (context) {
                        return PasswordManager();
                      },
                    ));
                  },
                  content: 'Password Manager',
                  imageAsset: 'assets/images/password.svg',
                ),
                const Settingwidget(
                    content: 'Delete Account',
                    imageAsset: 'assets/images/delete_account.svg')
              ],
            ),
          )
        ],
      ),
    );
  }
}
