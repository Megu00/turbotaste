import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:turbotaste_delivery/config/constances.dart';
import 'package:turbotaste_delivery/view/authentification_view/signup_view.dart';
import 'package:turbotaste_delivery/view/on_bording/on_bording1.dart';
import 'package:turbotaste_delivery/view/on_bording/on_bording2.dart';
import 'package:turbotaste_delivery/view/on_bording/on_bording3.dart';

import 'package:turbotaste_delivery/widgets/custom_botton.dart';

class OnBording extends StatefulWidget {
  const OnBording({super.key});

  @override
  State<OnBording> createState() => _OnBordingState();
}

late PageController _pageViewController;
int currentpage = 0;

class _OnBordingState extends State<OnBording> {
  @override
  void initState() {
    _pageViewController = PageController(
      initialPage: 0,
    );
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _pageViewController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          PageView(
            onPageChanged: (int page) {
              setState(() {
                currentpage = page;
              });
            },
            controller: _pageViewController,
            children: const [
              OnBording1(),
              OnBording2(),
              OnBording3(),
            ],
          ),
          Positioned(
              bottom: 40.h,
              left: 10.w,
              right: 10.w,
              child: CustomBotton(
                  function: () {
                    if (currentpage == 2) {
                      Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const SignUpView()));
                    } else {
                      _pageViewController.nextPage(
                          // ignore: prefer_const_constructors
                          duration: Duration(milliseconds: 600),
                          curve: Curves.easeInExpo);
                    }
                  },
                  botntext: currentpage == 2 ? 'Continue' : 'Next')),
          Positioned(
            bottom: 180.h,
            left: 150.w,
            child: SmoothPageIndicator(
                controller: _pageViewController, // PageController
                count: 3,
                effect: const JumpingDotEffect(
                    activeDotColor: greencolor,
                    offset: 30.0), // your preferred effect
                onDotClicked: (index) {}),
          )
        ],
      ),
    );
  }
}
