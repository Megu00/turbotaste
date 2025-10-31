
import 'package:flutter/material.dart';

import '../config/constances.dart';

Future loadingWidget(BuildContext context, Size size) {
  return showDialog(
      context: context,
      builder: (context) {
        return SizedBox(
          height: size.height / 3,
          width: size.width,
          child: const AlertDialog(
              title: Text('Adres'),
              content: Center(
                child: CircularProgressIndicator(
                  color: redcolor,
                ),
              )),
        );
      });
}
