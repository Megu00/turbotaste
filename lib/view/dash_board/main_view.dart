import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:turbotaste_delivery/blocs/category/category_bloc.dart';
import 'package:turbotaste_delivery/blocs/cubit/cart_cubit.dart';
import 'package:turbotaste_delivery/blocs/food/food_bloc.dart';

import 'package:turbotaste_delivery/blocs/search/search_bloc.dart';

import 'package:turbotaste_delivery/main.dart';

import 'package:turbotaste_delivery/repositories/product_repository.dart';

import 'package:turbotaste_delivery/view/cart/cart_view.dart';

import 'package:turbotaste_delivery/view/profile/profile_scree.dart';
import 'package:turbotaste_delivery/view/search/search_view.dart';

import '../home/home_view.dart';
import 'bottom_navigation_bar/bottom_nav_view.dart';

class MainView extends StatelessWidget {
  MainView({super.key});
  final PageController _pageController = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        bottomNavigationBar: BottomNavView(
          pageController: _pageController,
          ontap: (int index) {
            _pageController.jumpToPage(index);
          },
        ),
        body: MultiBlocProvider(
          providers: [
            BlocProvider<CategoryBloc>(
                create: (context) => CategoryBloc(
                    productRepository:
                        ProductReposotory(firebasefirestore: firebaseFirestore))
                  ..add(GetCategoriesEvent())),
            BlocProvider(
              create: (context) => CartCubit(),
            ),
            BlocProvider(
              create: (context) => SearchBloc(
                  productRepo:
                      ProductReposotory(firebasefirestore: firebaseFirestore))
                ..add(RandomSearchEvent()),
            ),
            BlocProvider<FoodBloc>(
                create: (context) => FoodBloc(
                    productReposotory:
                        ProductReposotory(firebasefirestore: firebaseFirestore))
                  ..add(GetFoodsEvent())),
          ],
          child: SafeArea(
            minimum: EdgeInsets.all(8.h),
            child: Consumer(
              builder: (context, ref, child) {
                return PageView(
                    physics: const NeverScrollableScrollPhysics(),
                    pageSnapping: false,
                    controller: _pageController,
                    children: [
                      const HomeView(),
                      const SearchView(),
                      CartView(),
                      const ProfileScreen()
                    ]);
              },
            ),
          ),
        ));
  }
}
