import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbotaste_delivery/widgets/custom_text.dart';

class EmptyOrders extends StatelessWidget {
  const EmptyOrders({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 35.h,
          ),
          Row(
            children: [
              IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.arrow_back,
                    size: 25.h,
                  )),
            ],
          ),
          Expanded(
              child: Center(
            child: CustomText(
              text: 'You Have No Orders',
              size: 21.sp,
              fontWeight: FontWeight.bold,
            ),
          ))
        ],
      ),
    );
  }
}
