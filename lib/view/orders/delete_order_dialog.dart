import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:turbotaste_delivery/blocs/orders/orders_bloc.dart';
import 'package:turbotaste_delivery/config/constances.dart';
import 'package:turbotaste_delivery/models/order_details.dart';
import 'package:turbotaste_delivery/widgets/custom_text.dart';

Future<void> deleteorderdialog(BuildContext context,
    OrderdetailsModel orderdetailsModel, OrdersBloc orderbloc) async {
  final Size size = MediaQuery.of(context).size;
  await showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        content: SizedBox(
          height: size.height / 3,
          width: size.width / 1.6,
          child: Column(
            children: [
              SizedBox(
                height: 40.h,
              ),
              CustomText(
                maxline: 2,
                text: 'Are You Sure You Want Delete This Order',
                size: 15.sp,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(
                height: 40.h,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                      onPressed: () {
                        orderbloc.add(DeleteOrderEvent(
                            orderdetailsModel: orderdetailsModel));
                        Navigator.pop(context);
                      },
                      child: Container(
                        padding: EdgeInsets.all(8.h),
                        decoration: BoxDecoration(
                            color: redcolor,
                            borderRadius: BorderRadius.circular(15.h),
                            border: Border.all(color: Colors.white)),
                        child: Center(
                          child: CustomText(
                            text: 'Delete',
                            maxline: 2,
                            fontWeight: FontWeight.w600,
                            size: 17.sp,
                            color: Colors.white,
                          ),
                        ),
                      )),
                  SizedBox(
                    width: 15.w,
                  ),
                  TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        padding: EdgeInsets.all(8.h),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15.h),
                            border: Border.all(color: redcolor)),
                        child: Center(
                          child: CustomText(
                            text: 'Cancel',
                            maxline: 2,
                            fontWeight: FontWeight.w600,
                            size: 17.sp,
                            color: Colors.black,
                          ),
                        ),
                      )),
                ],
              )
            ],
          ),
        ),
      );
    },
  );
}
