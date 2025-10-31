import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:turbotaste_delivery/blocs/conectivity/conectivity_bloc.dart';

import 'package:turbotaste_delivery/view/authentification_view/signup_view.dart';
import 'package:turbotaste_delivery/view/on_bording/on_bording.dart';

import '../blocs/authentification/auth_Bloc.dart';
import '../blocs/authentification/auth_state.dart';

class AuthCheck extends StatefulWidget {
  const AuthCheck({
    super.key,
  });

  @override
  State<AuthCheck> createState() => _AuthCheckState();
}

class _AuthCheckState extends State<AuthCheck> {
  Future<bool> checkFirstTimeOpening() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool? firstTime = prefs.getBool('first_time_opening');

    if (firstTime == null || firstTime == true) {
      prefs.setBool('first_time_opening', false); // Update the flag
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const OnBording()),
      );
    }
    return prefs.getBool('first_time_opening')!;
  }

  @override
  void initState() {
    super.initState();
    checkFirstTimeOpening();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: checkFirstTimeOpening(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          if (snapshot.data == true) {
            return const OnBording();
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }
        }
        return BlocBuilder<ConectivityBloc, ConectivityState>(
          builder: (context, state) {
            if (state is ConnectivityFail) {
              return const SizedBox.expand();
            }
            return BlocBuilder<AuthBloc, AuthState>(
              builder: (context, state) {
                if (state is ErrorAuthState) {
                  return Scaffold(
                    body: Center(
                      child: Text(state.error),
                    ),
                  );
                }

                if (state is LoggedOutState) {
                  return const SignUpView();
                }
                if (state is LoggedInState) {
                  return const SignUpView();
                }
                return const SizedBox();
              },
            );
          },
        );
      },
    );
  }
}
