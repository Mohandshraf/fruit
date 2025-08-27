import 'package:commerc/constants/assets.dart';
import 'package:commerc/feautures/auth/cubits/Sign_In_cubit/sign_in_cubit.dart';
import 'package:commerc/feautures/auth/presentation/views/widgets/do_not_have_an_account.dart';
import 'package:commerc/feautures/auth/presentation/views/widgets/or_divider.dart';
import 'package:commerc/feautures/auth/presentation/views/widgets/social_login_button.dart';
import 'package:commerc/feautures/home/presentation/views/home_view_body.dart';
import 'package:commerc/widgets/custom_button.dart';
import 'package:commerc/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

late String email, password;
AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
final GlobalKey<FormState> formkey = GlobalKey<FormState>();
bool obsecuteText = true;

class _LoginViewBodyState extends State<LoginViewBody> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          child: Form(
            key: formkey,
            autovalidateMode: autovalidateMode,
            child: Column(
              children: [
                SizedBox(height: 14),
                CustomTextFormField(
                  onSaved: (value) {
                    email = value!;
                  },
                  keyboardType: TextInputType.emailAddress,
                  hintText: "البريد الالكتروني",
                ),
                SizedBox(height: 24),
                CustomTextFormField(
                  obscureText: obsecuteText,
                  onSaved: (value) {
                    password = value!;
                  },
                  keyboardType: TextInputType.visiblePassword,
                  hintText: "كلمه المرور",
                  preffixIcon: GestureDetector(
                    onTap: () {
                      obsecuteText = !obsecuteText;
                      setState(() {});
                    },
                    child: obsecuteText
                        ? Icon(Icons.remove_red_eye, color: Color(0xffc9cecf))
                        : Icon(Icons.visibility_off, color: Color(0xffc9cecf)),
                  ),
                ),
                SizedBox(height: 14),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "نسيت كلمة المرور",
                    style: TextStyle(
                      color: Color(0xff2d9f5d),
                      fontSize: 13,
                      fontFamily: "Cairo",
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: 32),
                CustomButton(
                  onPressed: () {
                    if (formkey.currentState!.validate()) {
                      formkey.currentState!.save();
                      context.read<SignInCubit>().SignIn(email, password);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => HomeViewBody()),
                      );
                     
                    }
                  },
                  child: Text(
                    "تسجيل الدخول ",
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: "Cairo",
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),
                SizedBox(height: 33),
                DontHaveAnAccount(),
                SizedBox(height: 33),
                OrDivider(),
                SizedBox(height: 12),
                SocialLoginButton(
                  onPressed: () {
                    context.read<SignInCubit>().SignInWithGoogle();
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomeViewBody()),
                    );
                  },
                  text: "تسجيل الدخول بجوجل",
                  image: Assets.assetsImagesGoogle,
                ),
                SizedBox(height: 16),
                SocialLoginButton(
                  onPressed: () {},
                  text: "تسجيل الدخول آبل",
                  image: Assets.assetsImagesApple,
                ),
                SizedBox(height: 16),
                SocialLoginButton(
                  onPressed: () {
                    context.read<SignInCubit>().SignInWithFacebook();
                  },
                  text: "تسجيل الدخول فيسبوك",
                  image: Assets.assetsImagesFacebook,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
