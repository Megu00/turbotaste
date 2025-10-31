import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../blocs/category/category_bloc.dart';
import '../../blocs/food/food_bloc.dart';
import '../../config/constances.dart';
import '../../models/category_model.dart';

import '../category/category_byname.dart';
import 'menue_widget.dart';

class MenueView extends StatelessWidget {
  const MenueView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 110.h,
        width: double.infinity,
        child: BlocBuilder<CategoryBloc, CategoryState>(
          builder: (context, state) {
            if (state is LoadingCategoryState) {
              return const Center(
                child: CircularProgressIndicator(
                  color: redcolor,
                ),
              );
            }
            if (state is LoaddedCategoryState) {
              return ListView.builder(
                itemCount: state.categories.sublist(0, 3).length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final CategoryModel categoryModel = state.categories[index];
                  return InkWell(
                    onTap: () {
                      final FoodState foodState =
                          context.read<FoodBloc>().state;
                      if (foodState is LoaddedFoodState) {
                        Navigator.push(context, MaterialPageRoute(
                          builder: (context) {
                            return CategorybynameView(
                                foods: foodState.foods
                                    .where((food) =>
                                        food.productcategory ==
                                        categoryModel.categoryname)
                                    .toList());
                          },
                        ));
                      }
                    },
                    child: MenueWidget(
                        heigth: double.infinity,
                        title: categoryModel.categoryname,
                        image: categoryModel.categoryimage),
                  );
                },
              );
            }
            if (state is ErrorCategoryState) {
              return Center(
                child: Text(state.errortext),
              );
            }
            return Container();
          },
        ));
  }
}
