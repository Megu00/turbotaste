import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:turbotaste_delivery/blocs/adduserimage/adduser_image_cubit.dart';

import 'package:turbotaste_delivery/config/constances.dart';

import 'package:turbotaste_delivery/models/user_model.dart';

import 'package:turbotaste_delivery/widgets/custom_text.dart';

class ProfileWidget extends StatelessWidget {
  final String imagePath;
  final UserModel userModel;

  const ProfileWidget({
    super.key,
    required this.imagePath,
    required this.userModel,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;

    return Center(
      child: Stack(
        children: [
          buildImage(userModel.userimage),
          Positioned(
            bottom: 0,
            right: 4,
            child: buildEditIcon(color, () {
              _buildselectimagedialog(
                context,
                userModel,
              );

              //  context.read<UserBloc>().add(UpdateImageEvent());
            }),
          ),
        ],
      ),
    );
  }

  Widget buildImage(String userImage) {
    final image = NetworkImage(userImage);

    return ClipOval(
        child: imagePath.isNotEmpty
            ? Material(
                color: Colors.transparent,
                child: Ink.image(
                  image: image,
                  fit: BoxFit.cover,
                  width: 110,
                  height: 110,
                  child: const InkWell(),
                ),
              )
            : Material(
                color: Colors.transparent,
                child: Ink.image(
                    image: const AssetImage('assets/images/no_user2.png'),
                    fit: BoxFit.cover,
                    width: 110,
                    height: 110,
                    child: null),
              ));
  }

  _buildselectimagedialog(
    BuildContext context,
    UserModel userModel,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const CustomText(
            text: 'Select Source Image',
            fontWeight: FontWeight.bold,
          ),
          content: SizedBox(
            height: 130.h,
            width: 300.w,
            child: Column(children: [
              InkWell(
                onTap: () {
                  context
                      .read<AdduserImageCubit>()
                      .adduserimage(ImageSource.camera, userModel.userId);
                },
                child: Row(
                  children: [
                    CustomText(
                      text: 'Select From camera',
                      fontWeight: FontWeight.bold,
                      color: greencolor,
                      size: 19.sp,
                    ),
                    SizedBox(
                      width: 20.w,
                    ),
                    Icon(
                      Icons.camera_alt,
                      size: 22.sp,
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 30.h,
              ),
              InkWell(
                onTap: () {
                  // ref
                  //      .read(userimageprovider.notifier)
                  //      .adduserImage(userModel.userId, ImageSource.camera);
                  context
                      .read<AdduserImageCubit>()
                      .adduserimage(ImageSource.gallery, userModel.userId);
                  Navigator.pop(context);
                },
                child: Row(
                  children: [
                    CustomText(
                      text: 'Select From galerie',
                      fontWeight: FontWeight.bold,
                      color: greencolor,
                      size: 19.sp,
                    ),
                    SizedBox(
                      width: 20.w,
                    ),
                    Icon(
                      Icons.image,
                      size: 22.sp,
                    )
                  ],
                ),
              ),
            ]),
          ),
        );
      },
    );
  }

  Widget buildEditIcon(Color color, Function()? ontap) => InkWell(
        onTap: ontap,
        child: buildCircle(
          color: Colors.white,
          all: 3,
          child: buildCircle(
            color: color,
            all: 5,
            child: Icon(
              Icons.edit,
              color: Colors.white,
              size: 18.h,
            ),
          ),
        ),
      );

  Widget buildCircle({
    required Widget child,
    required double all,
    required Color color,
  }) =>
      ClipOval(
        child: Container(
          padding: EdgeInsets.all(all),
          color: color,
          child: child,
        ),
      );
}

String getuserimage(String fileId) {
  String urlImage =
      'https://cloud.appwrite.io/v1/storage/buckets/64df4f8b3b7947886217/files/$fileId/view?project=64b99872607aa304604e&mode=admin';
  return urlImage;
}
