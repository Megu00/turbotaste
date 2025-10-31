import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbotaste_delivery/config/helper_providers/chose_adress.dart';

import 'package:turbotaste_delivery/view/check_out/chose_adress.dart';
import 'package:turbotaste_delivery/view/check_out/payments_method.dart';

import 'package:turbotaste_delivery/widgets/custom_botton.dart';
import 'package:turbotaste_delivery/widgets/my_snackB.dart';

class CheckOut extends StatefulWidget {
  const CheckOut({super.key});

  @override
  State<CheckOut> createState() => _CheckOutState();
}

class _CheckOutState extends State<CheckOut> {
  final PageController _pagecontroller = PageController(
    initialPage: 0,
  );
  @override
  void dispose() {
    _pagecontroller.dispose();
    super.dispose();
  }

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
      children: [
        PageView(
          controller: _pagecontroller,
          onPageChanged: (int index) {
            setState(() {
              currentIndex = index;
            });
          },
          // ignore: prefer_const_literals_to_create_immutables
          children: [
            const ChoseAdress(),
            const PaymentsMethodView(
              orderAdress: '',
            ),
          ],
        ),
        Positioned(
            left: 10.w,
            right: 10.w,
            bottom: 20.h,
            child: Consumer(
              builder: (context, ref, child) {
                return Consumer(
                  builder: (context, ref, child) {
                    return CustomBotton(
                      botntext: 'Next',
                      function: () {
                        if (ref.watch(chooseAdressProvider.notifier).state !=
                            '') {
                          if (currentIndex < 1) {
                            _pagecontroller.nextPage(
                                duration: const Duration(milliseconds: 600),
                                curve: Curves.bounceIn);
                          }
                        } else {
                          MySnackBar()
                              .showsnakbar('Please Add Adress', context);
                        }
                      },
                    );
                  },
                );
              },
            ))
      ],
    ));
  }
}
