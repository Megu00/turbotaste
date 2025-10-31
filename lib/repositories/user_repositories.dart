import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';

import '../models/user_model.dart';

class UserRepositories {
  UserRepositories({required FirebaseFirestore firebaseFirestore})
      : _firebaseFirestore = firebaseFirestore;

  late final FirebaseFirestore _firebaseFirestore;

  final FirebaseStorage _firebaseStorage = FirebaseStorage.instance;
  final ImagePicker imagePicker = ImagePicker();
  String _imageurl = '';

  Future<void> addUserInfo(UserModel userModel, String userId) async {
    await _firebaseFirestore
        .collection('users')
        .doc(userId)
        .set(userModel.toMap());
  }

  Future<UserModel> getUserInfo(String userdocId) async {
    UserModel userModel = UserModel(
        username: '',
        useremail: '',
        userimage: '',
        userpass: '',
        userId: '',
        usergendre: '',
        userbirthday: '',
        userphone: '',
        usesrAdress: []);
    DocumentSnapshot documentSnapshot =
        await _firebaseFirestore.collection('users').doc(userdocId).get();
    if (documentSnapshot.exists) {
      userModel = UserModel(
          username: documentSnapshot.get('user name'),
          useremail: documentSnapshot.get('user email'),
          userimage: documentSnapshot.get('user image'),
          userpass: documentSnapshot.get('user pass'),
          userId: documentSnapshot.get('userId'),
          usergendre: documentSnapshot.get('user gendre'),
          userbirthday: documentSnapshot.get('user birthday'),
          userphone: documentSnapshot.get('user phone'),
          usesrAdress: documentSnapshot.get('user adress'));
    }
    return userModel;
  }

  Future updateuseradres(
    String userId,
    List userAdree,
  ) async {
    await _firebaseFirestore.collection('users').doc(userId).update({
      'user adress': userAdree,
    });
  }

  Future<void> adduserimage(String userid, ImageSource imageSource) async {
    XFile? imagepicked = await imagePicker.pickImage(source: imageSource);
    if (imagepicked != null) {
      String imagename = basename(imagepicked.name);
      File file = File(imagepicked.path);
      await _firebaseStorage
          .ref('users/$imagename')
          .putFile(file)
          .then((TaskSnapshot taskSnapshot) async {
        _imageurl = await taskSnapshot.ref.getDownloadURL();

        await _firebaseFirestore
            .collection('users')
            .doc(userid)
            .update({'user image': _imageurl});
      });
    }
  }
}
