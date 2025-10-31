// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  late String username;
  late String useremail;
  late String userpass;
  late String userimage;
  late String userbirthday;
  late String usergendre;
  late String userphone;
  late String userId;
  late List usesrAdress;

  UserModel(
      {required this.username,
      required this.useremail,
      required this.userimage,
      required this.userpass,
      required this.userId,
      required this.usergendre,
      required this.userbirthday,
      required this.userphone,
      required this.usesrAdress});

  UserModel.fromSnapdhot(DocumentSnapshot documentSnapshot) {
    username = documentSnapshot['user name'];
    userimage = documentSnapshot['user image'];
    useremail = documentSnapshot['user email'];
    usergendre = documentSnapshot['user gendre'];
    userpass = documentSnapshot['user pass'];
    userphone = documentSnapshot['user phone'];
    userbirthday = documentSnapshot['user birthday'];
    userId = documentSnapshot['userId'];
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'user name': username,
      'user email': useremail,
      'user pass': userpass,
      'user phone': userphone,
      'user gendre': usergendre,
      'user birthday': userbirthday,
      'user image': userimage,
      'userId': userId,
      'user adress': usesrAdress
    };
  }

  UserModel copyWith({
    String? username,
    String? useremail,
    String? userpass,
    String? userimage,
    String? userbirthday,
    String? usergendre,
    String? userphone,
    String? userId,
    List? usesrAdress,
  }) {
    return UserModel(
      username: username ?? this.username,
      useremail: useremail ?? this.useremail,
      userpass: userpass ?? this.userpass,
      userimage: userimage ?? this.userimage,
      userbirthday: userbirthday ?? this.userbirthday,
      usergendre: usergendre ?? this.usergendre,
      userphone: userphone ?? this.userphone,
      userId: userId ?? this.userId,
      usesrAdress: usesrAdress ?? this.usesrAdress,
    );
  }
}
