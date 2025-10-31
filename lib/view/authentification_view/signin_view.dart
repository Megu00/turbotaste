import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:turbotaste_delivery/blocs/authentification/auth_Bloc.dart';
import 'package:turbotaste_delivery/blocs/authentification/auth_state.dart';
import 'package:turbotaste_delivery/view/dash_board/main_view.dart';

import 'package:turbotaste_delivery/widgets/my_snackB.dart';

import '../../blocs/sign_in.dart/bloc/sign_in_bloc.dart';
import '../../config/constances.dart';
import '../../widgets/custom_botton.dart';
import '../../widgets/custom_text.dart';
import '../../widgets/customtextField.dart';
import '../../widgets/title_widget.dart';

class SignInView extends StatelessWidget {
  SignInView({super.key});

  final TextEditingController _email = TextEditingController();
  final TextEditingController _pass = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is LoggedInState) {
          return MainView();
        }
        return Scaffold(
            body: SafeArea(
                child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 20.h,
              ),
              Align(
                alignment: Alignment.center,
                child: Image.asset(
                  'assets/images/welcom.png',
                  height: 100.h,
                  width: 100.w,
                  fit: BoxFit.contain,
                ),
              ),
              const TitleWidget(),
              SizedBox(
                height: 30.h,
              ),
              CustomTextFormField(
                  textEditingController: _email,
                  hinttext: 'Email',
                  buttompadding: 20.h),
              CustomTextFormField(
                  textEditingController: _pass,
                  hinttext: 'Password',
                  buttompadding: 20.h),
              BlocConsumer<SignInBloc, SignInState>(
                listener: (context, state) {
                  if (state is ErrorSignINState) {
                    MySnackBar().showsnakbar('Authentification Error', context);
                  }
                },
                builder: (context, state) {
                  if (state is LoadingSignInState) {
                    if (state.isloading == true) {
                      return const CustomBotton(
                        botntext: 'Loading ...',
                      );
                    } else if (state.isloading == false) {
                      return const CustomBotton(
                        botntext: 'SignIn',
                      );
                    }
                  }
                  return CustomBotton(
                    botntext: 'Signp',
                    function: () {
                      context.read<SignInBloc>().add(EmailAndPasswordEvent(
                            userEmail: _email.text,
                            userPass: _pass.text,
                          ));
                    },
                  );
                },
              ),
              SizedBox(
                height: 4.h,
              ),
              SizedBox(
                height: 9.h,
              ),
              Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(
                        text: 'You Already Have An Account',
                        size: 16.sp,
                      ),
                      SizedBox(
                        width: 7.w,
                      ),
                      CustomText(
                        text: 'SignIn Here',
                        color: amberApp,
                        size: 17.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  )),
              SizedBox(
                height: 15.h,
              ),
              CustomText(
                text: 'Or',
                color: amberApp,
                size: 17.sp,
                fontWeight: FontWeight.bold,
              ),
              SizedBox(
                height: 22.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      context.read<SignInBloc>().add(GoogleSignInpEvent());
                    },
                    child: Brand(
                      Brands.google,
                      size: 50.h,
                    ),
                  ),
                  SizedBox(
                    width: 30.w,
                  ),
                  Brand(
                    Brands.phone,
                    size: 50.h,
                  ),
                ],
              )
            ],
          ),
        )));
      },
    );
  }
}
