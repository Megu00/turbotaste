import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbotaste_delivery/blocs/adress/add_adress_bloc.dart';
import 'package:turbotaste_delivery/blocs/user/user_bloc.dart';
import 'package:turbotaste_delivery/main.dart';
import 'package:turbotaste_delivery/models/user_model.dart';
import 'package:turbotaste_delivery/widgets/custom_text.dart';
import 'package:turbotaste_delivery/widgets/customtextField.dart';

class AdressDailog {
  Future<String?> showTextInputDialog(
      BuildContext context,
      TextEditingController namecontroller,
      TextEditingController adresscontroller,
      TextEditingController phonecontroller,
      UserModel user,
      GlobalKey<FormState> formKey,
      Size size) async {
    return showDialog(
        context: context,
        builder: (context) {
          return SizedBox(
            child: AlertDialog(
              title: const Text('Adress'),
              content: Form(
                key: formKey,
                child: SizedBox(
                    height: size.height / 3,
                    width: size.width - 50.w,
                    child: BlocConsumer<AddAdressBloc, AddAdressState>(
                      builder: (context, state) {
                        return ListView(
                          children: [
                            CustomTextFormField(
                                validator: (String? value) {
                                  if (value!.isEmpty) {
                                    return 'value is Empty';
                                  }
                                  return null;
                                },
                                textEditingController: namecontroller,
                                buttompadding: 15.h,
                                hinttext: 'Name:Home,Ofice'),
                            CustomTextFormField(
                                validator: (String? value) {
                                  if (value!.isEmpty) {
                                    return 'value is Empty';
                                  }
                                  return null;
                                },
                                textEditingController: adresscontroller,
                                buttompadding: 15.h,
                                hinttext: 'Adress'),
                            SizedBox(
                                child: user.userphone.isNotEmpty
                                    ? CustomTextFormField(
                                        validator: (String? value) {
                                          if (value!.isEmpty) {
                                            return 'value is Empty';
                                          }
                                          return null;
                                        },
                                        textEditingController: phonecontroller,
                                        buttompadding: 15.h,
                                        hinttext: 'Enter Your Phone Number')
                                    : null)
                          ],
                        );
                      },
                      listener: (context, state) {
                        if (state is LoadingAddAdress) {
                          ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Loading')));
                        }
                        if (state is AddAdressFailller) {
                          ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(state.error)));
                        }
                        if (state is AdddSucssesAdress) {
                          ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Done')));
                        }
                      },
                    )),
              ),
              actions: <Widget>[
                ElevatedButton(
                  child: CustomText(
                    text: 'Back',
                    fontWeight: FontWeight.w400,
                    size: 19.sp,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
                ElevatedButton(
                    child: const Text('Add'),
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: CustomText(
                          text: 'Processing',
                          fontWeight: FontWeight.bold,
                          size: 18.sp,
                        )));

                        List userAdress = user.usesrAdress;
                        Map adress = {
                          'adress name': namecontroller.text,
                          'adress detail': adresscontroller.text,
                        };
                        userAdress.add(adress);
                        context.read<AddAdressBloc>().add(AddUserAdress(
                              userAdress: userAdress,
                              userId: user.userId,
                            ));
                        await firebaseFirestore
                            .collection('users')
                            .doc(user.userId)
                            .update({'userPhone': phonecontroller.text});
                        Navigator.pop(context);
                        namecontroller.clear();
                        adresscontroller.clear();
                        context
                            .read<UserBloc>()
                            .add(GetUserInfoEevent(userdocId: user.userId));
                      }
                    }),
              ],
            ),
          );
        });
  }
}
