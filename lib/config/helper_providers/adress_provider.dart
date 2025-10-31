import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:turbotaste_delivery/main.dart';
import 'package:turbotaste_delivery/repositories/user_repositories.dart';

enum AdresStatus { loadingadress, loaddedadres, erroradress, initialadress }

class UserAdres extends StateNotifier<AdresStatus> {
  final UserRepositories userRepositories =
      UserRepositories(firebaseFirestore: firebaseFirestore);
  UserAdres() : super(AdresStatus.initialadress);

  Future updateuseradresprovider(
    String userId,
    List userAdree,
  ) async {
    try {
      state = AdresStatus.loadingadress;
      await userRepositories.updateuseradres(userId, userAdree);
      state = AdresStatus.loaddedadres;
    } catch (e) {
      state = AdresStatus.erroradress;
    }
  }
}

final useradresprovider = StateNotifierProvider((ref) => UserAdres());
