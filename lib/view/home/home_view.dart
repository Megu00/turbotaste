import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbotaste_delivery/blocs/category/category_bloc.dart';
import 'package:turbotaste_delivery/models/category_model.dart';

import 'package:turbotaste_delivery/view/category/all_categoreis_view.dart';

import '../../blocs/authentification/auth_Bloc.dart';
import '../../blocs/authentification/auth_event.dart';
import '../../blocs/food/food_bloc.dart';
import '../../blocs/user/user_bloc.dart';

import '../../config/constances.dart';
import '../../widgets/custom_text.dart';

import 'popular.dart';
import 'menue_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FoodBloc, FoodState>(
      builder: (context, state) {
        if (state is LoadingFoodState) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        if (state is LoaddedFoodState) {
          state.foods.sort(
            (a, b) => b.productrating.compareTo(a.productrating),
          );
          return Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(4.0),
                child: SizedBox.expand(
                    child: Column(
                  children: [
                    SizedBox(
                      height: 55.h,
                    ),
                    Row(
                      children: [
                        Image.asset(
                          'assets/images/dash4.png',
                          height: 35,
                          width: 40,
                        ),
                        Image.asset('assets/images/dash3.png')
                      ],
                    )
                  ],
                )),
              ),
              Padding(
                padding: EdgeInsets.only(left: 3.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 15.w, top: 20.h),
                      child: CustomText(
                        text: 'Explore',
                        size: 29.sp,
                        color: greencolor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    Padding(
                        padding: EdgeInsets.only(left: 51.w),
                        child: GestureDetector(onTap: () {
                          context.read<AuthBloc>().add(AuthUserSignOut());
                        }, child: BlocBuilder<UserBloc, UserState>(
                          builder: (context, state) {
                            if (state is LoaddedUserInfoState) {
                              return CustomText(
                                size: 20.sp,
                                text: 'Hello ${state.userModel.username}',
                                fontWeight: FontWeight.w900,
                              );
                            }
                            if (state is LoadingUserState) {
                              return CustomText(
                                size: 17.sp,
                                text: 'user is Loading',
                                fontWeight: FontWeight.bold,
                              );
                            }
                            return CustomText(
                              size: 20.sp,
                              text: '.......',
                              fontWeight: FontWeight.bold,
                            );
                          },
                        ))),
                    SizedBox(
                      height: 35.h,
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            context.read<UserBloc>().add(GetUserInfoEevent(
                                userdocId:
                                    FirebaseAuth.instance.currentUser!.uid));
                          },
                          child: CustomText(
                            text: 'Categories',
                            fontWeight: FontWeight.bold,
                            size: 22.sp,
                            color: amberApp,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            final List<CategoryModel> categories = (context
                                    .read<CategoryBloc>()
                                    .state as LoaddedCategoryState)
                                .categories;

                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      AllCaregoreisView(categories: categories),
                                ));
                          },
                          child: CustomText(
                            text: 'See All',
                            size: 18.sp,
                            fontWeight: FontWeight.w400,
                            color: amberApp,
                          ),
                        )
                      ],
                    ),
                    const MenueView(),
                    Expanded(
                        child: ListView.builder(
                      itemCount: state.foods.take(4).length,
                      itemBuilder: (context, index) {
                        return Popular(foodModel: state.foods[index]);
                      },
                    ))
                  ],
                ),
              )
            ],
          );
        }
        return const SizedBox.expand();
      },
    );
  }
}
