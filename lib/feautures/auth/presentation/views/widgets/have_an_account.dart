import 'package:commerc/feautures/auth/presentation/views/login_view.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class HaveAnAccount extends StatelessWidget {
  const HaveAnAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: "تمتلك حساب بالفعل",
            style: TextStyle(
              color: Color(0xff616a6b),
              fontSize: 16,
              fontFamily: "Cairo",
              fontWeight: FontWeight.w600,
            ),
          ),
          TextSpan(text: "؟  "),
          TextSpan(
            recognizer: TapGestureRecognizer()
              ..onTap = () => Navigator.pop(
                context,
                MaterialPageRoute(builder: (context) => LoginView()),
              ),
            text: "تسجيل الدخول",
            style: TextStyle(
              color: Color(0xff1b5e37),
              fontSize: 16,
              fontFamily: "Cairo",
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
