import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_paypal_checkout/flutter_paypal_checkout.dart';

import 'package:turbotaste_delivery/config/constances.dart';

import 'package:turbotaste_delivery/main.dart';
import 'package:turbotaste_delivery/models/food_model.dart';
import 'package:turbotaste_delivery/models/order_details.dart';

import 'package:turbotaste_delivery/models/order_model.dart';

class PaymentsServises {
  Future chechoutpaypalpayment(
    BuildContext context,
    String userDocId,
    OrderModel order,
    List<FoodModel> foods,
  ) async {
    List<Map<String, dynamic>> foodOrders = [];
    foods
        .map((e) => foodOrders.add({
              "name": e.productname,
              "quantity": e.foodAuantite,
              "price": e.productprice,
              "currency": "USD"
            }))
        .toList();
    bool operation = false;
    Navigator.of(context).push(MaterialPageRoute(
        builder: (BuildContext context) => PaypalCheckout(
              sandboxMode: true,
              clientId: paypalclientId,
              secretKey: paypalSecretID,
              returnURL: "https://success.snippetcoder.com",
              cancelURL: "https://cancel.snippetcoder.com",
              transactions: [
                {
                  "amount": {
                    "total": order.totalprice,
                    "currency": "USD",
                    "details": {
                      "subtotal": order.subtotal,
                      "shipping": order.deliveryprice + order.tax,
                      "shipping_discount": 00
                    }
                  },
                  "description": "The payment transaction description.",
                  "item_list": {"items": foodOrders}
                }
              ],
              note: "Contact us for any questions on your order.",
              onSuccess: (Map param) async {},
              onError: (error) {
                print("onError: $error");
              },
              onCancel: () {},
            )));

    if (operation == true) {
      try {
        print('$operation+ffffffffffffffffff');
      } catch (e) {
        print(e);
      }
    }
  }

  Future<void> setpaymetStore(List<FoodModel> foods, userId, OrderModel order,
      String orderAdress, String orderId) async {
    // this id is share between order and order details
    DocumentReference documentReference =
        firebaseFirestore.collection('orders').doc(orderId);
    await documentReference.set(order.toMap());
    for (final food in foods) {
      OrderdetailsModel orderdetailsModel = OrderdetailsModel(
          orerQuantite: food.foodAuantite,
          userId: userId,
          prodocuctname: food.productname,
          foodocimage: food.foodimage,
          prodocuctcategory: food.productcategory,
          prodocuctprice: food.productprice,
          prodocuctrating: food.productrating,
          foodocIdoc: food.foodId,
          orderAdress: orderAdress,
          orderId: orderId);
      documentReference
          .collection('order details')
          .doc()
          .set(orderdetailsModel.toMap());
    }
  }
}
