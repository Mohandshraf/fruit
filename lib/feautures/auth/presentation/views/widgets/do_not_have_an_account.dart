import 'package:commerc/feautures/auth/presentation/views/sign_up_view.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class DontHaveAnAccount extends StatelessWidget {
  const DontHaveAnAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: " لا تمتلك حساب؟",
            style: TextStyle(
              color: Color(0xff616a6b),
              fontSize: 16,
              fontFamily: "Cairo",
              fontWeight: FontWeight.w600,
            ),
          ),
          TextSpan(
            recognizer: TapGestureRecognizer()
              ..onTap = () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SignUpView()),
              ),
            text: " قم بإنشاء ",
            style: TextStyle(
              color: Color(0xff1b5e37),
              fontSize: 16,
              fontFamily: "Cairo",
              fontWeight: FontWeight.w600,
            ),
          ),
          TextSpan(
            recognizer: TapGestureRecognizer()
              ..onTap = () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SignUpView()),
              ),
            text: "حساب",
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
