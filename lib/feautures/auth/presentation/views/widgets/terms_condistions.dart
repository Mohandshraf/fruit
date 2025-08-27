import 'package:commerc/feautures/auth/presentation/views/widgets/custom_check_bok.dart';
import 'package:flutter/material.dart';

class TermsAndCondistions extends StatefulWidget {
  const TermsAndCondistions({super.key});

  @override
  State<TermsAndCondistions> createState() => _TermsAndCondistionsState();
}

class _TermsAndCondistionsState extends State<TermsAndCondistions> {
  bool onAccpted = false;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Expanded(
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: "من خلال ، إنشاء  حساب ، فإنك توافق على ",
                  style: TextStyle(
                    color: Color(0xff949d9e),
                    fontSize: 13,
                    fontFamily: "Cairo",
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextSpan(
                  text: "الشروط والأحكام",
                  style: TextStyle(
                    color: Color(0xff2d9f5d),
                    fontSize: 13,
                    fontFamily: "Cairo",
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextSpan(
                  text: " ",
                  style: TextStyle(
                    color: Color(0xff616a6b),
                    fontSize: 13,
                    fontFamily: "Cairo",
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextSpan(
                  text: "الخاصة ",
                  style: TextStyle(
                    color: Color(0xff2d9f5d),
                    fontSize: 13,
                    fontFamily: "Cairo",
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextSpan(
                  text: " ",
                  style: TextStyle(
                    color: Color(0xff616a6b),
                    fontSize: 13,
                    fontFamily: "Cairo",
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextSpan(
                  text: "بنا ",
                  style: TextStyle(
                    color: Color(0xff2d9f5d),
                    fontSize: 13,
                    fontFamily: "Cairo",
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            textAlign: TextAlign.right,
          ),
        ),
        SizedBox(width: 22),
        CustomCheckBok(
          onChecked: (value) {
           
            setState(() { onAccpted = value;});
          },
          isChecked: onAccpted,
        ),
      ],
    );
  }
}
