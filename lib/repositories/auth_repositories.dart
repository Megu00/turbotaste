import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:google_sign_in/google_sign_in.dart';
import 'package:turbotaste_delivery/main.dart';
import 'package:turbotaste_delivery/models/user_model.dart';
import 'package:turbotaste_delivery/repositories/user_repositories.dart';

class AuthRepositories {
  AuthRepositories(
      {required FirebaseAuth? firebaseAuth,
      required UserRepositories userRepositories,
      required FirebaseFirestore? firebaseFirestore})
      : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
        _userRepositories = userRepositories;

  final FirebaseAuth _firebaseAuth;

  final UserRepositories _userRepositories;
  // final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  Stream<User?> get userChanges => _firebaseAuth.userChanges();
  Future<User?> get userId async => _firebaseAuth.currentUser!;
  Future<User?> creatuser(String email, String password, String name) async {
    UserCredential userCredential =
        await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    if (userCredential.user != null) {
      final UserModel newUser = UserModel(
          username: name,
          useremail: email,
          userimage: '',
          userpass: password,
          userId: user!.uid,
          usergendre: '',
          userbirthday: '',
          userphone: '',
          usesrAdress: const <Map<String, String>>[]);
      await _userRepositories.addUserInfo(newUser, user!.uid);
    }
    return userCredential.user!;
  }

  Future<User?> signInWithEmailAndPass(
    String email,
    String password,
  ) async {
    UserCredential userCredential = await _firebaseAuth
        .signInWithEmailAndPassword(email: email, password: password);

    return userCredential.user;
  }

  Future<void> sigoutuser() async {
    await _firebaseAuth.signOut();
  }

  Stream<User?> checkauthentification() {
    final Stream<User?> user = _firebaseAuth.authStateChanges();
    return user;
  }

  User? get user => _firebaseAuth.currentUser;

  Future<User?> signInWithGoogle() async {
    // Trigger the authentication flow
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

    // Obtain the auth details from the request
    final GoogleSignInAuthentication? googleAuth =
        await googleUser?.authentication;
    if (googleUser == null) {
      return null; // The user canceled the sign-in
    }
    // Create a new credential
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth?.accessToken,
      idToken: googleAuth?.idToken,
    );

    // Once signed in, return the UserCredential
    final UserCredential userCredential =
        await _firebaseAuth.signInWithCredential(credential);
    final User? user = userCredential.user;
    if (user != null) {
      DocumentSnapshot documentSnapshot =
          await firebaseFirestore.collection('users').doc(user.uid).get();

      final UserModel userModel = UserModel(
          username: user.displayName ?? "",
          useremail: user.email ?? '',
          userimage: user.photoURL ?? '',
          userpass: '',
          userId: user.uid,
          usergendre: documentSnapshot.exists == true
              ? documentSnapshot.get('user gendre')
              : '',
          userbirthday: documentSnapshot.exists == true
              ? documentSnapshot.get('user birthday')
              : '',
          userphone: user.phoneNumber ?? '',
          usesrAdress: documentSnapshot.exists == true
              ? documentSnapshot.get('user birthday') as List
              : []);
      await firebaseFirestore
          .collection('users')
          .doc(user.uid)
          .set(userModel.toMap());
    }
    return userCredential.user;
  }

  Future<String> signinwithPhone(String phoneNumber) async {
    String verifyid = '';
    await _firebaseAuth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      verificationCompleted: ((phoneAuthCredential) {}),
      verificationFailed: (error) {},
      codeSent: (verificationId, forceResendingToken) {
        verifyid = verificationId;
      },
      codeAutoRetrievalTimeout: (verificationId) {},
    );
    return verifyid;
  }

  Future<User?> verifyOtp(String smsCode, String verificationId) async {
    UserCredential userCredential = await _firebaseAuth.signInWithCredential(
        PhoneAuthProvider.credential(
            verificationId: verificationId, smsCode: smsCode));
    return userCredential.user;
  }
}
