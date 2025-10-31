import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';
 part 'food_model.g.dart';

// ignore_for_file: public_member_api_docs, sort_constructors_first
@HiveType(typeId: 0)
class FoodModel extends HiveObject {
  @HiveField(0)
  late String productname;
  @HiveField(1)
  late String foodimage;
  @HiveField(2)
  late String productdesc;
  @HiveField(3)
  late String productcategory;
  @HiveField(4)
  late num productprice;
  @HiveField(5)
  late num productrating;
  @HiveField(6)
  late String foodId;
  @HiveField(7)
  String foodSize = '';
  @HiveField(8)
  int foodAuantite = 1;
  FoodModel(
      {required this.productname,
      required this.productdesc,
      required this.productcategory,
      required this.productprice,
      required this.productrating,
      required this.foodId,
      required this.foodSize,
      required this.foodAuantite,
      required this.foodimage});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'productname': productname,
      'productdesc': productdesc,
      'productcategory': productcategory,
      'productprice': productprice,
      'productrating': productrating,
    };
  }

  factory FoodModel.fromMap(DocumentSnapshot documentSnapshot) {
    return FoodModel(
        foodSize: '',
        foodAuantite: 1,
        productname: documentSnapshot['food name'],
        foodimage: documentSnapshot['food image'],
        productdesc: documentSnapshot['food desc'],
        productcategory: documentSnapshot['food category'],
        productprice: documentSnapshot['food price'],
        productrating: documentSnapshot['food rating'],
        foodId: documentSnapshot.id);
  }
  FoodModel copyWith({required String foodSize, int? foodQuantite}) {
    return FoodModel(
        foodAuantite: foodQuantite ?? foodAuantite,
        foodSize: foodSize,
        foodId: foodId,
        foodimage: foodimage,
        productcategory: productcategory,
        productdesc: productdesc,
        productname: productname,
        productprice: productprice,
        productrating: productrating);
  }
}
