import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:turbotaste_delivery/models/food_model.dart';

final searchProvider = FutureProviderFamily<List<FoodModel>, String>(
  (ref, arg) async {
    return await FirebaseFirestore.instance
        .collection('food')
        .where('food name', isEqualTo: arg)
        .get()
        .then(
      (value) {
        return value.docs.map((food) => FoodModel.fromMap(food)).toList();
      },
    );
  },
);
