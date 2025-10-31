import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbotaste_delivery/view/check_out/ccpSamury.dart';

import 'package:turbotaste_delivery/view/check_out/review.samary.dart';

import '../../widgets/custom_text.dart';

class PaymentsMethodView extends StatelessWidget {
  const PaymentsMethodView({super.key, required this.orderAdress});
  final String orderAdress;
  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
          minimum: EdgeInsets.symmetric(horizontal: 8.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 15.h,
              ),
              Row(
                children: [
                  IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.arrow_back)),
                  Center(
                    child: CustomText(
                      text: 'Payment Methodes',
                      fontWeight: FontWeight.bold,
                      size: 22.sp,
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
              buildmethodpayment(context, size.width, 'Baridi', 'cash', () {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) {
                    return CcpSamurry(orderAdress: orderAdress);
                  },
                ));
              }),
              buildmethodpayment(context, size.width, 'Paypal', 'paypal', () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => RewviewSmmary(
                              orderAdress: orderAdress,
                            )));
              }),
              buildmethodpayment(
                  context, size.width, 'Google Pay', 'google-pay', () {}),
              buildmethodpayment(
                  context, size.width, 'Apple Pay', 'apple-pay', () {})
            ],
          )),
    );
  }

  Widget buildmethodpayment(BuildContext context, double width, String info,
      String image, Function()? foction) {
    return GestureDetector(
      onTap: foction,
      child: Container(
        margin: EdgeInsets.only(top: 25.h),
        height: 45.h,
        width: width,
        decoration: ShapeDecoration(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.h),
                side: BorderSide(color: Colors.grey.shade200))),
        child: ListTile(
          leading: Image.asset(
            'assets/images/$image.png',
            fit: BoxFit.cover,
          ),
          title: CustomText(
            text: info,
            fontWeight: FontWeight.w400,
            size: 18.sp,
          ),
          trailing: const Icon(Icons.arrow_forward_ios_rounded),
        ),
      ),
    );
  }
}
