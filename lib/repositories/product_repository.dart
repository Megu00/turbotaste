import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:turbotaste_delivery/main.dart';

import '../models/category_model.dart';
import '../models/food_model.dart';

class ProductReposotory {
  ProductReposotory({required FirebaseFirestore firebasefirestore})
      : _firebaseFirestore = firebasefirestore;

  final FirebaseFirestore _firebaseFirestore;
  Future<List<CategoryModel>> getproduct() async {
    return await _firebaseFirestore
        .collection('categories')
        .get()
        .then((value) {
      return value.docs.map((e) => CategoryModel.fromSnapsho(e)).toList();
    });
  }

  Future<List<FoodModel>> getallproducts() async {
    return await _firebaseFirestore.collection('food').get().then((value) {
      return value.docs.map((e) => FoodModel.fromMap(e)).toList();
    });
  }

  Future<List<FoodModel>> searchfoods(String query) async =>
      await firebaseFirestore
          .collection('food')
          .where('food name', isEqualTo: query)
          .get()
          .then((value) {
        return value.docs.map((food) => FoodModel.fromMap(food)).toList();
      });

  Future<List<FoodModel>> randomsearch() async =>
      firebaseFirestore.collection('food').limit(2).get().then((value) =>
          value.docs.map((food) => FoodModel.fromMap(food)).toList());
}
