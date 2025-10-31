import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:turbotaste_delivery/blocs/food/food_bloc.dart';

import 'package:turbotaste_delivery/view/category/category_byname.dart';

import '../../config/constances.dart';
import '../../models/category_model.dart';
import '../../widgets/custom_text.dart';
import '../home/menue_widget.dart';

class AllCaregoreisView extends StatefulWidget {
  const AllCaregoreisView({super.key, required this.categories});
  final List<CategoryModel> categories;

  @override
  State<AllCaregoreisView> createState() => _AllCaregoreisViewState();
}

class _AllCaregoreisViewState extends State<AllCaregoreisView> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    context.read<FoodBloc>().add(GetFoodsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: BlocBuilder<FoodBloc, FoodState>(
      builder: (context, state) {
        if (state is LoadingFoodState) {
          return const Center(
            child: CircularProgressIndicator(
              color: redcolor,
            ),
          );
        }
        if (state is LoaddedFoodState) {
          return SafeArea(
              minimum: EdgeInsets.all(7.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 30.h,
                  ),
                  Row(
                    children: [
                      IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(
                            Icons.arrow_back,
                            size: 30.h,
                          )),
                      Padding(
                        padding: EdgeInsets.only(left: 3.w),
                        child: CustomText(
                          text: 'All Categories',
                          color: amberApp,
                          fontWeight: FontWeight.bold,
                          size: 23.sp,
                        ),
                      ),
                    ],
                  ),
                  Wrap(
                    alignment: WrapAlignment.start,
                    children: widget.categories
                        .map(
                          (category) => InkWell(
                            onTap: () {
                              Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => CategorybynameView(
                                    foods: state.foods
                                        .where(
                                          (element) =>
                                              element.productcategory ==
                                              category.categoryname,
                                        )
                                        .toList()),
                              ));
                            },
                            child: MenueWidget(
                              heigth: 130.h,
                              title: category.categoryname,
                              image: category.categoryimage,
                            ),
                          ),
                        )
                        .toList(),
                  )
                ],
              ));
        }
        return const SizedBox.expand();
      },
    ));
  }
}
