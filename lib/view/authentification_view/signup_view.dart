import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:icons_plus/icons_plus.dart';
import 'package:turbotaste_delivery/blocs/authentification/auth_Bloc.dart';
import 'package:turbotaste_delivery/blocs/authentification/auth_state.dart';
import 'package:turbotaste_delivery/blocs/sign_in.dart/bloc/sign_in_bloc.dart';
import 'package:turbotaste_delivery/view/dash_board/main_view.dart';
import 'package:turbotaste_delivery/view/authentification_view/signin_view.dart';

import '../../blocs/sign_up.dart/signup_bloc.dart';
import '../../config/constances.dart';
import '../../widgets/custom_botton.dart';
import '../../widgets/custom_text.dart';
import '../../widgets/customtextField.dart';
import '../../widgets/title_widget.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final TextEditingController _fullName = TextEditingController();

  final TextEditingController _email = TextEditingController();

  final TextEditingController _pass = TextEditingController();
  @override
  void dispose() {
    _fullName.dispose();
    _email.dispose();
    _pass.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is LoggedInState) {
          return MainView();
        }

        return Scaffold(
            body: SafeArea(
                top: false,
                minimum: EdgeInsets.all(4.h),
                child: SingleChildScrollView(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 15.h,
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
                      textEditingController: _fullName,
                      hinttext: 'Full Name',
                      buttompadding: 20.h,
                    ),
                    CustomTextFormField(
                        textEditingController: _email,
                        hinttext: 'Email',
                        buttompadding: 20.h),
                    CustomTextFormField(
                        textEditingController: _pass,
                        obsecure: true,
                        hinttext: 'Password',
                        buttompadding: 20.h),
                    SizedBox(
                        child: BlocConsumer<SignupBloc, SignupState>(
                      listener: (context, state) {
                        if (state is ErrorSignupState) {
                          ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Errror')));
                        }
                      },
                      builder: (context, state) {
                        if (state is LoadingSignupState) {
                          if (state.isloading == true) {
                            return const CustomBotton(
                              botntext: 'Loading.....',
                            );
                          } else if (state.isloading == false) {
                            return CustomBotton(
                              function: () async {
                                context.read<SignupBloc>().add(AddSignupEvent(
                                    userEmail: _email.text,
                                    userPass: _pass.text,
                                    userName: _fullName.text));
                              },
                              botntext: 'SignUp',
                            );
                          }
                        }
                        return CustomBotton(
                          function: () async {
                            context.read<SignupBloc>().add(AddSignupEvent(
                                userEmail: _email.text,
                                userPass: _pass.text,
                                userName: _fullName.text));
                          },
                          botntext: 'Signp',
                        );
                      },
                    )),
                    SizedBox(
                      height: 15.h,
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
                            GestureDetector(
                              onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => SignInView(),
                                  )),
                              child: CustomText(
                                text: 'SignIn Here',
                                color: amberApp,
                                size: 17.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        )),
                    SizedBox(
                      height: 15.h,
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            context
                                .read<SignInBloc>()
                                .add(GoogleSignInpEvent());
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
                ))));
      },
    );
  }
}
