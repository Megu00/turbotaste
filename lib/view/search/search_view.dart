import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbotaste_delivery/blocs/search/search_bloc.dart';
import 'package:turbotaste_delivery/config/constances.dart';

import 'package:turbotaste_delivery/view/home/popular.dart';
import 'package:turbotaste_delivery/widgets/custom_text.dart';
import 'package:turbotaste_delivery/widgets/customtextField.dart';
import 'package:shimmer/shimmer.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
            minimum: EdgeInsets.symmetric(horizontal: 10.h, vertical: 4.h),
            child: Stack(
              children: [
                Positioned(
                    top: 0.h,
                    left: -25.w,
                    child: Image.asset('assets/images/shape9.png')),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 10.h,
                    ),
                    CustomText(
                      text: 'Search',
                      size: 30.sp,
                      color: redcolor,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    CustomTextFormField(
                        onChanged: (String query) => context
                            .read<SearchBloc>()
                            .add(GetSearchEvent(query: query)),
                        textEditingController: _searchController,
                        hinttext: 'Fint Food'),
                    SizedBox(
                      height: 5.h,
                    ),
                    Expanded(child: BlocBuilder<SearchBloc, SearchState>(
                      builder: (context, state) {
                        if (state is LoaddedSeachState) {
                          return ListView.builder(
                            itemCount: state.foods.length,
                            itemBuilder: (context, index) {
                              return Popular(foodModel: state.foods[index]);
                            },
                          );
                        }
                        if (state is LoadingSearchState) {
                          return Shimmer.fromColors(
                              baseColor: Colors.red,
                              highlightColor: Colors.yellow,
                              child: const SizedBox.expand());
                        }
                        if (state is ErroreSearchState) {
                          return Center(
                            child: CustomText(
                              text: state.errorText,
                              size: 19.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          );
                        }
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      },
                    )),
                  ],
                )
              ],
            )));
  }
}
