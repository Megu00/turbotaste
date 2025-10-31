// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cloud_firestore/cloud_firestore.dart';

class CategoryModel {
  late String categoryname;
  late String categoryimage;
  late String categoryId;
  CategoryModel(
      {required this.categoryname,
      required this.categoryimage,
      required this.categoryId});

  CategoryModel.fromSnapsho(DocumentSnapshot documentSnapshot) {
    categoryname = documentSnapshot['category name'];
    categoryimage = documentSnapshot['category image'];
    categoryId = documentSnapshot.id;
  }
}
