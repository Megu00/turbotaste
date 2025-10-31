import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:turbotaste_delivery/main.dart';
import 'package:turbotaste_delivery/repositories/user_repositories.dart';

enum Userimagestatus { loadingimage, loadeddImage, errorimage, initialimage }

class UserImage extends StateNotifier<Userimagestatus> {
  final UserRepositories _userRepositories =
      UserRepositories(firebaseFirestore: firebaseFirestore);
  UserImage() : super(Userimagestatus.initialimage);

  Future<void> adduserImage(String docId, ImageSource imageSource) async {
    try {
      state = Userimagestatus.loadingimage;
      await _userRepositories.adduserimage(docId, imageSource);
      state = Userimagestatus.loadeddImage;
    } catch (e) {
      state = Userimagestatus.errorimage;
    }
  }
}

final userimageprovider = StateNotifierProvider<UserImage, Userimagestatus>(
  (ref) => UserImage(),
);
