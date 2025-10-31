import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:scroll_date_picker/scroll_date_picker.dart';
import 'package:shimmer/shimmer.dart';
import 'package:turbotaste_delivery/blocs/user/user_bloc.dart';
import 'package:turbotaste_delivery/config/constances.dart';

import 'package:turbotaste_delivery/main.dart';
import 'package:turbotaste_delivery/models/user_model.dart';

import 'package:turbotaste_delivery/widgets/custom_botton.dart';
import 'package:turbotaste_delivery/widgets/custom_text.dart';
import 'package:turbotaste_delivery/widgets/customtextField.dart';

class UserInfoView extends StatefulWidget {
  const UserInfoView({super.key});

  @override
  State<UserInfoView> createState() => _UserInfoViewState();
}

class _UserInfoViewState extends State<UserInfoView> {
  final TextEditingController _namecontroller = TextEditingController();
  final TextEditingController _phoneNumber = TextEditingController();

  final List<String> gendres = ['Man', 'Woman'];
  String selectedgendre = '';
  bool isloading = false;
  DateTime _selectedDate = DateTime.now();
  @override
  void dispose() {
    _namecontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
            minimum: EdgeInsets.all(7.h),
            child: BlocBuilder<UserBloc, UserState>(
              builder: (context, state) {
                if (state is LoaddedUserInfoState) {
                  final UserModel user = state.userModel;
                  return SingleChildScrollView(
                    child: SizedBox(
                      height: MediaQuery.of(context).size.height,
                      width: MediaQuery.of(context).size.width,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 25.h,
                          ),
                          Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                icon: Icon(
                                  Icons.arrow_back_outlined,
                                  size: 25.sp,
                                ),
                              ),
                              SizedBox(
                                width: 50.w,
                              ),
                              CustomText(
                                text: 'Hello ${user.username}',
                                size: 18.sp,
                                color: redcolor,
                                fontWeight: FontWeight.w600,
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 15.h,
                          ),
                          CustomTextFormField(
                              prefixIcon: const Icon(
                                Icons.edit,
                                color: redcolor,
                              ),
                              onChanged: (String value) {},
                              toppadding: 20.h,
                              textEditingController: _namecontroller,
                              hinttext: user.username),
                          CustomTextFormField(
                              prefixIcon: IconButton(
                                onPressed: () {},
                                icon: const Icon(
                                  Icons.edit,
                                  color: redcolor,
                                ),
                              ),
                              toppadding: 20.h,
                              buttompadding: 20.h,
                              textInputType: TextInputType.phone,
                              textEditingController: _phoneNumber,
                              hinttext: user.userphone.isEmpty
                                  ? 'Enter Your Phone Number'
                                  : user.userphone),
                          Padding(
                            padding: EdgeInsets.only(left: 12.w),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: DropdownButton<String>(
                                  value: user.usergendre.isEmpty
                                      ? 'Man'
                                      : user.usergendre,
                                  menuWidth:
                                      MediaQuery.of(context).size.width / 2,
                                  iconSize: 30.h,
                                  itemHeight: 50,
                                  focusColor:
                                      const Color.fromRGBO(232, 69, 60, 1),
                                  borderRadius: BorderRadius.circular(12.h),
                                  elevation: 4,

                                  //   value: gendres[0],
                                  items: gendres
                                      .map((gendre) => DropdownMenuItem<String>(
                                          value: gendre,
                                          child: CustomText(
                                            text: gendre,
                                            size: 15.sp,
                                            fontWeight: FontWeight.w500,
                                          )))
                                      .toList(),
                                  onChanged:
                                      chechgendre(user.usergendre) == true
                                          ? chosegendre
                                          : null),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 12.w, top: 20.h),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: CustomText(
                                text: 'Select Your Birthday',
                                size: 15.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.only(top: 15.h),
                            margin: EdgeInsets.symmetric(horizontal: 10.w),
                            height: 120.h,
                            child: ScrollDatePicker(
                              selectedDate: _selectedDate,
                              locale: const Locale('en'),
                              onDateTimeChanged: (DateTime value) {
                                setState(() {
                                  _selectedDate = value;
                                });
                              },
                            ),
                          ),
                          const Spacer(),
                          Padding(
                            padding: EdgeInsets.only(bottom: 30.h),
                            child: CustomBotton(
                              botntext: isloading == true ? 'Loading' : 'Aplly',
                              function: () async {
                                await updateuserinfo(user);
                                context.read<UserBloc>().add(
                                    GetUserInfoEevent(userdocId: user.userId));
                              },
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                }

                if (state is ErrorUserState) {
                  return Center(
                    child: CustomText(text: state.errorText),
                  );
                }
                if (state is LoadingUserState) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                return Shimmer.fromColors(
                    baseColor: Colors.grey.shade300,
                    highlightColor: Colors.grey.shade100,
                    child: const SizedBox.expand());
              },
            )));
  }

  String dateformate(DateTime dateTime) {
    return '${dateTime.month}-${dateTime.day}-${dateTime.year}';
  }

  bool chechgendre(String usergendre) {
    return usergendre.isEmpty;
  }

  void chosegendre(String? value) {
    setState(() {
      selectedgendre = value!;
    });
    print(value);
  }

  Future<void> updateuserinfo(UserModel user) async {
    Future.delayed(const Duration(milliseconds: 700));
    setState(() {
      isloading = true;
    });
    UserModel updateuser = user;
    if (_namecontroller.text.isEmpty ||
        _phoneNumber.text.isEmpty ||
        selectedgendre.isNotEmpty) {
      updateuser = user.copyWith(
          username: _namecontroller.text.isEmpty
              ? user.username
              : _namecontroller.text,
          usergendre: selectedgendre.isEmpty ? user.usergendre : selectedgendre,
          userphone:
              _phoneNumber.text.isEmpty ? user.userphone : _phoneNumber.text,
          userbirthday: _selectedDate == DateTime.now()
              ? ''
              : dateformate(_selectedDate));
      await firebaseFirestore
          .collection('users')
          .doc(user.userId)
          .update(updateuser.toMap());
      setState(() {
        isloading = false;
      });
    }
  }
}
