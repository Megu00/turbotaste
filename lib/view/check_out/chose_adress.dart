import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbotaste_delivery/blocs/user/user_bloc.dart';
import 'package:turbotaste_delivery/config/constances.dart';

import 'package:turbotaste_delivery/view/check_out/adres_view.dart';

import 'package:turbotaste_delivery/view/check_out/payments_method.dart';
import 'package:turbotaste_delivery/widgets/custom_botton.dart';

import 'package:turbotaste_delivery/widgets/custom_text.dart';
import 'package:turbotaste_delivery/widgets/my_snackB.dart';
import 'package:turbotaste_delivery/widgets/top_screen.dart';

class ChoseAdress extends StatefulWidget {
  const ChoseAdress({super.key});

  @override
  State<ChoseAdress> createState() => _ChoseAdressState();
}

class _ChoseAdressState extends State<ChoseAdress> {
  final TextEditingController namecontroller = TextEditingController();

  final TextEditingController adresscontroller = TextEditingController();
  final TextEditingController phoneNumbercontroller = TextEditingController();

  int radioIndex = 0;
  String orderAdress = '';

  _defaultAdressValue(String firstuserAdress) {
    orderAdress = firstuserAdress;
  }

  @override
  void dispose() {
    adresscontroller.dispose();
    phoneNumbercontroller.dispose();
    namecontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Scaffold(
        body: SafeArea(
      minimum: EdgeInsets.symmetric(horizontal: 8.w),
      child: SizedBox.expand(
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
            SizedBox.expand(
              child: Column(
                children: [
                  const TopScreen(content: 'Adress'),
                  SizedBox(
                    height: 20.h,
                  ),
                  Expanded(
                    child: BlocBuilder<UserBloc, UserState>(
                      builder: (context, state) {
                        if (state is LoadingUserState) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        if (state is LoaddedUserInfoState) {
                          List userAdress = state.userModel.usesrAdress;
                          if (userAdress.isEmpty) {
                            return Center(
                                child: TextButton(
                                    onPressed: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => AdressView(
                                                user: state.userModel),
                                          ));
                                    },
                                    child: Container( 
                                      height: 40.h,
                                      width: size.width,
                                      decoration: ShapeDecoration(
                                          shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(11.h)))),
                                      child: Center(
                                        child: CustomText(
                                          text: 'Add Adress',
                                          size: 22.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    )));
                          } else {
                            return Stack(
                              children: [
                                ListView.separated(
                                  separatorBuilder: (context, index) {
                                    return Divider(
                                      color: greencolor.withOpacity(0.4),
                                    );
                                  },
                                  itemCount: userAdress.length,
                                  itemBuilder: (context, index) {
                                    final Map adress = userAdress[index];

                                    _defaultAdressValue(
                                        adress['adress detail']);
                                    return ListTile(
                                        contentPadding: EdgeInsets.symmetric(
                                            vertical: 4.h, horizontal: 5.h),
                                        leading:
                                            const Icon(Icons.place_outlined),
                                        title: CustomText(
                                          text: adress['adress name'],
                                          size: 20.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        subtitle: CustomText(
                                          color: Colors.blueAccent,
                                          text: adress['adress detail'],
                                          size: 20.sp,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        trailing: Radio<int>(
                                          value: index,
                                          groupValue: radioIndex,
                                          onChanged: (int? value) {
                                            setState(() {
                                              radioIndex = value!;
                                              orderAdress =
                                                  adress['adress detail'];

                                              print(orderAdress);
                                            });
                                          },
                                        ));
                                  },
                                ),
                                Positioned(
                                    bottom: 100.h,
                                    left: 10.w,
                                    right: 10.w,
                                    child: TextButton(
                                        onPressed: () async {
                                          if (state.userModel.usesrAdress
                                                  .length >
                                              1) {
                                            MySnackBar()
                                                .showsnakbar('asdsa', context);
                                          } else {
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      AdressView(
                                                          user:
                                                              state.userModel),
                                                ));
                                          }
                                        },
                                        child: CustomText(
                                          text: 'Add Adress',
                                          size: 20.sp,
                                        ))),
                                Positioned(
                                  bottom: 20.h,
                                  left: 10.w,
                                  right: 10.w,
                                  child: CustomBotton(
                                    botntext: 'Next',
                                    function: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  PaymentsMethodView(
                                                      orderAdress:
                                                          orderAdress)));
                                    },
                                  ),
                                )
                              ],
                            );
                          }
                        }
                        return const SizedBox.expand();
                      },
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    ));
  }

  Future<void> adressDialog() async {
    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Alert Title'),
          content: const SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text('This is a demo alert dialog.'),
                Text('Would you like to approve of this message?'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Approve'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
