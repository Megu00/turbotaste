// ignore_for_file: public_member_api_dococs, sort_constructors_first

import 'package:cloud_firestore/cloud_firestore.dart';

class OrderdetailsModel {
  late String prodocuctname;
  late String foodocimage;

  late String prodocuctcategory;
  late num prodocuctprice;
  late num prodocuctrating;
  late String foodocIdoc;

  late String userId;
  late int orerQuantite;
  Timestamp? orderTimeAdded;
  Map<String, dynamic>? shipingAdress;
  String? orderDeliveryTime;
  String? orderAdress;
  String? orderId;
  String? orderDocId;
  OrderdetailsModel(
      {this.orderDocId,
      this.shipingAdress = const {
        'Order Palced': true,
        'Preparing': false,
        'Delivered': false
      },
      this.orderTimeAdded,
      required this.prodocuctname,
      required this.foodocimage,
      required this.orerQuantite,
      required this.prodocuctcategory,
      required this.prodocuctprice,
      required this.prodocuctrating,
      required this.foodocIdoc,
      required this.userId,
      this.orderDeliveryTime,
      this.orderAdress,
      this.orderId});

  OrderdetailsModel copyWith({
    String? prodocuctname,
    String? foodocimage,
    String? prodocuctdocesc,
    String? prodocuctcategory,
    num? prodocuctprice,
    num? prodocuctrating,
    String? foodocIdoc,
    String? foodocSize,
    String? userId,
    int? orerQuantite,
    Map<String, bool>? shipingAdress,
    Timestamp? orderTimeAdded,
  }) {
    return OrderdetailsModel(
        prodocuctname: prodocuctname ?? this.prodocuctname,
        foodocimage: foodocimage ?? this.foodocimage,
        prodocuctcategory: prodocuctcategory ?? this.prodocuctcategory,
        prodocuctprice: prodocuctprice ?? this.prodocuctprice,
        prodocuctrating: prodocuctrating ?? this.prodocuctrating,
        foodocIdoc: foodocIdoc ?? this.foodocIdoc,
        userId: userId ?? this.userId,
        orerQuantite: orerQuantite ?? this.orerQuantite,
        shipingAdress: shipingAdress ?? this.shipingAdress,
        orderTimeAdded: orderTimeAdded ?? this.orderTimeAdded);
  }

  String _deliveryTime() {
    DateTime deliveryTime = DateTime.now().add(const Duration(hours: 1));
    return '${deliveryTime.hour}:${deliveryTime.minute}';
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'prodocuctname': prodocuctname,
      'foodocimage': foodocimage,
      'prodocuctcategory': prodocuctcategory,
      'prodocuctprice': prodocuctprice,
      'prodocuctrating': prodocuctrating,
      'foodocIdoc': foodocIdoc,
      'userId': userId,
      'orderTimeAdedd': DateTime.now(),
      'orderDeliveryTime': _deliveryTime(),
      'order Quantite': orerQuantite,
      'shiping adress': shipingAdress,
      'order adress': orderAdress,
      'orderId': orderId
    };
  }

  factory OrderdetailsModel.fromSnap(DocumentSnapshot doc) {
    return OrderdetailsModel(
        orderTimeAdded: doc['orderTimeAdedd'],
        userId: doc['userId'],
        prodocuctname: doc['prodocuctname'],
        foodocimage: doc['foodocimage'],
        prodocuctcategory: doc['prodocuctcategory'],
        prodocuctprice: doc['prodocuctprice'],
        prodocuctrating: doc['prodocuctrating'],
        foodocIdoc: doc['foodocIdoc'],
        shipingAdress: doc['shiping adress'],
        orerQuantite: doc['order Quantite'],
        orderDeliveryTime: doc['orderDeliveryTime'],
        orderAdress: doc['order adress'],
        orderId: doc['orderId'],
        orderDocId: doc.id);
  }
}
