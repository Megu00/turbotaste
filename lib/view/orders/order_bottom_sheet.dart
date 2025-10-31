import 'package:another_stepper/dto/stepper_data.dart';
import 'package:another_stepper/widgets/another_stepper.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:turbotaste_delivery/models/order_details.dart';
import 'package:turbotaste_delivery/widgets/custom_text.dart';

Future<void> orderbottomsheet(
    BuildContext context, Size size, OrderdetailsModel ordersDetail) async {
  showBottomSheet(
    context: context,
    builder: (context) {
      return Container(
        height: size.height / 1.5,
        width: size.width,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
          topLeft: Radius.circular(13.h),
          topRight: Radius.circular(13.h),
        )),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 18.w, top: 10.h),
              child: Row(
                children: [
                  IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.arrow_back)),
                  Padding(
                    padding: EdgeInsets.only(left: 20.w),
                    child: CustomText(
                      text: 'Order Status',
                      fontWeight: FontWeight.bold,
                      size: 19.sp,
                    ),
                  ),
                ],
              ),
            ),
            CustomText(
              text: 'Expected Delivery Time ${ordersDetail.orderDeliveryTime}',
              size: 18.sp,
              fontWeight: FontWeight.w400,
            ),
            SizedBox(
              height: 10.h,
            ),
            Padding(
              padding: EdgeInsets.only(left: 18.w),
              child: orderStatus(ordersDetail),
            )
          ],
        ),
      );
    },
  );
}

Widget orderStatus(OrderdetailsModel ordersDetail) {
  return AnotherStepper(
    stepperList: listStepper(
      ordersDetail.shipingAdress!['Order Palced'] == true
          ? Colors.orange
          : Colors.grey,
      ordersDetail.shipingAdress!['Preparing'] == true
          ? Colors.orange
          : Colors.grey,
      ordersDetail.shipingAdress!['Delivered'] == true
          ? Colors.orange
          : Colors.grey,
    ),
    stepperDirection: Axis.vertical,
    inverted: false,
    activeIndex: ordersDetail.shipingAdress!.entries
            .map(
              (e) => e.value,
            )
            .toList()
            .where(
              (element) => element == true,
            )
            .toList()
            .length -
        1,
    iconHeight: 35.h,
    iconWidth: 30.w,
    barThickness: 5,
    activeBarColor: Colors.orange,
  );
}

List<StepperData> listStepper(Color color1, Color color2, Color color3) {
  return [
    StepperData(
        title: StepperText(
          "Order Placed",
          textStyle: TextStyle(
              color: Colors.black,
              fontSize: 18.sp,
              fontWeight: FontWeight.w400),
        ),
        subtitle: StepperText("Your order has been placed",
            textStyle: TextStyle(
              fontSize: 15.sp,
              color: Colors.black,
            )),
        iconWidget: Icon(
          Icons.check,
          color: color1,
        )),
    StepperData(
        title: StepperText("Preparing",
            textStyle: TextStyle(
                color: Colors.black,
                fontSize: 18.sp,
                fontWeight: FontWeight.w400)),
        subtitle: StepperText("Your order Is Preparing Now",
            textStyle: TextStyle(
              fontSize: 15.sp,
              color: Colors.black,
            )),
        iconWidget: Icon(
          Icons.check,
          color: color2,
        )),
    StepperData(
        title: StepperText("Dlivred",
            textStyle: TextStyle(
                color: Colors.black,
                fontSize: 18.sp,
                fontWeight: FontWeight.w400)),
        subtitle: StepperText("Thanks For Use Our Servise",
            textStyle: TextStyle(
              fontSize: 15.sp,
              color: Colors.black,
            )),
        iconWidget: Icon(
          Icons.check,
          color: color3,
        )),
  ];
}
