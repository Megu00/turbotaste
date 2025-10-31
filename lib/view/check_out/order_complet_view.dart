import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbotaste_delivery/view/dash_board/main_view.dart';
import 'package:turbotaste_delivery/widgets/custom_text.dart';

class OrderCompleteView extends StatefulWidget {
  const OrderCompleteView({super.key});

  @override
  State<OrderCompleteView> createState() => _OrderCompleteViewState();
}

class _OrderCompleteViewState extends State<OrderCompleteView> {
  @override
  void initState() {
    super.initState();
    Future.delayed(
        const Duration(seconds: 4),
        () => Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => MainView())));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/order done.png',
          ),
          SizedBox(
            height: 9.h,
          ),
          CustomText(
            text: 'Your Orders Has Been Added',
            size: 21.sp,
            fontWeight: FontWeight.bold,
          )
        ],
      ),
    ));
  }
}
