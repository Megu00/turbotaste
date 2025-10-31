import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:turbotaste_delivery/config/constances.dart';

class BottomNavView extends StatefulWidget {
  const BottomNavView({super.key, this.ontap, required this.pageController});
  final PageController pageController;
  final Function(int)? ontap;

  @override
  State<BottomNavView> createState() => _BottomNavViewState();
}

int selectedindex = 0;

class _BottomNavViewState extends State<BottomNavView> {
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: selectedindex,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: (int index) {
          setState(() {
            selectedindex = index;
          });
          widget.pageController.jumpToPage(selectedindex);
        },
        items: [
          BottomNavigationBarItem(
            label: 'Home',
            icon: SvgPicture.asset(
              'assets/images/home.svg',
              height: 27.h,
              colorFilter: ColorFilter.mode(
                selectedindex == 0 ? redcolor : Colors.grey,
                BlendMode.srcIn,
              ),
            ),
          ),
          BottomNavigationBarItem(
            label: 'search',
            icon: SvgPicture.asset(
              'assets/images/search.svg',
              height: 27.h,
              colorFilter: ColorFilter.mode(
                selectedindex == 1 ? redcolor : Colors.grey,
                BlendMode.srcIn,
              ),
            ),
          ),
          BottomNavigationBarItem(
            label: 'cart',
            icon: SvgPicture.asset(
              'assets/images/cart.svg',
              height: 27.h,
              colorFilter: ColorFilter.mode(
                selectedindex == 2 ? redcolor : Colors.grey,
                BlendMode.srcIn,
              ),
            ),
          ),
          BottomNavigationBarItem(
            label: 'profile',
            icon: SvgPicture.asset(
              'assets/images/user.svg',
              height: 27.h,
              colorFilter: ColorFilter.mode(
                selectedindex == 3 ? redcolor : Colors.grey,
                BlendMode.srcIn,
              ),
            ),
          ),
        ]);
  }

  final List<Map<String, Widget>> botomItem = [
    {
      'Home': SvgPicture.asset(
        'assets/images/home.svg',
        height: 27.h,
        colorFilter: const ColorFilter.mode(
          Colors.red,
          BlendMode.srcIn,
        ),
      ),
    },
    {
      'Search': SvgPicture.asset(
        'assets/images/search.svg',
        height: 27.h,
        colorFilter: const ColorFilter.mode(
          Colors.red,
          BlendMode.srcIn,
        ),
      ),
    },
    {
      'Cart': SvgPicture.asset(
        'assets/images/cart.svg',
        height: 27.h,
        colorFilter: const ColorFilter.mode(
          Colors.red,
          BlendMode.srcIn,
        ),
      ),
    },
    {
      'User': SvgPicture.asset(
        'assets/images/user.svg',
        height: 27.h,
        colorFilter: const ColorFilter.mode(
          Colors.red,
          BlendMode.srcIn,
        ),
      ),
    }
  ];
}
