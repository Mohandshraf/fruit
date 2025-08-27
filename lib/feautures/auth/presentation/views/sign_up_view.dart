import 'package:commerc/core/services/get_it_services.dart';
import 'package:commerc/feautures/auth/cubits/signup/signup_cubit.dart';
import 'package:commerc/feautures/auth/domain/repos/auth_repo.dart';
import 'package:commerc/feautures/auth/presentation/views/widgets/sign_up_view_body.dart';
import 'package:commerc/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignupCubit(getIt<AuthRepo>()),
      child: Scaffold(
        appBar: buildAppBar(context, title: "حساب جديد"),
        body: Builder(
          builder: (context) {
            return BlocConsumer<SignupCubit, SignupState>(
              listener: (context, state) {
                if (state is SignupSuccess) {
                  Navigator.pop(context);
                } else if (state is SignupFailure) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.erroMassage)));
                }
              },
              builder: (context, state) {
                return SignUpViewBody();
              },
            );
          },
        ),
      ),
    );
  }
}
