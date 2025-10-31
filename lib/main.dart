import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:hive_flutter/adapters.dart';
import 'package:turbotaste_delivery/auth_status/auth_ckeck.dart';

import 'package:turbotaste_delivery/blocs/addtocart/addtocart_bloc.dart';
import 'package:turbotaste_delivery/blocs/adduserimage/adduser_image_cubit.dart';

import 'package:turbotaste_delivery/blocs/authentification/auth_Bloc.dart';
import 'package:turbotaste_delivery/blocs/cart/cart_bloc.dart';
import 'package:turbotaste_delivery/blocs/category/category_bloc.dart';
import 'package:turbotaste_delivery/blocs/conectivity/conectivity_bloc.dart';
import 'package:turbotaste_delivery/blocs/food/food_bloc.dart';

import 'package:turbotaste_delivery/blocs/sign_in.dart/bloc/sign_in_bloc.dart';
import 'package:turbotaste_delivery/blocs/sign_up.dart/signup_bloc.dart';
import 'package:turbotaste_delivery/blocs/user/user_bloc.dart';

import 'package:turbotaste_delivery/repositories/auth_repositories.dart';
import 'package:turbotaste_delivery/repositories/product_repository.dart';

import 'package:turbotaste_delivery/repositories/user_repositories.dart';

import 'firebase_options.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'models/food_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Hive.initFlutter();
  Hive.registerAdapter(FoodModelAdapter());

  await Hive.openBox<FoodModel>("CartBox");

  runApp(const ProviderScope(child: MyApp()));
}

final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => ConectivityBloc()..add(CheckConnectivity()),
          ),
          BlocProvider(
            create: (context) => UserBloc(
                userRepositories:
                    UserRepositories(firebaseFirestore: firebaseFirestore)),
          ),
          BlocProvider(
            create: (context) => AuthBloc(
                authRepositories: AuthRepositories(
                    firebaseAuth: FirebaseAuth.instance,
                    userRepositories:
                        UserRepositories(firebaseFirestore: firebaseFirestore),
                    firebaseFirestore: firebaseFirestore),
                userBloc: context.read<UserBloc>()),
          ),
          BlocProvider(
            create: (context) => SignupBloc(
                authRepositories: AuthRepositories(
                    firebaseAuth: firebaseAuth,
                    userRepositories:
                        UserRepositories(firebaseFirestore: firebaseFirestore),
                    firebaseFirestore: firebaseFirestore)),
          ),
          BlocProvider(
            create: (context) => SignInBloc(
                authRepositories: AuthRepositories(
                    firebaseAuth: firebaseAuth,
                    userRepositories:
                        UserRepositories(firebaseFirestore: firebaseFirestore),
                    firebaseFirestore: firebaseFirestore)),
          ),
          BlocProvider(
              create: (context) => CartBloc(Hive.box<FoodModel>('CartBox'))),
          BlocProvider(
              create: (context) =>
                  AddtocartBloc(cartBox: Hive.box<FoodModel>('CartBox'))),
          BlocProvider(
              create: (context) => FoodBloc(
                  productReposotory:
                      ProductReposotory(firebasefirestore: firebaseFirestore))),
          BlocProvider(
              create: (context) => CategoryBloc(
                  productRepository:
                      ProductReposotory(firebasefirestore: firebaseFirestore))),
          BlocProvider(
              create: (context) => AdduserImageCubit(
                  userRpositories:
                      UserRepositories(firebaseFirestore: firebaseFirestore))),
        ],
        child: ScreenUtilInit(
          builder: (context, child) => MaterialApp(
              title: 'Flutter Demo',
              theme: ThemeData(
                colorScheme:
                    ColorScheme.fromSeed(seedColor: Colors.deepOrangeAccent),
                useMaterial3: true,
              ),
              home: const AuthCheck()
              // this MainView show only if user is already Logged In
              ),
        ));
  }
}
