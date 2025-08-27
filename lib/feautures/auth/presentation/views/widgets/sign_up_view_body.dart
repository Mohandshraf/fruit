import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:commerc/feautures/auth/cubits/signup/signup_cubit.dart';
import 'package:commerc/feautures/auth/presentation/views/login_view.dart';
import 'package:commerc/feautures/auth/presentation/views/widgets/do_not_have_an_account.dart';
import 'package:commerc/feautures/auth/presentation/views/widgets/have_an_account.dart';
import 'package:commerc/feautures/auth/presentation/views/widgets/terms_condistions.dart';
import 'package:commerc/widgets/custom_button.dart';
import 'package:commerc/widgets/custom_text_field.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpViewBody extends StatefulWidget {
  const SignUpViewBody({super.key});

  @override
  State<SignUpViewBody> createState() => _SignUpViewBodyState();
}

GlobalKey<FormState> formkey = GlobalKey();
AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
late String name, password, email;
bool obsecureText = true;

class _SignUpViewBodyState extends State<SignUpViewBody> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SingleChildScrollView(
        child: Form(
          key: formkey,
          autovalidateMode: autovalidateMode,
          child: Column(
            children: [
              SizedBox(height: 24),
              CustomTextFormField(
                onSaved: (value) {
                  name = value!;
                },
                keyboardType: TextInputType.name,
                hintText: "الاسم كامل",
              ),
              SizedBox(height: 16),
              CustomTextFormField(
                onSaved: (value) {
                  email = value!;
                },
                keyboardType: TextInputType.emailAddress,
                hintText: "البريد الالكتروني",
              ),
              SizedBox(height: 16),
              CustomTextFormField(
                obscureText: obsecureText,
                onSaved: (value) {
                  password = value!;
                },
                keyboardType: TextInputType.visiblePassword,
                hintText: "كلمه المرور",
                preffixIcon: GestureDetector(
                  onTap: () {
                    obsecureText = !obsecureText;
                    setState(() {});
                  },
                  child: obsecureText
                      ? Icon(Icons.remove_red_eye, color: Color(0xffc9cecf))
                      : Icon(Icons.visibility_off, color: Color(0xffc9cecf)),
                ),
              ),
              SizedBox(height: 16),
              TermsAndCondistions(),
              SizedBox(height: 16),
              CustomButton(
                child: Text(
                  "إنشاء حساب جديد",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontFamily: "Cairo",
                  ),
                ),
                onPressed: () {
                  
                  if (formkey.currentState!.validate()) {
                    formkey.currentState!.save();
                    context.read<SignupCubit>().createUserWithEmailAndPassword(
                          name,
                          email,
                          password,
                        );
                  } else {
                    setState(() {
                      autovalidateMode = AutovalidateMode.always;
                    });
                  }
                  CollectionReference collectionReference =
                      FirebaseFirestore.instance.collection('users');
                  collectionReference.add(
                    {
                      'name': name,
                      'email': email,
                      'password': password,
                    },
                  );
                },
              ),
              SizedBox(height: 14),
              HaveAnAccount(),
            ],
          ),
        ),
      ),
    );
  }
}
