import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';
import 'package:turbotaste_delivery/repositories/user_repositories.dart';

part 'adduser_image_state.dart';

class AdduserImageCubit extends Cubit<AdduserImageState> {
  final UserRepositories _userRepositories;
  AdduserImageCubit({required UserRepositories userRpositories})
      : _userRepositories = userRpositories,
        super(AdduserImageInitial());

  void adduserimage(ImageSource imagesource, String userId) async {
    try {
      emit(LoadingAddUserImage());
      await _userRepositories.adduserimage(userId, imagesource);
      emit(LoaddedAddUserImage());
    } catch (e) {
      emit(ErrorAddUserImage(errortext: e.toString()));
    }
  }
}
