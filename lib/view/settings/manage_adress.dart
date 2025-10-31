import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:turbotaste_delivery/blocs/user/user_bloc.dart';
import 'package:turbotaste_delivery/widgets/add_adress_botton.dart';
import 'package:turbotaste_delivery/view/settings/add_adress_dailog.dart';
import 'package:turbotaste_delivery/widgets/custom_text.dart';

import 'package:turbotaste_delivery/widgets/top_screen.dart';

class ManageAdressView extends StatefulWidget {
  const ManageAdressView({super.key});

  @override
  State<ManageAdressView> createState() => _ManageAdressViewState();
}

class _ManageAdressViewState extends State<ManageAdressView> {
  final TextEditingController adresName = TextEditingController();

  final TextEditingController adressDetail = TextEditingController();
  final TextEditingController phonecontroller = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    adresName.dispose();
    adressDetail.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Scaffold(
        body: SafeArea(
            minimum: EdgeInsets.all(4.h),
            child: Stack(
              children: [
                Positioned(
                    top: 60.h,
                    right: 10.w,
                    child: Image.asset(
                      'assets/images/shape14.png',
                      fit: BoxFit.contain,
                      height: 90.h,
                      width: 90.w,
                    )),
                Positioned(
                    top: 60.h,
                    right: 30.w,
                    child: Image.asset(
                      'assets/images/shape13.png',
                      height: 100.h,
                      width: 100.w,
                      fit: BoxFit.contain,
                    )),
                Positioned(
                    bottom: 200.h,
                    right: 30.w,
                    child: Image.asset(
                      'assets/images/shape10.png',
                      fit: BoxFit.contain,
                    )),
                Positioned(
                    bottom: 130.h,
                    left: 30.w,
                    child: Image.asset(
                      'assets/images/shape17.png',
                      fit: BoxFit.contain,
                    )),
                Column(
                  children: [
                    const TopScreen(
                      content: 'Manage Adress',
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    BlocBuilder<UserBloc, UserState>(
                      builder: (context, state) {
                        if (state is LoaddedUserInfoState) {
                          final List usersAdress = state.userModel.usesrAdress;
                          return SizedBox(
                            height: size.height / 2,
                            width: size.width,
                            child: ListView.builder(
                              itemCount: usersAdress.length,
                              itemBuilder: (context, index) {
                                return adressInfo(
                                    size.width,
                                    usersAdress[index]['adress name'],
                                    'assets/images/position.svg');
                              },
                            ),
                          );
                        }
                        return const SizedBox.expand();
                      },
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    AddAdressBotton(
                      onTap: () {
                        final UserState userState =
                            context.read<UserBloc>().state;
                        if (userState is LoaddedUserInfoState) {
                          AdressDailog().showTextInputDialog(
                              context,
                              adresName,
                              adressDetail,
                              phonecontroller,
                              userState.userModel,
                              _formKey,
                              size);
                        }
                      },
                    )
                  ],
                )
              ],
            )));
  }

  Widget adressInfo(double width, String content, String imageAsset) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
      decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey.shade300))),
      height: 50.h,
      width: width,
      child: ListTile(
        leading: SvgPicture.asset(
          imageAsset,
          height: 30.h,
          width: 30.w,
        ),
        title: CustomText(
          text: content,
          fontWeight: FontWeight.bold,
          size: 20.sp,
        ),
        trailing: const Icon(Icons.arrow_forward_ios_sharp),
      ),
    );
  }
}
