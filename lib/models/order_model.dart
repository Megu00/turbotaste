import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {
  late String username;
  late String userAdress;
  late String userPhone;
  late double totalprice;

  late String userEmail;
  late String userId;
  late List<dynamic> foods;
  late double subtotal;
  late double deliveryprice;
  late double tax;
  //Amount
  late String orderadress;

  late String? orderId;

  //  it can be also user adress

  OrderModel({
    this.orderId,
    required this.username,
    required this.userAdress,
    required this.userPhone,
    required this.totalprice,
    required this.userEmail,
    required this.userId,
    required this.foods,
    required this.subtotal,
    required this.deliveryprice,
    required this.tax,
  });

  OrderModel copyWith(
      {String? username,
      String? userAdress,
      String? userPhone,
      double? totalprice,
      String? userEmail,
      String? userId,
      List<Map<String, double>>? foods,
      double? subtotal,
      double? deliveryprice,
      double? tax,
      Map<String, bool>? orderStatus}) {
    return OrderModel(
      username: username ?? this.username,
      userAdress: userAdress ?? this.userAdress,
      userPhone: userPhone ?? this.userPhone,
      totalprice: totalprice ?? this.totalprice,
      userEmail: userEmail ?? this.userEmail,
      userId: userId ?? this.userId,
      foods: foods ?? this.foods,
      subtotal: subtotal ?? this.subtotal,
      deliveryprice: deliveryprice ?? this.deliveryprice,
      tax: tax ?? this.tax,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'username': username,
      'userAdress': userAdress,
      'userPhone': userPhone,
      'totalprice': totalprice,
      'userEmail': userEmail,
      'userId': userId,
      'subtotal': subtotal,
      'delivery price': deliveryprice,
      'tax': tax,
      'orderId': orderId
    };
  }

  factory OrderModel.fromMap(DocumentSnapshot doc) {
    return OrderModel(
      username: doc['username'],
      userAdress: doc['userAdress'],
      userPhone: doc['userPhone'],
      totalprice: doc['totalprice'],
      userEmail: doc['userEmail'],
      userId: doc['userId'],
      foods: doc['foods'],
      subtotal: doc['subtotal'],
      deliveryprice: doc['delivery price'],
      tax: doc['tax'],
    );
  }

  String toJson() => json.encode(toMap());

  @override
  String toString() {
    return 'OrderModel(username: $username, userAdress: $userAdress, userPhone: $userPhone, totalprice: $totalprice, userEmail: $userEmail, userId: $userId)';
  }

  @override
  bool operator ==(covariant OrderModel other) {
    if (identical(this, other)) return true;

    return other.username == username &&
        other.userAdress == userAdress &&
        other.userPhone == userPhone &&
        other.totalprice == totalprice &&
        other.userEmail == userEmail &&
        other.userId == userId;
  }

  @override
  int get hashCode {
    return username.hashCode ^
        userAdress.hashCode ^
        userPhone.hashCode ^
        totalprice.hashCode ^
        userEmail.hashCode ^
        userId.hashCode;
  }
}
