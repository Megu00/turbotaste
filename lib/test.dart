import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:turbotaste_delivery/blocs/cart/cart_bloc.dart';
import 'package:turbotaste_delivery/blocs/cart/cart_state.dart';

import 'package:turbotaste_delivery/models/food_model.dart';
import 'package:turbotaste_delivery/webview.dart';
import 'package:turbotaste_delivery/widgets/custom_text.dart';
import 'package:url_launcher/url_launcher.dart';

class Test extends StatefulWidget {
  const Test({super.key});

  @override
  State<Test> createState() => _TestState();
}

class _TestState extends State<Test> {
  final Dio dio = Dio();
  static String checkoutUrl = 'https://pay.chargily.net/test/api/v2/checkouts';
  static String customerUr = 'https://pay.chargily.net/test/api/v2/customers';
  static String productUrl = 'https://pay.chargily.net/test/api/v2/products';
  static String pricesurl = 'https://pay.chargily.net/test/api/v2/prices';
  Future addpayment(BuildContext context) async {
    final CartState state = context.read<CartBloc>().state;
    final List<FoodModel> foods = state.foods;
    final Map<String, dynamic> data = {
      "amount": 1000,
      "currency": "dzd",
      "payment_method": "edahabia",
      "success_url": "http://webhookurl.com/",
    };
    try {
      final Map<String, String> headers = {
        "Authorization": "Bearer your secrect key",
        "Content-Type": "application/json",
      };
      Response response = await dio.post(checkoutUrl,
          data: data, options: Options(headers: headers));
      print(response.data);
      Uri uriuriCheckout = Uri.parse(response.data['checkout_url'].toString());
      Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => WebView(uri: uriuriCheckout),
          ));
    } catch (e) {
      print(e);
    }
  }

  Future addproduct() async {
    final CartState state = context.read<CartBloc>().state;
    final List<FoodModel> foods = state.foods;
    foods.forEach(
      (element) async {
        final Map<String, dynamic> data = {
          "name": element.productname,
          "description": element.productdesc,
          "images": [(element.foodimage)],
        };
        try {
          final Map<String, String> headers = {
            "Authorization":
                "Bearer test_sk_HxGaRc36VOebDMcwRLPvHsYIQievjN6FC3XGC0gB",
            "Content-Type": "application/json",
          };
          Response response = await dio.post(productUrl,
              data: data, options: Options(headers: headers));
          print(response.data);
        } catch (e) {
          print(e);
        }
      },
    );
  }

  Future addprice() async {
    final CartState state = context.read<CartBloc>().state;
    final List<FoodModel> foods = state.foods;
    final Map<String, dynamic> data = {
      "amount": 10000,
      "currency": "dzd",
      "product_id": "01j87hwez1fs4tnb6pkfmge2zh"
    };
    try {
      final Map<String, String> headers = {
        "Authorization":
            "Bearer test_sk_HxGaRc36VOebDMcwRLPvHsYIQievjN6FC3XGC0gB",
        "Content-Type": "application/json",
      };
      Response response = await dio.post(pricesurl,
          data: data, options: Options(headers: headers));
      print(response.data);
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
      child: TextButton(
          onPressed: () async {
            await addpayment(context);
          },
          child: CustomText(
            text: 'Post',
            size: 20.sp,
            fontWeight: FontWeight.bold,
          )),
    ));
  }

  double total(List<FoodModel> foods) {
    double total = 0.0;
    total = foods.fold(
        00,
        (total, food) =>
            total + (total + food.foodAuantite * food.productprice));
    return total;
  }

  Future<void> _launchUrl(Uri uri) async {
    if (!await launchUrl(uri)) {
      throw Exception('Could not launch $uri');
    }
  }
}
