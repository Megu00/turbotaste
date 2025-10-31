import 'package:another_stepper/dto/stepper_data.dart';
import 'package:another_stepper/widgets/another_stepper.dart';
import 'package:cached_network_image/cached_network_image.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:turbotaste_delivery/config/constances.dart';
import 'package:turbotaste_delivery/models/order_details.dart';
import 'package:turbotaste_delivery/widgets/custom_text.dart';
import 'package:turbotaste_delivery/widgets/top_screen.dart';

class TrackOrderView extends StatelessWidget {
  TrackOrderView({super.key, required this.ordersDetail});
  final OrderdetailsModel ordersDetail;
  final Map<String, bool> shiping = {
    'state1': true,
    'state2': false,
    'state3': false,
  };

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Scaffold(
        body: Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 10.h,
          ),
          const TopScreen(content: 'Track Order'),
          SizedBox(
            height: 15.h,
          ),
          Container(
              margin: EdgeInsets.symmetric(horizontal: 4.w),
              padding: EdgeInsets.all(4.h),
              height: 90.h,
              width: size.width,
              child: Row(
                children: [
                  CachedNetworkImage(
                    fit: BoxFit.fill,
                    height: 57.h,
                    width: 60.w,
                    imageUrl: ordersDetail.foodocimage,
                    progressIndicatorBuilder:
                        (context, url, downloadProgress) => Center(
                      child: CircularProgressIndicator(
                          color: greencolor, value: downloadProgress.progress),
                    ),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.error),
                  ),
                  SizedBox(
                    width: 7.w,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomText(
                        text: ordersDetail.prodocuctname,
                        size: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                      CustomText(
                        text:
                            '${ordersDetail.prodocuctcategory}  \$${ordersDetail.prodocuctprice}',
                        size: 16.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      CustomText(
                        text: 'Quantite: ${ordersDetail.orerQuantite}',
                        size: 16.sp,
                        fontWeight: FontWeight.w400,
                      )
                    ],
                  ),
                ],
              )),
          Divider(
            color: Colors.grey.shade300,
          ),
          Padding(
            padding: EdgeInsets.only(left: 20.w, top: 10.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: 'Order Detail',
                  size: 22.sp,
                  fontWeight: FontWeight.bold,
                ),
                CustomText(
                  text:
                      'Expected Delivery Time ${ordersDetail.orderDeliveryTime}',
                  size: 18.sp,
                  fontWeight: FontWeight.w400,
                ),
              ],
            ),
          ),
          SizedBox(
            height: 5.h,
          ),
          Divider(
            color: Colors.grey.shade300,
          ),
          SizedBox(
            height: 10.h,
          ),
          Padding(
            padding: EdgeInsets.only(left: 20.w),
            child: CustomText(
              text: 'Order Status',
              fontWeight: FontWeight.bold,
              size: 19.sp,
            ),
          ),
          Expanded(child: orderStatus())
        ],
      ),
    ));
  }

  Widget orderStatus() {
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
}
