import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:turbotaste_delivery/config/constances.dart';
import 'package:turbotaste_delivery/main.dart';
import 'package:turbotaste_delivery/models/user_model.dart';
import 'package:turbotaste_delivery/widgets/custom_botton.dart';
import 'package:turbotaste_delivery/widgets/custom_text.dart';
import 'package:turbotaste_delivery/widgets/customtextField.dart';
import 'package:turbotaste_delivery/widgets/my_snackB.dart';

class AdressView extends StatefulWidget {
  const AdressView({super.key, required this.user});
  final UserModel user;
  @override
  State<AdressView> createState() => _AdressViewState();
}

class _AdressViewState extends State<AdressView> {
  final TextEditingController adressnamecontroller = TextEditingController();

  final TextEditingController adresdetailcontroller = TextEditingController();
  final TextEditingController phoneNumbercontroller = TextEditingController();
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  Position? _currentPosition;

  Future<void> _getCurrentLocation() async {
    try {
      if (await Permission.location.request().isGranted) {
        Position position = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.high);

        if (_isValidCoordinates(position.latitude, position.longitude)) {
          setState(() {
            _currentPosition = position;
          });
          _getAddressFromLatLng(_currentPosition!);
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Invalid coordinates received')),
        );
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  bool _isValidCoordinates(double latitude, double longitude) {
    return (latitude >= -90.0 && latitude <= 90.0) &&
        (longitude >= -180.0 && longitude <= 180.0);
  }

  Future<void> _getAddressFromLatLng(Position position) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        setState(() {
          adresdetailcontroller.text =
              "${place.street} ${place.subLocality}, ${place.locality}";
        });
      }
    } catch (e) {
      print('Error getting address: $e');
    }
  }

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  bool isloading = false;
  Future<void> updateadress(
    UserModel user,
  ) async {
    if (user.usesrAdress.length < 2) {
      setState(() {
        isloading = true;
      });
      Future.delayed(const Duration(milliseconds: 400));
      if (_formkey.currentState!.validate()) {
        try {
          Map adress = {
            'adress name': adressnamecontroller.text,
            'adress detail': adresdetailcontroller.text
          };
          List userAdress = user.usesrAdress;
          userAdress.add(adress);
          if (adress.isNotEmpty) {
            UserModel updateUser = user.copyWith(
                usesrAdress: userAdress, userphone: phoneNumbercontroller.text);
            await firebaseFirestore
                .collection('users')
                .doc(user.userId)
                .update(updateUser.toMap());
          }
          adresdetailcontroller.clear();
          adressnamecontroller.clear();
          phoneNumbercontroller.clear();
          setState(() {
            isloading = false;
          });
        } catch (e) {
          setState(() {
            isloading = false;
          });
          MySnackBar()
              .showsnakbar('There IS An Error While Update Your Datq', context);
        }
      }
    } else {
      MySnackBar().showsnakbar('You Can Only Add Three Adress', context);
    }
  }

  @override
  void dispose() {
    adressnamecontroller.dispose();

    adresdetailcontroller.dispose();
    phoneNumbercontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Form(
              key: _formkey,
              child: Column(
                children: [
                  SizedBox(
                    height: 15.h,
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: 15.w,
                      ),
                      IconButton(
                          onPressed: () async {
                            Navigator.pop(context);
                          },
                          icon: Icon(
                            Icons.arrow_back,
                            size: 24.h,
                          )),
                      SizedBox(
                        width: 6.w,
                      ),
                      Expanded(
                        child: CustomText(
                          maxline: 2,
                          text: 'Adress',
                          color: redcolor,
                          fontWeight: FontWeight.w500,
                          size: 25.sp,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 13.w),
                    child: Column(
                      children: [
                        CustomTextFormField(
                            prefixIcon: IconButton(
                                onPressed: () {}, icon: const Icon(Icons.edit)),
                            buttompadding: 15.h,
                            toppadding: 30.h,
                            validator: (String? value) {
                              if (value!.isEmpty) {
                                return 'value is Empty';
                              }
                              return null;
                            },
                            textEditingController: adressnamecontroller,
                            hinttext: 'Name:Home,Ofice'),
                        CustomTextFormField(
                            prefixIcon: IconButton(
                                onPressed: () async {
                                  await _getCurrentLocation();
                                },
                                icon: const Icon(Icons.place)),
                            toppadding: 13.h,
                            validator: (String? value) {
                              if (value!.isEmpty) {
                                return 'value is Empty';
                              }
                              return null;
                            },
                            textEditingController: adresdetailcontroller,
                            buttompadding: 15.h,
                            hinttext: 'Adres Detail'),
                        SizedBox(
                            child: widget.user.userphone.isEmpty
                                ? CustomTextFormField(
                                    prefixIcon: const Icon(Icons.edit),
                                    textInputType: TextInputType.phone,
                                    toppadding: 13.h,
                                    validator: (String? value) {
                                      if (value!.isEmpty) {
                                        return 'value is Empty';
                                      }
                                      return null;
                                    },
                                    textEditingController:
                                        phoneNumbercontroller,
                                    buttompadding: 15.h,
                                    hinttext: 'phone Number')
                                : null),
                      ],
                    ),
                  ),
                  const Spacer(),
                  CustomBotton(
                    botntext: isloading == false ? 'Add' : 'Loading',
                    function: () async {
                      updateadress(widget.user);
                      Navigator.pop(context);
                    },
                  ),
                  SizedBox(
                    height: 20.h,
                  )
                ],
              ))),
    );
  }
}
