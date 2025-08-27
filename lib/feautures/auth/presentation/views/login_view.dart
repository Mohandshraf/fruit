import 'package:commerc/core/services/get_it_services.dart';
import 'package:commerc/feautures/auth/cubits/Sign_In_cubit/sign_in_cubit.dart';
import 'package:commerc/feautures/auth/domain/repos/auth_repo.dart';
import 'package:commerc/feautures/auth/presentation/views/widgets/login_view_body.dart';
import 'package:commerc/feautures/home/presentation/views/home_view_body.dart';
import 'package:commerc/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignInCubit(getIt.get<AuthRepo>()),
      child: Scaffold(
        appBar: buildAppBar(title: "تسجيل الدخول", context),
        body: Builder(
          builder: (context) {
            return BlocConsumer<SignInCubit, SignInState>(
              listener: (context, state) {
                if (state is SignInLoading) {
                  CircularProgressIndicator();
                } else if (state is SignInSuccess) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("Sign IN Succfully")));
                   
                } else if (state is SignInFailure) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.erroMassage)));
                } else {
                  return null;
                }
              },
              builder: (context, state) {
                return LoginViewBody();
              },
            );
          },
        ),
      ),
    );
  }
}
